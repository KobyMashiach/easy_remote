package com.example.easy_remote.widgets

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.ColorFilter
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.Image
import androidx.glance.ImageProvider
import androidx.glance.LocalContext
import androidx.glance.action.Action
import androidx.glance.action.clickable
import androidx.glance.appwidget.CircularProgressIndicator
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.action.actionRunCallback
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.provideContent
import androidx.glance.currentState
import androidx.glance.layout.Alignment
import androidx.glance.layout.Box
import androidx.glance.layout.Column
import androidx.glance.layout.Spacer
import androidx.glance.layout.fillMaxSize
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.state.GlanceStateDefinition
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import androidx.glance.unit.ColorProvider
import com.example.easy_remote.R
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

/** 1x1 button: boils water on a Tami4 Edge bar. Opens the app until a token is saved. */
class Tami4WidgetReceiver : HomeWidgetGlanceWidgetReceiver<Tami4Widget>() {
    override val glanceAppWidget = Tami4Widget()
}

class Tami4Widget : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            val prefs = currentState<HomeWidgetGlanceState>().preferences
            val appContext = LocalContext.current
            ShortcutButton(
                icon = R.drawable.ic_widget_water,
                idleLabel = R.string.widget_tami4_label,
                doneLabel = R.string.widget_tami4_done,
                accent = WidgetColors.HeatAccent,
                status = WidgetStore.shortcutStatus(prefs, WidgetStore.KEY_TAMI4_STATUS),
                action = if (WidgetStore.tami4Session(prefs) == null) {
                    openApp(appContext)
                } else {
                    actionRunCallback<Tami4BoilAction>()
                },
            )
        }
    }
}

/** 1x1 button: turns a TV on with Wake-on-LAN. Opens the app until a MAC address is saved. */
class TvWidgetReceiver : HomeWidgetGlanceWidgetReceiver<TvWidget>() {
    override val glanceAppWidget = TvWidget()
}

class TvWidget : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            val prefs = currentState<HomeWidgetGlanceState>().preferences
            val appContext = LocalContext.current
            ShortcutButton(
                icon = R.drawable.ic_widget_tv,
                idleLabel = R.string.widget_tv_label,
                doneLabel = R.string.widget_tv_done,
                accent = WidgetColors.OnAccent,
                status = WidgetStore.shortcutStatus(prefs, WidgetStore.KEY_TV_STATUS),
                action = if (WidgetStore.tvMac(prefs) == null) {
                    openApp(appContext)
                } else {
                    actionRunCallback<TvWakeAction>()
                },
            )
        }
    }
}

private val FailedColor = Color(0xFFE5484D)

@Composable
private fun ShortcutButton(
    icon: Int,
    idleLabel: Int,
    doneLabel: Int,
    accent: Color,
    status: ShortcutStatus,
    action: Action,
) {
    val context = LocalContext.current
    val fill = when (status) {
        ShortcutStatus.IDLE -> WidgetColors.Muted
        ShortcutStatus.FAILED -> FailedColor
        else -> accent
    }
    val label = when (status) {
        ShortcutStatus.DONE -> doneLabel
        ShortcutStatus.FAILED -> R.string.widget_shortcut_failed
        else -> idleLabel
    }
    Box(
        modifier = GlanceModifier
            .fillMaxSize()
            .shapeBackground(R.drawable.widget_shape_rounded, WidgetColors.Background)
            .cornerRadius(20.dp)
            .clickable(action)
            .padding(4.dp),
        contentAlignment = Alignment.Center,
    ) {
        Column(horizontalAlignment = Alignment.CenterHorizontally) {
            Box(
                modifier = GlanceModifier.size(40.dp).shapeBackground(R.drawable.widget_shape_circle, fill),
                contentAlignment = Alignment.Center,
            ) {
                if (status == ShortcutStatus.WORKING) {
                    CircularProgressIndicator(
                        modifier = GlanceModifier.size(22.dp),
                        color = ColorProvider(WidgetColors.White),
                    )
                } else {
                    Image(
                        provider = ImageProvider(
                            when (status) {
                                ShortcutStatus.DONE -> R.drawable.ic_widget_check
                                ShortcutStatus.FAILED -> R.drawable.ic_widget_error
                                else -> icon
                            }
                        ),
                        contentDescription = context.getString(label),
                        modifier = GlanceModifier.size(22.dp),
                        colorFilter = ColorFilter.tint(
                            ColorProvider(if (status == ShortcutStatus.IDLE) accent else WidgetColors.White)
                        ),
                    )
                }
            }
            Spacer(GlanceModifier.height(3.dp))
            Text(
                text = context.getString(label),
                style = textStyle(WidgetColors.Text, 10.sp, FontWeight.Bold),
                maxLines = 1,
            )
        }
    }
}
