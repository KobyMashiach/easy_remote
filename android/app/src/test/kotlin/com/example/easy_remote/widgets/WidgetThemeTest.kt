package com.example.easy_remote.widgets

import org.junit.Assert.assertEquals
import org.junit.Test

class WidgetThemeTest {
    @Test
    fun storedIdsRoundTrip() {
        WidgetTheme.values().forEach { assertEquals(it, WidgetTheme.fromId(it.id)) }
    }

    @Test
    fun absentOrUnknownIsLight() {
        assertEquals(WidgetTheme.LIGHT, WidgetTheme.fromId(null))
        assertEquals(WidgetTheme.LIGHT, WidgetTheme.fromId(""))
        assertEquals(WidgetTheme.LIGHT, WidgetTheme.fromId("sepia"))
    }

    @Test
    fun surroundingSpaceIsIgnored() {
        assertEquals(WidgetTheme.DARK, WidgetTheme.fromId(" dark "))
    }

    @Test
    fun eachWidgetHasItsOwnKey() {
        assertEquals("er_theme_42", WidgetStore.themeKey(42))
    }
}
