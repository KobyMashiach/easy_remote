package com.example.easy_remote.widgets

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.RectF
import android.os.SystemClock
import android.widget.RemoteViews
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.action.Action
import androidx.glance.action.clickable
import androidx.glance.appwidget.AndroidRemoteViews
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.currentState
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.Row
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.fillMaxWidth
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.layout.width
import androidx.glance.state.GlanceStateDefinition
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import com.example.easy_remote.R
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

class BoilerWidgetReceiver : HomeWidgetGlanceWidgetReceiver<BoilerWidget>() {
    override val glanceAppWidget = BoilerWidget()
}

class BoilerWidget : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            val prefs = currentState<HomeWidgetGlanceState>().preferences
            val boiler = WidgetStore.boiler(prefs)
            if (boiler == null) {
                Box(modifier = rootModifier()) {
                    EmptyState(LocalContext.current.getString(R.string.widget_boiler_empty))
                }
            } else {
                BoilerContent(boiler, WidgetStore.backend(prefs))
            }
        }
    }
}

private val PRESET_MINUTES = listOf(30, 60, 90, 120)
private const val RING_SIZE_DP = 116

private fun rootModifier() = GlanceModifier
    .fillMaxSize()
    .shapeBackground(R.drawable.widget_shape_rounded, WidgetColors.Background)
    .cornerRadius(20.dp)

@Composable
private fun BoilerContent(boiler: WidgetBoiler, backend: Backend) {
    val context = LocalContext.current
    val now = System.currentTimeMillis()
    val expired = boiler.isExpired(now)
    val active = boiler.isActive && !expired
    val remaining = if (active) boiler.remainingMs(now) else 0L
    val running = remaining > 0

    LaunchedEffect(boiler.endsAt, expired) {
        if (expired) {
            DeviceController.settleExpiredBoiler(context)
        } else {
            DeviceController.scheduleBoilerRefresh(context, boiler.endsAt)
        }
    }

    Column(
        modifier = rootModifier().padding(12.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        Row(modifier = GlanceModifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
            DeviceBadge("boiler", active, WidgetColors.HeatAccent, 30.dp)
            Spacer(GlanceModifier.width(8.dp))
            Text(
                text = boiler.name,
                style = textStyle(WidgetColors.Text, 15.sp, FontWeight.Bold),
                maxLines = 1,
                modifier = GlanceModifier.defaultWeight().clickable(openDevice(context, boiler.entityId)),
            )
            StatusPill(active, boilerPowerAction(context, boiler, backend))
        }
        Spacer(GlanceModifier.defaultWeight())
        Box(modifier = GlanceModifier.size(RING_SIZE_DP.dp), contentAlignment = Alignment.Center) {
            Image(
                provider = ImageProvider(
                    ringBitmap(context, if (running) boiler.remainingFraction(now) else 0f)
                ),
                contentDescription = null,
                modifier = GlanceModifier.fillMaxSize(),
            )
            Column(horizontalAlignment = Alignment.CenterHorizontally) {
                Text(
                    text = context.getString(R.string.widget_boiler_remaining),
                    style = textStyle(WidgetColors.SecondaryText, 11.sp),
                )
                if (running) {
                    AndroidRemoteViews(remoteViews = countdownViews(context, remaining))
                } else {
                    Text(
                        text = "00:00:00",
                        style = textStyle(WidgetColors.Text, 20.sp, FontWeight.Bold),
                    )
                }
            }
        }
        Spacer(GlanceModifier.defaultWeight())
        Row(modifier = GlanceModifier.fillMaxWidth()) {
            PRESET_MINUTES.forEachIndexed { index, minutes ->
                if (index > 0) Spacer(GlanceModifier.width(6.dp))
                PresetPill(
                    minutes = minutes,
                    selected = running && boiler.durationMs == minutes * 60_000L,
                    modifier = GlanceModifier.defaultWeight(),
                    action = boilerPresetAction(context, boiler, backend, minutes),
                )
            }
        }
    }
}

@Composable
private fun StatusPill(active: Boolean, action: Action) {
    val context = LocalContext.current
    Row(
        modifier = GlanceModifier
            .shapeBackground(R.drawable.widget_shape_pill, if (active) WidgetColors.HeatAccent else WidgetColors.Card)
            .cornerRadius(14.dp)
            .clickable(action)
            .padding(horizontal = 10.dp, vertical = 5.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Box(
            modifier = GlanceModifier
                .size(8.dp)
                .shapeBackground(R.drawable.widget_shape_circle, if (active) WidgetColors.White else WidgetColors.SecondaryText),
        ) {}
        Spacer(GlanceModifier.width(6.dp))
        Text(
            text = context.getString(if (active) R.string.widget_state_on else R.string.widget_state_off),
            style = textStyle(if (active) WidgetColors.White else WidgetColors.Text, 12.sp, FontWeight.Bold),
        )
    }
}

@Composable
private fun PresetPill(minutes: Int, selected: Boolean, modifier: GlanceModifier, action: Action) {
    val context = LocalContext.current
    Box(
        modifier = modifier
            .height(32.dp)
            .shapeBackground(R.drawable.widget_shape_pill, if (selected) WidgetColors.HeatAccent else WidgetColors.Card)
            .cornerRadius(16.dp)
            .clickable(action),
        contentAlignment = Alignment.Center,
    ) {
        Text(
            text = context.getString(R.string.widget_boiler_preset, minutes),
            style = textStyle(if (selected) WidgetColors.White else WidgetColors.Text, 12.sp, FontWeight.Bold),
        )
    }
}

private fun countdownViews(context: Context, remainingMs: Long) =
    RemoteViews(context.packageName, R.layout.widget_boiler_countdown).apply {
        setChronometerCountDown(R.id.boiler_countdown, true)
        setChronometer(R.id.boiler_countdown, SystemClock.elapsedRealtime() + remainingMs, null, true)
    }

private fun ringBitmap(context: Context, fraction: Float): Bitmap {
    val sizePx = (RING_SIZE_DP * context.resources.displayMetrics.density).toInt().coerceIn(64, 360)
    val bitmap = Bitmap.createBitmap(sizePx, sizePx, Bitmap.Config.ARGB_8888)
    val stroke = sizePx * 0.085f
    val bounds = RectF(stroke / 2, stroke / 2, sizePx - stroke / 2, sizePx - stroke / 2)
    val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.STROKE
        strokeWidth = stroke
        strokeCap = Paint.Cap.ROUND
    }
    Canvas(bitmap).apply {
        paint.color = RING_TRACK_COLOR
        drawArc(bounds, 0f, 360f, false, paint)
        if (fraction > 0f) {
            paint.color = RING_PROGRESS_COLOR
            drawArc(bounds, -90f, 360f * fraction, false, paint)
        }
    }
    return bitmap
}

private const val RING_TRACK_COLOR = 0xFFFFE4D1.toInt()
private const val RING_PROGRESS_COLOR = 0xFFFF7A1A.toInt()
