package com.example.easy_remote

import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import com.example.easy_remote.alarms.IrAlarms
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "easy_remote/ir_alarms")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "sync" -> {
                        val json = call.argument<String>("alarms") ?: "[]"
                        Thread {
                            IrAlarms.sync(applicationContext, JSONArray(json))
                            runOnUiThread { result.success(null) }
                        }.start()
                    }
                    "canScheduleExact" -> result.success(IrAlarms.canScheduleExact(this))
                    "requestExact" -> {
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                            startActivity(
                                Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM)
                                    .setData(Uri.parse("package:$packageName")),
                            )
                        }
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
