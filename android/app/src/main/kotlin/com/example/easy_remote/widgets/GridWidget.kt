package com.example.easy_remote.widgets

import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.glance.ColorFilter
import androidx.glance.GlanceId
import androidx.glance.GlanceModifier
import androidx.glance.Image
import androidx.glance.ImageProvider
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
import androidx.glance.layout.height
import androidx.glance.layout.padding
import androidx.glance.layout.size
import androidx.glance.state.GlanceStateDefinition
import androidx.glance.text.FontWeight
import androidx.glance.text.Text
import com.example.easy_remote.R
import es.antonborri.home_widget.HomeWidgetGlanceState
import es.antonborri.home_widget.HomeWidgetGlanceStateDefinition
import es.antonborri.home_widget.HomeWidgetGlanceWidgetReceiver

class GridWidgetReceiver : HomeWidgetGlanceWidgetReceiver<GridWidget>() {
    override val glanceAppWidget = GridWidget()

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        WidgetStore.clearThemes(context, appWidgetIds)
        super.onDeleted(context, appWidgetIds)
    }
}

class GridWidget : GlanceAppWidget() {
    override val stateDefinition: GlanceStateDefinition<*> = HomeWidgetGlanceStateDefinition()

    override suspend fun provideGlance(context: Context, id: GlanceId) {
        val appWidgetId = appWidgetIdOf(context, id)
        provideContent {
            val prefs = currentState<HomeWidgetGlanceState>().preferences
            WidgetThemed(prefs, appWidgetId) {
                GridContent(WidgetStore.devices(prefs, WidgetStore.KEY_GRID, limit = 6), WidgetStore.backend(prefs))
            }
        }
    }
}

@Composable
private fun GridContent(devices: List<WidgetDevice>, backend: Backend) {
    val context = LocalContext.current
    Box(
        modifier = GlanceModifier
            .fillMaxSize()
            .shapeBackground(R.drawable.widget_shape_rounded, WidgetColors.Background)
            .cornerRadius(20.dp)
            .padding(6.dp),
    ) {
        if (devices.isEmpty()) {
            EmptyState(context.getString(R.string.widget_empty))
        } else {
            LazyVerticalGrid(gridCells = GridCells.Fixed(2), modifier = GlanceModifier.fillMaxSize()) {
                items(devices, itemId = { it.entityId.hashCode().toLong() }) { device ->
                    Box(modifier = GlanceModifier.padding(4.dp)) {
                        GridCard(device, backend)
                    }
                }
            }
        }
    }
}

@Composable
private fun GridCard(device: WidgetDevice, backend: Backend) {
    val context = LocalContext.current
    val active = device.isActive
    Column(
        modifier = GlanceModifier
            .fillMaxWidth()
            .shapeBackground(R.drawable.widget_shape_rounded, WidgetColors.Card)
            .cornerRadius(20.dp)
            .clickable(toggleAction(context, device, backend))
            .padding(12.dp),
    ) {
        Row(modifier = GlanceModifier.fillMaxWidth(), verticalAlignment = Alignment.Top) {
            DeviceBadge(device.icon, active, WidgetColors.OnAccent, 40.dp)
            Spacer(GlanceModifier.defaultWeight())
            Box(
                modifier = GlanceModifier
                    .size(28.dp)
                    .shapeBackground(R.drawable.widget_shape_circle, WidgetColors.Background)
                    .clickable(openDevice(context, device.entityId)),
                contentAlignment = Alignment.Center,
            ) {
                Image(
                    provider = ImageProvider(R.drawable.ic_widget_open),
                    contentDescription = context.getString(R.string.widget_open_device),
                    modifier = GlanceModifier.size(16.dp),
                    colorFilter = ColorFilter.tint(WidgetColors.SecondaryText),
                )
            }
        }
        Spacer(GlanceModifier.height(10.dp))
        Text(
            text = device.name,
            style = textStyle(WidgetColors.Text, 15.sp, FontWeight.Bold),
            maxLines = 1,
        )
        Text(
            text = stateLabel(context, device),
            style = textStyle(if (active) WidgetColors.OnAccent else WidgetColors.SecondaryText, 13.sp, FontWeight.Medium),
            maxLines = 1,
        )
    }
}
