package com.example.easy_remote.widgets

import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.util.Log
import androidx.glance.GlanceId
import androidx.glance.action.ActionParameters
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.GlanceAppWidgetManager
import androidx.glance.appwidget.action.ActionCallback
import androidx.glance.appwidget.state.updateAppWidgetState
import com.example.easy_remote.MainActivity
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetScheduler
import java.io.IOException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.withContext
import org.json.JSONException
import org.json.JSONObject

private const val TAG = "EasyRemoteWidgets"

internal val EntityIdKey = ActionParameters.Key<String>("entity_id")
internal val MinutesKey = ActionParameters.Key<Int>("minutes")

class ToggleAction : ActionCallback {
    override suspend fun onAction(context: Context, glanceId: GlanceId, parameters: ActionParameters) {
        val entityId = parameters[EntityIdKey] ?: return
        DeviceController.toggle(context, entityId)
    }
}

class BoilerPresetAction : ActionCallback {
    override suspend fun onAction(context: Context, glanceId: GlanceId, parameters: ActionParameters) {
        val minutes = parameters[MinutesKey] ?: return
        DeviceController.startBoilerPreset(context, minutes)
    }
}

class BoilerPowerAction : ActionCallback {
    override suspend fun onAction(context: Context, glanceId: GlanceId, parameters: ActionParameters) {
        DeviceController.toggleBoilerPower(context)
    }
}

class Tami4BoilAction : ActionCallback {
    override suspend fun onAction(context: Context, glanceId: GlanceId, parameters: ActionParameters) {
        DeviceController.boilTami4(context)
    }
}

class TvWakeAction : ActionCallback {
    override suspend fun onAction(context: Context, glanceId: GlanceId, parameters: ActionParameters) {
        DeviceController.wakeTv(context)
    }
}

internal object DeviceController {
    private const val BOILER_TICK_MS = 5 * 60_000L
    private const val SHORTCUT_RESULT_MS = 2_000L

    /** Tami4 Edge: start boiling, straight against Strauss' cloud (no home backend involved). */
    suspend fun boilTami4(context: Context) = withContext(Dispatchers.IO) {
        val session = WidgetStore.tami4Session(WidgetStore.prefs(context)) ?: return@withContext
        runShortcut(context, WidgetStore.KEY_TAMI4_STATUS, Tami4Widget()) {
            Tami4Client(session) { WidgetStore.saveTami4Session(context, it) }.boil()
        }
    }

    /** TV: Wake-on-LAN on the phone's own network. The TV never confirms it woke. */
    suspend fun wakeTv(context: Context) = withContext(Dispatchers.IO) {
        val mac = WidgetStore.tvMac(WidgetStore.prefs(context)) ?: return@withContext
        runShortcut(context, WidgetStore.KEY_TV_STATUS, TvWidget()) { WakeOnLan.send(mac) }
    }

    /** Spinner while [block] runs, then its outcome for a moment, then back to the plain button. */
    private suspend fun runShortcut(
        context: Context,
        statusKey: String,
        widget: GlanceAppWidget,
        block: () -> Unit,
    ) {
        WidgetStore.setShortcutStatus(context, statusKey, ShortcutStatus.WORKING)
        refresh(context, widget)
        val done = runOrNull(block) != null
        WidgetStore.setShortcutStatus(
            context,
            statusKey,
            if (done) ShortcutStatus.DONE else ShortcutStatus.FAILED,
        )
        refresh(context, widget)
        delay(SHORTCUT_RESULT_MS)
        WidgetStore.setShortcutStatus(context, statusKey, ShortcutStatus.IDLE)
        refresh(context, widget)
    }

