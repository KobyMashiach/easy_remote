package com.example.easy_remote.widgets

import android.content.Context
import android.content.SharedPreferences
import es.antonborri.home_widget.HomeWidgetPlugin
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject

private val INACTIVE_STATES = setOf("off", "closed", "unavailable", "unknown", "idle")

internal fun isActiveState(state: String) = state !in INACTIVE_STATES

internal enum class Backend { HA, TUYA }

/** Per-widget appearance, chosen in the widget's own settings screen. */
internal enum class WidgetTheme(val id: String) {
    LIGHT("light"),
    DARK("dark"),
    SYSTEM("system");

    companion object {
        /** Absent or unknown ⇒ [LIGHT], the look every widget had before the setting existed. */
        fun fromId(id: String?): WidgetTheme {
            val wanted = id?.trim()
            return values().firstOrNull { it.id == wanted } ?: LIGHT
        }
    }
}

/** The optional per-row `tuya` object: how to reach the device through Tuya's cloud. */
internal data class TuyaRef(
    val deviceId: String,
    val powerCode: String?,
    val countdownCode: String?,
    val irHubId: String?,
) {
    /** Whether the widget can toggle it in the background (else it opens the app). */
    val canToggle get() = powerCode != null || irHubId != null

    /** Whether the boiler presets can run in the background (the device runs the countdown). */
    val canRunTimer get() = powerCode != null && countdownCode != null
}

internal data class WidgetDevice(
    val entityId: String,
    val name: String,
    val icon: String,
    val state: String,
    val tuya: TuyaRef? = null,
) {
    val isActive get() = isActiveState(state)
    val isAvailable get() = state != "unavailable"
}

internal data class WidgetBoiler(
    val entityId: String,
    val name: String,
    val state: String,
    val endsAt: Long?,
    val durationMs: Long?,
    val tuya: TuyaRef? = null,
) {
    val isActive get() = isActiveState(state)

    fun remainingMs(now: Long = System.currentTimeMillis()): Long =
        endsAt?.let { (it - now).coerceAtLeast(0) } ?: 0

    fun remainingFraction(now: Long = System.currentTimeMillis()): Float {
        val duration = durationMs ?: return 0f
        if (duration <= 0) return 0f
        return (remainingMs(now).toFloat() / duration).coerceIn(0f, 1f)
    }
}

/** What a 1x1 shortcut button shows; anything but [IDLE] is only shown for a few seconds. */
internal enum class ShortcutStatus { IDLE, WORKING, DONE, FAILED }

internal object WidgetStore {
    const val KEY_BASE_URLS = "er_base_urls"
    const val KEY_TOKEN = "er_token"
    const val KEY_LIST = "er_list_devices"
    const val KEY_GRID = "er_grid_devices"
    const val KEY_BOILER = "er_boiler"
    const val KEY_BACKEND = "er_backend"
    const val KEY_TUYA = "er_tuya"
    private const val KEY_THEME_PREFIX = "er_theme_"
    const val KEY_TAMI4 = "er_tami4"
    const val KEY_TAMI4_SESSION = "er_tami4_session"
    const val KEY_TAMI4_STATUS = "er_tami4_status"
    const val KEY_TV = "er_tv"
    const val KEY_TV_STATUS = "er_tv_status"

    /** A status older than this is stale (the action died before clearing it). */
    private const val SHORTCUT_STATUS_TTL_MS = 20_000L

    private val DEVICE_KEYS = listOf(KEY_LIST, KEY_GRID)
    private val writeLock = Mutex()

    fun prefs(context: Context): SharedPreferences = HomeWidgetPlugin.getData(context)

    fun devices(prefs: SharedPreferences, key: String, limit: Int): List<WidgetDevice> {
        val array = prefs.jsonArray(key) ?: return emptyList()
        return (0 until array.length())
            .mapNotNull { array.optJSONObject(it) }
            .filter { it.optString("entity_id").isNotEmpty() }
            .take(limit)
            .map {
                WidgetDevice(
                    entityId = it.getString("entity_id"),
                    name = it.optString("name").ifEmpty { it.getString("entity_id") },
                    icon = it.optString("icon", "generic"),
                    state = it.optString("state", "unknown"),
                    tuya = it.tuyaRef(),
                )
            }
    }

