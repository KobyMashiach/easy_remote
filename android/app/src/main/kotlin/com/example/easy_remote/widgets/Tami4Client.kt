package com.example.easy_remote.widgets

import android.util.Base64
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject

internal class Tami4HttpException(val code: Int) : IOException("Tami4 answered HTTP $code")

/** The refresh token was rejected: a new one has to be entered in the app. */
internal class Tami4AuthException : IOException("Tami4 refresh token rejected")

/**
 * What the widget keeps about the Tami4 Edge account. Only [refreshToken] comes from the app;
 * the rest is cached here so a tap is usually a single request.
 */
internal data class Tami4Session(
    val refreshToken: String,
    val accessToken: String? = null,
    val expiresAtMs: Long = 0,
    val deviceId: String? = null,
) {
    fun hasFreshToken(now: Long = System.currentTimeMillis()) =
        accessToken != null && expiresAtMs - now > TOKEN_MARGIN_MS

    private companion object {
        const val TOKEN_MARGIN_MS = 60_000L
    }
}

/**
 * Strauss' cloud API as used by the Tami4 Edge app (unofficial; the same calls as Home
 * Assistant's `tami4` integration). Signing in (SMS code) is not done here: the app is given a
 * refresh token. Strauss rotates the refresh token, so every change is handed to [onSession].
 */
internal class Tami4Client(
    private var session: Tami4Session,
    private val onSession: (Tami4Session) -> Unit,
) {
    /** Starts boiling. HTTP 502 means the bar is already boiling, which is fine. */
    fun boil() {
        val deviceId = session.deviceId ?: fetchDeviceId()
        val response = authorized("POST", "$API/api/v1/device/$deviceId/startBoiling")
        if (!response.ok && response.code != HttpURLConnection.HTTP_BAD_GATEWAY) {
            throw Tami4HttpException(response.code)
        }
    }

    private fun fetchDeviceId(): String {
        val response = authorized("GET", "$API/api/v1/device")
        if (!response.ok) throw Tami4HttpException(response.code)
        val id = JSONArray(response.body).optJSONObject(0)?.opt("id")?.toString()
        if (id.isNullOrEmpty() || id == "null") throw IOException("No Tami4 device on this account")
        update(session.copy(deviceId = id))
        return id
    }

    /** Sends with the access token; one retry with a new token when the server rejects it. */
    private fun authorized(method: String, url: String): Response {
        if (!session.hasFreshToken()) refresh()
        val first = send(method, url, bearer = session.accessToken)
        if (first.code != HttpURLConnection.HTTP_UNAUTHORIZED) return first
        refresh()
        return send(method, url, bearer = session.accessToken)
    }

    private fun refresh() {
        val response = send(
            "POST",
            "$AUTH/api/v1/auth/token/refresh",
            body = JSONObject().put("refreshToken", session.refreshToken).toString(),
            apiKey = true,
        )
        if ("Invalid refresh token" in response.body ||
            response.code == HttpURLConnection.HTTP_UNAUTHORIZED ||
            response.code == HttpURLConnection.HTTP_FORBIDDEN
        ) {
            throw Tami4AuthException()
        }
        if (!response.ok) throw Tami4HttpException(response.code)
        val json = JSONObject(response.body)
        val accessToken = json.getString("accessToken")
        val rotated = if (json.isNull("refreshToken")) "" else json.optString("refreshToken")
        update(
            session.copy(
                refreshToken = rotated.ifEmpty { session.refreshToken },
                accessToken = accessToken,
                expiresAtMs = expiryOf(accessToken),
            )
        )
    }

    private fun update(next: Tami4Session) {
        session = next
        onSession(next)
    }

    private class Response(val code: Int, val body: String) {
        val ok get() = code in 200..299
    }

    private fun send(
        method: String,
        url: String,
        body: String? = null,
        bearer: String? = null,
        apiKey: Boolean = false,
    ): Response {
        val connection = (URL(url).openConnection() as HttpURLConnection).apply {
            requestMethod = method
            connectTimeout = CONNECT_TIMEOUT_MS
            readTimeout = READ_TIMEOUT_MS
            setRequestProperty("Accept", "application/json")
            if (bearer != null) setRequestProperty("Authorization", "Bearer $bearer")
            if (apiKey) setRequestProperty("X-Api-Key", APP_API_KEY)
        }
        try {
            if (method != "GET") {
                val bytes = (body ?: "").toByteArray()
                connection.doOutput = true
                connection.setFixedLengthStreamingMode(bytes.size)
                if (body != null) connection.setRequestProperty("Content-Type", "application/json")
                connection.outputStream.use { it.write(bytes) }
            }
            val code = connection.responseCode
            val stream = if (code in 200..299) connection.inputStream else connection.errorStream
            return Response(code, stream?.bufferedReader()?.use { it.readText() } ?: "")
        } finally {
            connection.disconnect()
        }
    }

    companion object {
        private const val API = "https://swelcustomers.strauss-water.com"
        private const val AUTH = "https://authentication-prod.strauss-group.com"

        /** The Tami4 Edge app's own client key, sent with token requests (not a user secret). */
        private const val APP_API_KEY = "96787682-rrzh-0995-v9sz-cfdad9ac7072"
        private const val CONNECT_TIMEOUT_MS = 4_000
        private const val READ_TIMEOUT_MS = 8_000

        /** `exp` of the JWT in epoch ms, or 0 (never cached) when it cannot be read. */
        internal fun expiryOf(jwt: String): Long {
            val payload = jwt.split('.').getOrNull(1) ?: return 0
            return try {
                val json = String(Base64.decode(payload, Base64.URL_SAFE or Base64.NO_PADDING or Base64.NO_WRAP))
                JSONObject(json).getLong("exp") * 1000
            } catch (e: IllegalArgumentException) {
                0
            } catch (e: JSONException) {
                0
            }
        }
    }
}
