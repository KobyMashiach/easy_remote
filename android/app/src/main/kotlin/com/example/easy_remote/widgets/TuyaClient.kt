package com.example.easy_remote.widgets

import android.content.SharedPreferences
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import java.security.MessageDigest
import javax.crypto.Mac
import javax.crypto.spec.SecretKeySpec
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject

/** Tuya answered `success:false`; [code] is Tuya's error code (-1 when absent). */
internal class TuyaApiException(val code: Int, message: String) : IOException("Tuya error $code: $message")

/** Cloud project keys, as stored in `er_tuya`. */
internal data class TuyaCredentials(val baseUrl: String, val accessId: String, val accessSecret: String)

/**
 * Tuya's request signature (see docs/home_widgets_contract.md). Kept free of Android and org.json
 * types so it can be checked by a plain JVM unit test.
 */
internal object TuyaSigner {
    fun sign(
        accessId: String,
        secret: String,
        accessToken: String,
        t: Long,
        method: String,
        body: String,
        url: String,
    ): String {
        val bodyHash = hex(MessageDigest.getInstance("SHA-256").digest(body.toByteArray(Charsets.UTF_8)))
        val stringToSign = "$method\n$bodyHash\n\n$url"
        val message = accessId + accessToken + t + stringToSign
        val mac = Mac.getInstance("HmacSHA256")
        mac.init(SecretKeySpec(secret.toByteArray(Charsets.UTF_8), "HmacSHA256"))
        return hex(mac.doFinal(message.toByteArray(Charsets.UTF_8))).uppercase()
    }

    /** The path and its query, keys sorted and unencoded: the form both sent and signed. */
    fun pathWithQuery(path: String, query: Map<String, String> = emptyMap()): String {
        if (query.isEmpty()) return path
        return path + "?" + query.keys.sorted().joinToString("&") { "$it=${query[it]}" }
    }

    private const val HEX = "0123456789abcdef"

    private fun hex(bytes: ByteArray): String = buildString(bytes.size * 2) {
        bytes.forEach {
            val b = it.toInt() and 0xFF
            append(HEX[b ushr 4]).append(HEX[b and 0x0F])
        }
    }
}

/**
 * Minimal Tuya cloud OpenAPI client for the widgets. The project token is cached in the widget
 * preferences (`er_tuya_token`) and refreshed once when Tuya reports it invalid or expired.
 */
