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
import androidx.glance.appwidget.lazy.GridCells
import androidx.glance.appwidget.lazy.LazyVerticalGrid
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
import androidx.glance.layout.padding
import androidx.glance.layout.width
import androidx.glance.state.GlanceStateDefinition
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import com.example.easy_remote.R
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

/**
 * The List widget's devices, two to a row and without the power pill: the icon badge is the
 * toggle (coloured when on, grey when off), the name opens the device.
 */
class CompactWidgetReceiver : HomeWidgetGlanceWidgetReceiver<CompactWidget>() {
    override val glanceAppWidget = CompactWidget()
}

class CompactWidget : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        provideContent {
            val prefs = currentState<HomeWidgetGlanceState>().preferences
            CompactContent(WidgetStore.devices(prefs, WidgetStore.KEY_LIST, limit = 8), WidgetStore.backend(prefs))
        }
    }
}

@Composable
private fun CompactContent(devices: List<WidgetDevice>, backend: Backend) {
    val context = LocalContext.current
    Column(
        modifier = GlanceModifier
            .fillMaxSize()
            .shapeBackground(R.drawable.widget_shape_rounded, WidgetColors.Background)
            .cornerRadius(20.dp)
            .padding(horizontal = 7.dp, vertical = 10.dp),
    ) {
        Text(
            text = context.getString(R.string.widget_list_title),
            style = textStyle(WidgetColors.Text, 15.sp, FontWeight.Bold),
            modifier = GlanceModifier.padding(start = 9.dp, bottom = 5.dp).clickable(openApp(context)),
        )
        if (devices.isEmpty()) {
            EmptyState(context.getString(R.string.widget_empty))
        } else {
            LazyVerticalGrid(gridCells = GridCells.Fixed(2), modifier = GlanceModifier.fillMaxSize()) {
                items(devices, itemId = { it.entityId.hashCode().toLong() }) { device ->
                    Box(modifier = GlanceModifier.padding(3.dp)) {
                        CompactCell(device, backend)
                    }
                }
            }
        }
    }
}

@Composable
private fun CompactCell(device: WidgetDevice, backend: Backend) {
    val context = LocalContext.current
    Row(
        modifier = GlanceModifier
            .fillMaxWidth()
            .shapeBackground(R.drawable.widget_shape_rounded, WidgetColors.Card)
            .cornerRadius(20.dp)
            .padding(horizontal = 8.dp, vertical = 8.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Box(modifier = GlanceModifier.clickable(toggleAction(context, device, backend))) {
            DeviceBadge(device.icon, device.isActive, WidgetColors.OnAccent, 36.dp)
        }
        Spacer(GlanceModifier.width(8.dp))
        Column(modifier = GlanceModifier.defaultWeight().clickable(openDevice(context, device.entityId))) {
            Text(
                text = device.name,
                style = textStyle(WidgetColors.Text, 14.sp, FontWeight.Medium),
                maxLines = 1,
            )
            Text(
                text = stateLabel(context, device),
                style = textStyle(
                    if (device.isActive) WidgetColors.OnAccent else WidgetColors.SecondaryText,
                    12.sp,
                ),
                maxLines = 1,
            )
        }
    }
}
