package com.example.easy_remote.widgets

import android.content.Context
import android.net.Uri
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.TextUnit
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.ColorFilter
import androidx.glance.GlanceModifier
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.action.Action
import androidx.glance.action.actionParametersOf
import androidx.glance.action.clickable
import androidx.glance.appwidget.action.actionRunCallback
import androidx.glance.background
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

internal object WidgetColors {
    val Background = Color(0xFFF6F7F9)
    val Card = Color(0xFFFFFFFF)
    val OnAccent = Color(0xFF2F6BFF)
    val HeatAccent = Color(0xFFFF7A1A)
    val Text = Color(0xFF14161A)
    val SecondaryText = Color(0xFF6B7280)
    val Muted = Color(0xFFEDEFF3)
    val White = Color.White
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
    color: Color,
    size: TextUnit,
    weight: FontWeight = FontWeight.Normal,
) = TextStyle(color = ColorProvider(color), fontSize = size, fontWeight = weight)

/** Paints a white shape drawable from res/drawable tinted with [color]. */
internal fun GlanceModifier.shapeBackground(shape: Int, color: Color): GlanceModifier = background(
    imageProvider = ImageProvider(shape),
    contentScale = ContentScale.FillBounds,
    colorFilter = ColorFilter.tint(ColorProvider(color)),
)

/** Rounded icon badge, filled with [accent] when active. */
@Composable
internal fun DeviceBadge(icon: String, active: Boolean, accent: Color, size: Dp) {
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
                ColorProvider(if (active) WidgetColors.White else WidgetColors.SecondaryText)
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
