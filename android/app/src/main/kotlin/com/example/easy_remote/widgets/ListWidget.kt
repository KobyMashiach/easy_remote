package com.example.easy_remote.widgets

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.LocalContext
import androidx.glance.action.clickable
import androidx.glance.appwidget.GlanceAppWidget
import androidx.glance.appwidget.cornerRadius
import androidx.glance.appwidget.lazy.LazyColumn
import androidx.glance.appwidget.lazy.items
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
import androidx.glance.layout.width
import androidx.glance.state.GlanceStateDefinition
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import com.example.easy_remote.R
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

class ListWidgetReceiver : HomeWidgetGlanceWidgetReceiver<ListWidget>() {
    override val glanceAppWidget = ListWidget()

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        WidgetStore.clearThemes(context, appWidgetIds)
        super.onDeleted(context, appWidgetIds)
    }
}

class ListWidget : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val appWidgetId = appWidgetIdOf(context, id)
        provideContent {
            val prefs = currentState<HomeWidgetGlanceState>().preferences
            WidgetThemed(prefs, appWidgetId) {
                ListContent(WidgetStore.devices(prefs, WidgetStore.KEY_LIST, limit = 8), WidgetStore.backend(prefs))
            }
        }
    }
}

@Composable
private fun ListContent(devices: List<WidgetDevice>, backend: Backend) {
    val context = LocalContext.current
    Column(
        modifier = GlanceModifier
            .fillMaxSize()
            .shapeBackground(R.drawable.widget_shape_rounded, WidgetColors.Background)
            .cornerRadius(20.dp)
            .padding(horizontal = 10.dp, vertical = 10.dp),
    ) {
        Text(
            text = context.getString(R.string.widget_list_title),
            style = textStyle(WidgetColors.Text, 15.sp, FontWeight.Bold),
            modifier = GlanceModifier.padding(start = 6.dp, bottom = 8.dp).clickable(openApp(context)),
        )
        if (devices.isEmpty()) {
            EmptyState(context.getString(R.string.widget_empty))
        } else {
            LazyColumn(modifier = GlanceModifier.fillMaxSize()) {
                items(devices, itemId = { it.entityId.hashCode().toLong() }) { device ->
                    Column {
                        ListRow(device, backend)
                        Spacer(GlanceModifier.height(6.dp))
                    }
                }
            }
        }
    }
}

@Composable
private fun ListRow(device: WidgetDevice, backend: Backend) {
    val context = LocalContext.current
    Row(
        modifier = GlanceModifier
            .fillMaxWidth()
            .shapeBackground(R.drawable.widget_shape_rounded, WidgetColors.Card)
            .cornerRadius(20.dp)
            .padding(horizontal = 10.dp, vertical = 8.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Row(
            modifier = GlanceModifier.defaultWeight().clickable(openDevice(context, device.entityId)),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            DeviceBadge(device.icon, device.isActive, WidgetColors.OnAccent, 36.dp)
            Spacer(GlanceModifier.width(10.dp))
            Column(modifier = GlanceModifier.defaultWeight()) {
                Text(
                    text = device.name,
                    style = textStyle(WidgetColors.Text, 14.sp, FontWeight.Medium),
                    maxLines = 1,
                )
                Text(
                    text = stateLabel(context, device),
                    style = textStyle(WidgetColors.SecondaryText, 12.sp),
                    maxLines = 1,
                )
            }
        }
        Spacer(GlanceModifier.width(8.dp))
        PowerButton(device, backend)
    }
}

@Composable
private fun PowerButton(device: WidgetDevice, backend: Backend) {
    val context = LocalContext.current
    val active = device.isActive
    Box(
        modifier = GlanceModifier
            .width(64.dp)
            .height(32.dp)
            .shapeBackground(R.drawable.widget_shape_pill, if (active) WidgetColors.OnAccent else WidgetColors.Muted)
            .cornerRadius(16.dp)
            .clickable(toggleAction(context, device, backend)),
        contentAlignment = Alignment.Center,
    ) {
        Text(
            text = context.getString(if (active) R.string.widget_state_on else R.string.widget_state_off),
            style = textStyle(
                if (active) WidgetColors.White else WidgetColors.SecondaryText,
                13.sp,
                FontWeight.Bold,
            ),
        )
    }
}