    suspend fun toggle(context: Context, entityId: String) = withContext(Dispatchers.IO) {
        val prefs = WidgetStore.prefs(context)
        if (WidgetStore.backend(prefs) == Backend.TUYA) return@withContext toggleTuya(context, prefs, entityId)
        val client = HaClient.from(prefs) ?: return@withContext
        val previous = WidgetStore.findState(prefs, entityId) ?: return@withContext
        WidgetStore.setState(context, entityId, if (isActiveState(previous)) "off" else "on")
        refreshAll(context)
        val confirmed = runOrNull {
            client.post("/api/services/homeassistant/toggle", entityBody(entityId))
            client.state(entityId)
        }
        WidgetStore.setState(context, entityId, confirmed ?: previous)
        refreshAll(context)
    }

    suspend fun startBoilerPreset(context: Context, minutes: Int) = withContext(Dispatchers.IO) {
        val prefs = WidgetStore.prefs(context)
        val boiler = WidgetStore.boiler(prefs) ?: return@withContext
        val durationMs = minutes * 60_000L
        val endsAt = System.currentTimeMillis() + durationMs
        val done = if (WidgetStore.backend(prefs) == Backend.TUYA) {
            val tuya = boiler.tuya
            if (tuya?.powerCode == null || tuya.countdownCode == null) {
                return@withContext launchDevice(context, boiler.entityId)
            }
            val client = TuyaClient.from(prefs) ?: return@withContext
            runOrNull {
                client.sendCommands(
                    tuya.deviceId,
                    listOf(tuya.powerCode to true, tuya.countdownCode to minutes * 60),
                )
            }
        } else {
            val client = HaClient.from(prefs) ?: return@withContext
            runOrNull {
                client.post("/api/services/homeassistant/turn_on", entityBody(boiler.entityId))
                client.post(
                    "/api/config/automation/config/${AutoOffAutomation.id(boiler.entityId)}",
                    AutoOffAutomation.build(boiler.entityId, endsAt, durationMs),
                )
            }
        }
        if (done == null) return@withContext
        WidgetStore.setBoiler(context, "on", endsAt, durationMs)
        scheduleBoilerRefresh(context, endsAt)
        refreshAll(context)
    }

    suspend fun toggleBoilerPower(context: Context) = withContext(Dispatchers.IO) {
        val prefs = WidgetStore.prefs(context)
        val boiler = WidgetStore.boiler(prefs) ?: return@withContext
        val turnOff = boiler.isActive && !boiler.isExpired()
        val done = if (WidgetStore.backend(prefs) == Backend.TUYA) {
            val tuya = boiler.tuya
            if (tuya?.powerCode == null) return@withContext launchDevice(context, boiler.entityId)
            val client = TuyaClient.from(prefs) ?: return@withContext
            val commands = if (turnOff) {
                listOfNotNull(tuya.countdownCode?.let { it to 0 }, tuya.powerCode to false)
            } else {
                listOf(tuya.powerCode to true)
            }
            runOrNull { client.sendCommands(tuya.deviceId, commands) }
        } else {
            val client = HaClient.from(prefs) ?: return@withContext
            runOrNull {
                if (turnOff) {
                    client.post("/api/services/homeassistant/turn_off", entityBody(boiler.entityId))
                    client.delete(
                        "/api/config/automation/config/${AutoOffAutomation.id(boiler.entityId)}",
                        allowNotFound = true,
                    )
                } else {
                    client.post("/api/services/homeassistant/turn_on", entityBody(boiler.entityId))
                }
            }
        }
        if (done == null) return@withContext
        WidgetStore.setBoiler(context, if (turnOff) "off" else "on", null, null)
        scheduleBoilerRefresh(context, null)
        refreshAll(context)
    }

