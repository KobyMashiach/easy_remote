package com.example.easy_remote.widgets

import android.content.SharedPreferences
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import org.json.JSONArray
import org.json.JSONObject

internal class HaHttpException(val code: Int) : IOException("Home Assistant answered HTTP $code")

/**
 * Minimal Home Assistant REST client. Base URLs are tried in order; a URL that cannot be reached
 * moves on to the next one, while an HTTP error from a reachable server is final.
 */
internal class HaClient(private val baseUrls: List<String>, private val token: String) {
    private var preferredBase: String? = null

    fun post(path: String, body: JSONObject) {
        request("POST", path, body.toString())
    }

    fun get(path: String): String = request("GET", path, null)

    fun delete(path: String, allowNotFound: Boolean = false) {
        try {
            request("DELETE", path, null)
        } catch (e: HaHttpException) {
            if (!(allowNotFound && e.code == HttpURLConnection.HTTP_NOT_FOUND)) throw e
        }
    }

    fun state(entityId: String): String = JSONObject(get("/api/states/$entityId")).getString("state")

    private fun request(method: String, path: String, body: String?): String {
        val bases = listOfNotNull(preferredBase) + baseUrls.filter { it != preferredBase }
        var lastError: IOException = IOException("No Home Assistant URL configured")
        for (base in bases) {
            val connection = (URL(base + path).openConnection() as HttpURLConnection).apply {
                requestMethod = method
                connectTimeout = CONNECT_TIMEOUT_MS
                readTimeout = READ_TIMEOUT_MS
                setRequestProperty("Authorization", "Bearer $token")
                setRequestProperty("Accept", "application/json")
            }
            try {
                try {
                    if (body != null) {
                        connection.doOutput = true
                        connection.setRequestProperty("Content-Type", "application/json")
                        connection.outputStream.use { it.write(body.toByteArray()) }
                    }
                    connection.responseCode
                } catch (e: IOException) {
                    lastError = e
                    continue
                }
                preferredBase = base
                val code = connection.responseCode
                if (code !in 200..299) throw HaHttpException(code)
                return connection.inputStream.bufferedReader().use { it.readText() }
            } finally {
                connection.disconnect()
            }
        }
        throw lastError
    }

    companion object {
        private const val CONNECT_TIMEOUT_MS = 4_000
        private const val READ_TIMEOUT_MS = 10_000

        fun from(prefs: SharedPreferences): HaClient? {
            val token = WidgetStore.token(prefs) ?: return null
            val urls = WidgetStore.baseUrls(prefs).ifEmpty { return null }
            return HaClient(urls, token)
        }
    }
}

internal object AutoOffAutomation {
    fun id(entityId: String) = "easyremote_autooff_" + entityId.replace('.', '_')

    fun build(entityId: String, endsAtMs: Long, durationMs: Long): JSONObject {
        val end = Date(endsAtMs)
        val time = SimpleDateFormat("HH:mm:ss", Locale.US).format(end)
        val date = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(end)
        return JSONObject()
            .put("id", id(entityId))
            .put("alias", "easyRemote · auto-off · $entityId")
            .put("description", "Created by easyRemote")
            .put("mode", "single")
            .put("triggers", JSONArray().put(JSONObject().put("trigger", "time").put("at", time)))
            .put(
                "conditions",
                JSONArray().put(
                    JSONObject()
                        .put("condition", "template")
                        .put("value_template", "{{ now().strftime('%Y-%m-%d') == '$date' }}")
                ),
            )
            .put(
                "actions",
                JSONArray().put(
                    JSONObject()
                        .put("action", "homeassistant.turn_off")
                        .put("target", JSONObject().put("entity_id", entityId))
                ),
            )
            .put(
                "variables",
                JSONObject().put(
                    "easyremote",
                    JSONObject()
                        .put("kind", "autoOff")
                        .put("entity_id", entityId)
                        .put("ends_at_ms", endsAtMs)
                        .put("duration_ms", durationMs),
                ),
            )
    }
}