internal class TuyaClient(
    private val prefs: SharedPreferences,
    private val credentials: TuyaCredentials,
    private val clock: () -> Long = System::currentTimeMillis,
) {
    /** Sends data-point commands, e.g. `listOf("switch_1" to true, "countdown_1" to 3600)`. */
    fun sendCommands(deviceId: String, commands: List<Pair<String, Any>>) {
        val array = JSONArray()
        commands.forEach { (code, value) -> array.put(JSONObject().put("code", code).put("value", value)) }
        call("POST", "/v1.0/iot-03/devices/$deviceId/commands", JSONObject().put("commands", array).toString())
    }

    /** Current data points of a device, code → value. */
    fun readStatus(deviceId: String): Map<String, Any?> {
        val result = call("GET", "/v1.0/iot-03/devices/$deviceId/status", "") as? JSONArray
            ?: throw JSONException("status result is not an array")
        return (0 until result.length())
            .mapNotNull { result.optJSONObject(it) }
            .associate { it.optString("code") to it.opt("value") }
    }

    /** Powers an air conditioner learned on an IR hub. IR is one-way: nothing to read back. */
    fun sendIrPower(hubId: String, remoteId: String, on: Boolean) {
        val body = JSONObject().put("code", "power").put("value", if (on) 1 else 0).toString()
        call("POST", "/v2.0/infrareds/$hubId/air-conditioners/$remoteId/command", body)
    }

    /** Runs an IR air conditioner in a full state: power, mode, temperature and fan. */
    fun sendIrState(hubId: String, remoteId: String, power: Int, mode: Int, temp: Int, wind: Int) {
        val body = JSONObject()
            .put("power", power).put("mode", mode).put("temp", temp).put("wind", wind)
            .toString()
        call("POST", "/v2.0/infrareds/$hubId/air-conditioners/$remoteId/scenes/command", body)
    }

    private fun call(method: String, url: String, body: String): Any? {
        val token = accessToken()
        return try {
            request(method, url, body, token)
        } catch (e: TuyaApiException) {
            if (e.code !in TOKEN_ERRORS) throw e
            clearToken()
            request(method, url, body, accessToken())
        }
    }

    private fun accessToken(): String {
        cachedToken()?.let { return it }
        val result = request("GET", TuyaSigner.pathWithQuery("/v1.0/token", mapOf("grant_type" to "1")), "", "")
            as? JSONObject ?: throw JSONException("token result is not an object")
        val token = result.getString("access_token")
        val expiresAt = clock() + result.getLong("expire_time") * 1000
        prefs.edit()
            .putString(KEY_TOKEN, JSONObject().put("access_token", token).put("expires_at_ms", expiresAt).toString())
            .commit()
        return token
    }

    private fun cachedToken(): String? {
        val json = prefs.getString(KEY_TOKEN, null) ?: return null
        return try {
            val cached = JSONObject(json)
            val token = cached.optString("access_token")
            val expiresAt = cached.optLong("expires_at_ms", 0)
            token.takeIf { it.isNotEmpty() && expiresAt - clock() > TOKEN_MARGIN_MS }
        } catch (e: JSONException) {
            null
        }
    }

    private fun clearToken() {
        prefs.edit().remove(KEY_TOKEN).commit()
    }

    /** One signed request; [body] is hashed and sent as the very same UTF-8 bytes. */
    private fun request(method: String, url: String, body: String, token: String): Any? {
        val t = clock()
        val sign = TuyaSigner.sign(credentials.accessId, credentials.accessSecret, token, t, method, body, url)
        val connection = (URL(credentials.baseUrl + url).openConnection() as HttpURLConnection).apply {
            requestMethod = method
            connectTimeout = CONNECT_TIMEOUT_MS
            readTimeout = READ_TIMEOUT_MS
            setRequestProperty("client_id", credentials.accessId)
            setRequestProperty("sign", sign)
            setRequestProperty("sign_method", "HMAC-SHA256")
            setRequestProperty("t", t.toString())
            setRequestProperty("access_token", token)
            setRequestProperty("lang", "en")
            setRequestProperty("Content-Type", "application/json")
            setRequestProperty("Accept", "application/json")
        }
        try {
            if (body.isNotEmpty()) {
                connection.doOutput = true
                connection.outputStream.use { it.write(body.toByteArray(Charsets.UTF_8)) }
            }
            val code = connection.responseCode
            val stream = (if (code in 200..299) connection.inputStream else connection.errorStream)
                ?: throw IOException("Tuya answered HTTP $code")
            val text = stream.bufferedReader().use { it.readText() }
            val json = try {
                JSONObject(text)
            } catch (e: JSONException) {
                throw IOException("Tuya answered HTTP $code with no JSON", e)
            }
            if (!json.optBoolean("success", false)) {
                throw TuyaApiException(json.optInt("code", -1), json.optString("msg"))
            }
            return json.opt("result")
        } finally {
            connection.disconnect()
        }
    }

    companion object {
        const val KEY_TOKEN = "er_tuya_token"
        private const val CONNECT_TIMEOUT_MS = 4_000
        private const val READ_TIMEOUT_MS = 10_000
        private const val TOKEN_MARGIN_MS = 60_000L
        private val TOKEN_ERRORS = setOf(1010, 1011)

        fun from(prefs: SharedPreferences): TuyaClient? {
            val credentials = WidgetStore.tuyaCredentials(prefs) ?: return null
            return TuyaClient(prefs, credentials)
        }
    }
}