    /**
     * Tuya toggle: a data-point command plus a status read-back, or an IR power command for an
     * air conditioner learned on an IR hub (no read-back). Rows Tuya cannot toggle open the app.
     */
    private suspend fun toggleTuya(context: Context, prefs: SharedPreferences, entityId: String) {
        val tuya = WidgetStore.findTuya(prefs, entityId)
        if (tuya == null || !tuya.canToggle) return launchDevice(context, entityId)
        val client = TuyaClient.from(prefs) ?: return
        val previous = WidgetStore.findState(prefs, entityId) ?: return
        val turnOn = !isActiveState(previous)
        WidgetStore.setState(context, entityId, if (turnOn) "on" else "off")
        refreshAll(context)
        val confirmed = runOrNull {
            val hubId = tuya.irHubId
            val powerCode = tuya.powerCode
            if (hubId != null) {
                client.sendIrPower(hubId, tuya.deviceId, turnOn)
                if (turnOn) "cool" else "off"
            } else {
                checkNotNull(powerCode)
                client.sendCommands(tuya.deviceId, listOf(powerCode to turnOn))
                if (client.readStatus(tuya.deviceId)[powerCode] == true) "on" else "off"
            }
        }
        WidgetStore.setState(context, entityId, confirmed ?: previous)
        refreshAll(context)
    }

    /**
     * Opens the app on the device (same deep link and launch action as the widget's open-area).
     * The widgets already route such taps to the deep link when rendering; this is the fallback.
     */
    private fun launchDevice(context: Context, entityId: String) {
        val intent = Intent(context, MainActivity::class.java)
            .setAction(HomeWidgetLaunchIntent.HOME_WIDGET_LAUNCH_ACTION)
            .setData(deviceUri(entityId))
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        try {
            context.startActivity(intent)
        } catch (e: RuntimeException) {
            Log.w(TAG, "Could not open the app for $entityId", e)
        }
    }

    /** Called once a running timer has passed: reads the real state and clears the timer. */
    suspend fun settleExpiredBoiler(context: Context) = withContext(Dispatchers.IO) {
        val prefs = WidgetStore.prefs(context)
        val boiler = WidgetStore.boiler(prefs)?.takeIf { it.isExpired() } ?: return@withContext
        val state = if (WidgetStore.backend(prefs) == Backend.TUYA) {
            val tuya = boiler.tuya
            val powerCode = tuya?.powerCode
            val client = TuyaClient.from(prefs)
            if (tuya == null || powerCode == null || client == null) {
                null
            } else {
                runOrNull { if (client.readStatus(tuya.deviceId)[powerCode] == true) "on" else "off" }
            }
        } else {
            HaClient.from(prefs)?.let { client -> runOrNull { client.state(boiler.entityId) } }
        }
        WidgetStore.setBoiler(context, state ?: "off", null, null)
        refreshAll(context)
    }

    /**
     * Arms widget refreshes every few minutes while the timer runs (so the ring advances) and one
     * right after it ends (so the ring and state reset).
     */
    fun scheduleBoilerRefresh(context: Context, endsAt: Long?) {
        val provider = BoilerWidgetReceiver::class.java.name
        val now = System.currentTimeMillis()
        if (endsAt == null || endsAt <= now) {
            HomeWidgetScheduler.cancel(context, provider)
            return
        }
        val ticks = generateSequence(now + BOILER_TICK_MS) { it + BOILER_TICK_MS }
            .takeWhile { it < endsAt }
            .toList()
        HomeWidgetScheduler.schedule(context, provider, ticks + (endsAt + 1_000))
    }

    suspend fun refreshAll(context: Context) {
        refresh(context, ListWidget())
        refresh(context, GridWidget())
        refresh(context, BoilerWidget())
        refresh(context, CompactWidget())
    }

    private suspend fun refresh(context: Context, widget: GlanceAppWidget) {
        GlanceAppWidgetManager(context).getGlanceIds(widget.javaClass).forEach { id ->
            updateAppWidgetState(context, HomeWidgetGlanceStateDefinition(), id) { it }
            widget.update(context, id)
        }
    }

    private fun entityBody(entityId: String) = JSONObject().put("entity_id", entityId)

    private inline fun <T> runOrNull(block: () -> T): T? =
        try {
            block()
        } catch (e: IOException) {
            Log.w(TAG, "Widget request failed", e)
            null
        } catch (e: JSONException) {
            Log.w(TAG, "Unexpected widget response", e)
            null
        }
}

internal fun WidgetBoiler.isExpired(now: Long = System.currentTimeMillis()) =
    endsAt != null && endsAt <= now
