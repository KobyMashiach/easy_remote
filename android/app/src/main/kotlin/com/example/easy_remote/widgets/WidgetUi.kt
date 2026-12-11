package com.example.easy_remote.widgets

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.ReadOnlyComposable
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.TextUnit
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.ColorFilter
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.action.Action
import androidx.glance.action.actionParametersOf
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidgetManager
import androidx.glance.appwidget.action.actionRunCallback
import androidx.glance.background
import androidx.glance.color.ColorProvider as DayNightColorProvider
import androidx.glance.layout.ContentScale
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.text.TextStyle
import androidx.glance.unit.ColorProvider
import com.example.easy_remote.MainActivity
import com.example.easy_remote.R
import es.antonborri.home_widget.actionStartActivity

/** The colours of one widget, already resolved for its [WidgetTheme]. */
internal class WidgetPalette(
    val background: ColorProvider,
    val card: ColorProvider,
    val onAccent: ColorProvider,
    val heatAccent: ColorProvider,
    val text: ColorProvider,
    val secondaryText: ColorProvider,
    val muted: ColorProvider,
    val white: ColorProvider,
    val ringTrack: ColorProvider,
    /** Layout of the boiler's live countdown, whose text colour cannot be set from Glance. */
    val countdownLayout: Int,
)

/**
 * Light and dark are fixed colours. "System" uses day/night colours, which the launcher
 * switches by itself when the phone's dark mode changes (Android 12+; older versions pick
 * the colour at the next widget refresh).
 */
internal fun widgetPalette(theme: WidgetTheme): WidgetPalette {
    fun pick(light: Long, dark: Long): ColorProvider = when (theme) {
        WidgetTheme.LIGHT -> ColorProvider(Color(light))
        WidgetTheme.DARK -> ColorProvider(Color(dark))
        WidgetTheme.SYSTEM -> DayNightColorProvider(day = Color(light), night = Color(dark))
    }
    return WidgetPalette(
        background = pick(0xFFF6F7F9, 0xFF14161A),
        card = pick(0xFFFFFFFF, 0xFF23262D),
        onAccent = ColorProvider(Color(0xFF2F6BFF)),
        heatAccent = ColorProvider(Color(0xFFFF7A1A)),
        text = pick(0xFF14161A, 0xFFF4F5F7),
        secondaryText = pick(0xFF6B7280, 0xFF9CA3AF),
        muted = pick(0xFFEDEFF3, 0xFF32363F),
        white = ColorProvider(Color.White),
        ringTrack = pick(0xFFFFE4D1, 0xFF4A2E1C),
        countdownLayout = when (theme) {
            WidgetTheme.LIGHT -> R.layout.widget_boiler_countdown
            WidgetTheme.DARK -> R.layout.widget_boiler_countdown_dark
            WidgetTheme.SYSTEM -> R.layout.widget_boiler_countdown_system
        },
    )
}

internal val LocalWidgetPalette = staticCompositionLocalOf { widgetPalette(WidgetTheme.LIGHT) }

/** The launcher's id of the placed widget, or `INVALID_APPWIDGET_ID` outside a real widget. */
internal fun appWidgetIdOf(context: Context, id: GlanceId): Int =
    try {
        GlanceAppWidgetManager(context).getAppWidgetId(id)
    } catch (e: IllegalArgumentException) {
        AppWidgetManager.INVALID_APPWIDGET_ID
    }

/** Provides the palette this widget chose in its settings to everything inside [content]. */
@Composable
internal fun WidgetThemed(prefs: SharedPreferences, appWidgetId: Int, content: @Composable () -> Unit) {
    CompositionLocalProvider(
        LocalWidgetPalette provides widgetPalette(WidgetStore.theme(prefs, appWidgetId)),
        content = content,
    )
}

/** The current widget's colours (see [WidgetThemed]). */
internal object WidgetColors {
    val Background: ColorProvider
        @Composable @ReadOnlyComposable get() = LocalWidgetPalette.current.background
    val Card: ColorProvider
        @Composable @ReadOnlyComposable get() = LocalWidgetPalette.current.card
    val OnAccent: ColorProvider
        @Composable @ReadOnlyComposable get() = LocalWidgetPalette.current.onAccent
    val HeatAccent: ColorProvider
        @Composable @ReadOnlyComposable get() = LocalWidgetPalette.current.heatAccent
    val Text: ColorProvider
        @Composable @ReadOnlyComposable get() = LocalWidgetPalette.current.text
    val SecondaryText: ColorProvider
        @Composable @ReadOnlyComposable get() = LocalWidgetPalette.current.secondaryText
    val Muted: ColorProvider
        @Composable @ReadOnlyComposable get() = LocalWidgetPalette.current.muted
    val White: ColorProvider
        @Composable @ReadOnlyComposable get() = LocalWidgetPalette.current.white
    val RingTrack: ColorProvider
        @Composable @ReadOnlyComposable get() = LocalWidgetPalette.current.ringTrack
}