    fun boiler(prefs: SharedPreferences): WidgetBoiler? {
        val json = prefs.jsonObject(KEY_BOILER) ?: return null
        val entityId = json.optString("entity_id").ifEmpty { return null }
        return WidgetBoiler(
            entityId = entityId,
            name = json.optString("name").ifEmpty { entityId },
            state = json.optString("state", "unknown"),
            endsAt = json.optLongOrNull("ends_at"),
            durationMs = json.optLongOrNull("duration_ms"),
            tuya = json.tuyaRef(),
        )
    }

    /** `er_theme_<appWidgetId>`: the appearance of one placed widget. */
    fun themeKey(appWidgetId: Int) = KEY_THEME_PREFIX + appWidgetId

    fun theme(prefs: SharedPreferences, appWidgetId: Int): WidgetTheme =
        WidgetTheme.fromId(prefs.getString(themeKey(appWidgetId), null))

    fun setTheme(context: Context, appWidgetId: Int, theme: WidgetTheme) {
        prefs(context).edit().putString(themeKey(appWidgetId), theme.id).commit()
    }

    /** Forgets the appearance of widgets that were removed from the home screen. */
    fun clearThemes(context: Context, appWidgetIds: IntArray) {
        if (appWidgetIds.isEmpty()) return
        val editor = prefs(context).edit()
        appWidgetIds.forEach { editor.remove(themeKey(it)) }
        editor.apply()
    }

    /** `er_backend`: `tuya` selects the Tuya cloud; anything else (or absent) is Home Assistant. */
    fun backend(prefs: SharedPreferences): Backend =
        if (prefs.getString(KEY_BACKEND, null)?.trim() == "tuya") Backend.TUYA else Backend.HA

    fun tuyaCredentials(prefs: SharedPreferences): TuyaCredentials? {
        val json = prefs.jsonObject(KEY_TUYA) ?: return null
        val baseUrl = json.optString("base_url").trim().trimEnd('/').ifEmpty { return null }
        val accessId = json.optString("access_id").trim().ifEmpty { return null }
        val secret = json.optString("access_secret").trim().ifEmpty { return null }
        return TuyaCredentials(baseUrl, accessId, secret)
    }

    /** The `tuya` object of [entityId] in the list, grid or boiler key. */
    fun findTuya(prefs: SharedPreferences, entityId: String): TuyaRef? {
        DEVICE_KEYS.forEach { key ->
            devices(prefs, key, Int.MAX_VALUE).firstOrNull { it.entityId == entityId }?.tuya
                ?.let { return it }
        }
        return boiler(prefs)?.takeIf { it.entityId == entityId }?.tuya
    }

    /**
     * `er_tami4` holds the refresh token (from the app, and rewritten here when Strauss rotates
     * it); `er_tami4_session` is this side's cache of the access token and the bar's id.
     */
    fun tami4Session(prefs: SharedPreferences): Tami4Session? {
        val refreshToken = prefs.jsonObject(KEY_TAMI4)?.optStringOrNull("refresh_token") ?: return null
        val cache = prefs.jsonObject(KEY_TAMI4_SESSION)
        return Tami4Session(
            refreshToken = refreshToken,
            accessToken = cache?.optStringOrNull("access_token"),
            expiresAtMs = cache?.optLongOrNull("expires_at_ms") ?: 0,
            deviceId = cache?.optStringOrNull("device_id"),
        )
    }

    fun saveTami4Session(context: Context, session: Tami4Session) {
        prefs(context).edit()
            .putString(KEY_TAMI4, JSONObject().put("refresh_token", session.refreshToken).toString())
            .putString(
                KEY_TAMI4_SESSION,
                JSONObject()
                    .put("access_token", session.accessToken ?: JSONObject.NULL)
                    .put("expires_at_ms", session.expiresAtMs)
                    .put("device_id", session.deviceId ?: JSONObject.NULL)
                    .toString(),
            )
            .commit()
    }

    /** `er_tv`: `{mac}` of the TV to wake, as six bytes; null when absent or malformed. */
    fun tvMac(prefs: SharedPreferences): ByteArray? =
        prefs.jsonObject(KEY_TV)?.optStringOrNull("mac")?.let { WakeOnLan.parseMac(it) }

