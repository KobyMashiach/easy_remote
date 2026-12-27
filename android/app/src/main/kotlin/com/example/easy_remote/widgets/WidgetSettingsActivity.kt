package com.example.easy_remote.widgets

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Intent
import android.os.Bundle
import android.util.Log
import android.widget.Button
import android.widget.RadioGroup
import com.example.easy_remote.R
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.MainScope
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch

/**
 * The settings screen of one placed widget: the launcher opens it when the widget is added and
 * from the widget's long-press menu (Android 12+). It only chooses the widget's appearance.
 */
class WidgetSettingsActivity : Activity() {
    private val scope = MainScope()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Leaving without saving must not add a half-configured widget.
        setResult(RESULT_CANCELED)

        val appWidgetId = intent?.getIntExtra(
            AppWidgetManager.EXTRA_APPWIDGET_ID,
            AppWidgetManager.INVALID_APPWIDGET_ID,
        ) ?: AppWidgetManager.INVALID_APPWIDGET_ID
        if (appWidgetId == AppWidgetManager.INVALID_APPWIDGET_ID) {
            finish()
            return
        }

        setContentView(R.layout.widget_settings)
        val group = findViewById<RadioGroup>(R.id.widget_theme_group)
        group.check(buttonOf(WidgetStore.theme(WidgetStore.prefs(this), appWidgetId)))

        findViewById<Button>(R.id.widget_settings_save).setOnClickListener { button ->
            button.isEnabled = false
            WidgetStore.setTheme(this, appWidgetId, themeOf(group.checkedRadioButtonId))
            scope.launch {
                try {
                    DeviceController.refreshAll(applicationContext)
                } catch (e: CancellationException) {
                    throw e
                } catch (e: Exception) {
                    Log.w(TAG, "Widget refresh after settings failed", e)
                }
                setResult(RESULT_OK, Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, appWidgetId))
                finish()
            }
        }
    }

    override fun onDestroy() {
        scope.cancel()
        super.onDestroy()
    }

    private fun buttonOf(theme: WidgetTheme) = when (theme) {
        WidgetTheme.LIGHT -> R.id.widget_theme_light
        WidgetTheme.DARK -> R.id.widget_theme_dark
        WidgetTheme.SYSTEM -> R.id.widget_theme_system
    }

    private fun themeOf(buttonId: Int) = when (buttonId) {
        R.id.widget_theme_dark -> WidgetTheme.DARK
        R.id.widget_theme_system -> WidgetTheme.SYSTEM
        else -> WidgetTheme.LIGHT
    }

    private companion object {
        const val TAG = "WidgetSettings"
    }
}