internal fun iconRes(icon: String): Int = when (icon) {
    "light" -> R.drawable.ic_widget_light
    "switch" -> R.drawable.ic_widget_switch
    "climate" -> R.drawable.ic_widget_climate
    "cover" -> R.drawable.ic_widget_cover
    "boiler" -> R.drawable.ic_widget_boiler
    "fan" -> R.drawable.ic_widget_fan
    "plug" -> R.drawable.ic_widget_plug
    else -> R.drawable.ic_widget_power
}

internal fun deviceUri(entityId: String): Uri =
    Uri.Builder().scheme("easyremote").authority("device").appendQueryParameter("entity", entityId).build()

internal fun openDevice(context: Context, entityId: String): Action =
    actionStartActivity<MainActivity>(context, deviceUri(entityId))

internal fun openApp(context: Context): Action = actionStartActivity<MainActivity>(context)

/** Background toggle, or the deep link when the Tuya row has no power code and no IR hub. */
internal fun toggleAction(context: Context, device: WidgetDevice, backend: Backend): Action =
    if (backend == Backend.TUYA && device.tuya?.canToggle != true) {
        openDevice(context, device.entityId)
    } else {
        actionRunCallback<ToggleAction>(actionParametersOf(EntityIdKey to device.entityId))
    }

/** Boiler preset, or the deep link when the Tuya boiler has no power + countdown codes. */
internal fun boilerPresetAction(context: Context, boiler: WidgetBoiler, backend: Backend, minutes: Int): Action =
    if (backend == Backend.TUYA && boiler.tuya?.canRunTimer != true) {
        openDevice(context, boiler.entityId)
    } else {
        actionRunCallback<BoilerPresetAction>(actionParametersOf(MinutesKey to minutes))
    }

/** Boiler on/off, or the deep link when the Tuya boiler has no power code. */
internal fun boilerPowerAction(context: Context, boiler: WidgetBoiler, backend: Backend): Action =
    if (backend == Backend.TUYA && boiler.tuya?.powerCode == null) {
        openDevice(context, boiler.entityId)
    } else {
        actionRunCallback<BoilerPowerAction>()
    }

internal fun stateLabel(context: Context, device: WidgetDevice): String = context.getString(
    when {
        !device.isAvailable -> R.string.widget_state_unavailable
        device.isActive -> R.string.widget_state_on
        else -> R.string.widget_state_off
    }
)

internal fun textStyle(
    color: ColorProvider,
    size: TextUnit,
    weight: FontWeight = FontWeight.Normal,
) = TextStyle(color = color, fontSize = size, fontWeight = weight)

/** Paints a white shape drawable from res/drawable tinted with [color]. */
internal fun GlanceModifier.shapeBackground(shape: Int, color: ColorProvider): GlanceModifier = background(
    imageProvider = ImageProvider(shape),
    contentScale = ContentScale.FillBounds,
    colorFilter = ColorFilter.tint(color),
)

/** Rounded icon badge, filled with [accent] when active. */
@Composable
internal fun DeviceBadge(icon: String, active: Boolean, accent: ColorProvider, size: Dp) {
    Box(
        modifier = GlanceModifier
            .size(size)
            .shapeBackground(R.drawable.widget_shape_circle, if (active) accent else WidgetColors.Muted),
        contentAlignment = Alignment.Center,
    ) {
        Image(
            provider = ImageProvider(iconRes(icon)),
            contentDescription = null,
            modifier = GlanceModifier.size(size * 0.55f),
            colorFilter = ColorFilter.tint(
                if (active) WidgetColors.White else WidgetColors.SecondaryText
            ),
        )
    }
}

/** Shown when the app has not published any devices for the widget yet. */
@Composable
internal fun EmptyState(message: String) {
    val context = LocalContext.current
    Box(
        modifier = GlanceModifier.fillMaxSize().padding(16.dp).clickable(openApp(context)),
        contentAlignment = Alignment.Center,
    ) {
        Text(text = message, style = textStyle(WidgetColors.SecondaryText, 14.sp))
    }
}
