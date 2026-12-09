package com.example.easy_remote.widgets

import org.junit.Assert.assertEquals
import org.junit.Test

/** Reference signatures computed independently with Tuya's official Python formula. */
class TuyaSignerTest {
    @Test
    fun tokenRequestSignature() {
        val url = TuyaSigner.pathWithQuery("/v1.0/token", mapOf("grant_type" to "1"))
        assertEquals("/v1.0/token?grant_type=1", url)
        assertEquals(
            "C58498CBE4D412A3FFAC994B81C314E1699F20B5D01E1350B8534D50B9929BEA",
            TuyaSigner.sign("abcd1234", "secretXYZ", "", 1765210000000L, "GET", "", url),
        )
    }

    @Test
    fun commandRequestSignature() {
        assertEquals(
            "939484603325DB3ABAF7174D4379091B8880414203F82D7A95810F7B3E541E91",
            TuyaSigner.sign(
                "abcd1234",
                "secretXYZ",
                "tok987",
                1765210000000L,
                "POST",
                "{\"commands\":[{\"code\":\"switch_1\",\"value\":true}]}",
                "/v1.0/iot-03/devices/dev1/commands",
            ),
        )
    }

    @Test
    fun queryKeysAreSortedAndUnencoded() {
        assertEquals("/p?a=1&b=x y", TuyaSigner.pathWithQuery("/p", mapOf("b" to "x y", "a" to "1")))
        assertEquals("/p", TuyaSigner.pathWithQuery("/p"))
    }
}