    fun shortcutStatus(
        prefs: SharedPreferences,
        key: String,
        now: Long = System.currentTimeMillis(),
    ): ShortcutStatus {
        val json = prefs.jsonObject(key) ?: return ShortcutStatus.IDLE
        val at = json.optLongOrNull("at") ?: return ShortcutStatus.IDLE
        if (now - at > SHORTCUT_STATUS_TTL_MS) return ShortcutStatus.IDLE
        return ShortcutStatus.values().firstOrNull { it.name == json.optString("status") }
            ?: ShortcutStatus.IDLE
    }

    fun setShortcutStatus(context: Context, key: String, status: ShortcutStatus) {
        val editor = prefs(context).edit()
        if (status == ShortcutStatus.IDLE) {
            editor.remove(key)
        } else {
            editor.putString(
                key,
                JSONObject().put("status", status.name).put("at", System.currentTimeMillis()).toString(),
            )
        }
        editor.commit()
    }

    fun baseUrls(prefs: SharedPreferences): List<String> {
        val array = prefs.jsonArray(KEY_BASE_URLS) ?: return emptyList()
        return (0 until array.length())
            .map { array.optString(it).trimEnd('/') }
            .filter { it.isNotEmpty() }
    }

    fun token(prefs: SharedPreferences): String? =
        prefs.getString(KEY_TOKEN, null)?.takeIf { it.isNotBlank() }

    fun findState(prefs: SharedPreferences, entityId: String): String? {
        DEVICE_KEYS.forEach { key ->
            devices(prefs, key, Int.MAX_VALUE).firstOrNull { it.entityId == entityId }
                ?.let { return it.state }
        }
        return boiler(prefs)?.takeIf { it.entityId == entityId }?.state
    }

    /** Writes [state] into every stored copy of [entityId] (list, grid and boiler). */
    suspend fun setState(context: Context, entityId: String, state: String) = writeLock.withLock {
        val prefs = prefs(context)
        val editor = prefs.edit()
        putListStates(prefs, editor, entityId, state)
        prefs.jsonObject(KEY_BOILER)?.takeIf { it.optString("entity_id") == entityId }?.let {
            it.put("state", state)
            editor.putString(KEY_BOILER, it.toString())
        }
        editor.commit()
    }

    suspend fun setBoiler(context: Context, state: String, endsAt: Long?, durationMs: Long?) =
        writeLock.withLock {
            val prefs = prefs(context)
            val boiler = prefs.jsonObject(KEY_BOILER) ?: return@withLock
            boiler.put("state", state)
            boiler.put("ends_at", endsAt ?: JSONObject.NULL)
            boiler.put("duration_ms", durationMs ?: JSONObject.NULL)
            val editor = prefs.edit().putString(KEY_BOILER, boiler.toString())
            putListStates(prefs, editor, boiler.optString("entity_id"), state)
            editor.commit()
        }

    private fun putListStates(
        prefs: SharedPreferences,
        editor: SharedPreferences.Editor,
        entityId: String,
        state: String,
    ) {
        DEVICE_KEYS.forEach { key ->
            val array = prefs.jsonArray(key) ?: return@forEach
            var changed = false
            for (i in 0 until array.length()) {
                val device = array.optJSONObject(i) ?: continue
                if (device.optString("entity_id") == entityId) {
                    device.put("state", state)
                    changed = true
                }
            }
            if (changed) editor.putString(key, array.toString())
        }
    }

    private fun SharedPreferences.jsonArray(key: String): JSONArray? =
        getString(key, null)?.let {
            try {
                JSONArray(it)
            } catch (e: JSONException) {
                null
            }
        }

    private fun SharedPreferences.jsonObject(key: String): JSONObject? =
        getString(key, null)?.let {
            try {
                JSONObject(it)
            } catch (e: JSONException) {
                null
            }
        }

    private fun JSONObject.tuyaRef(): TuyaRef? {
        val tuya = optJSONObject("tuya") ?: return null
        val deviceId = tuya.optStringOrNull("device_id") ?: return null
        return TuyaRef(
            deviceId = deviceId,
            powerCode = tuya.optStringOrNull("power_code"),
            countdownCode = tuya.optStringOrNull("countdown_code"),
            irHubId = tuya.optStringOrNull("ir_hub_id"),
        )
    }

    private fun JSONObject.optStringOrNull(key: String): String? =
        if (!has(key) || isNull(key)) null else optString(key).trim().ifEmpty { null }

    private fun JSONObject.optLongOrNull(key: String): Long? =
        if (!has(key) || isNull(key)) null else (opt(key) as? Number)?.toLong()
}
