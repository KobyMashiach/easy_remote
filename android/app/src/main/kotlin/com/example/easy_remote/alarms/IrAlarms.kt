package com.example.easy_remote.alarms

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import android.util.Log
import com.example.easy_remote.MainActivity
import com.example.easy_remote.widgets.TuyaClient
import com.example.easy_remote.widgets.WidgetStore
import org.json.JSONArray
import org.json.JSONObject

private const val TAG = "EasyRemoteIrAlarms"
private const val WEEK_MS = 7L * 24 * 60 * 60 * 1000

/**
 * Timers for air conditioners learned on a Smart Life IR hub. Tuya's cloud
 * rules can't press their keys, so the phone does: each on/off moment is a
 * system alarm that sends the IR command through Tuya's cloud, with the app
 * closed too and again after a reboot.
 *
 * An alarm, as the app sends it: `key`, `at` (epoch ms), `hub`, `remote`,
 * `power` (1 on, 0 off), `mode`, `temp`, `wind`, and `weekly` (fire again
 * seven days later).
 */
object IrAlarms {
    private const val PREFS = "er_ir_alarms"
    private const val KEY = "alarms"
    const val ACTION_FIRE = "com.example.easy_remote.IR_ALARM"

    fun canScheduleExact(context: Context): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
            manager(context).canScheduleExactAlarms()

    /** Replaces every alarm with [alarms]. */
    fun sync(context: Context, alarms: JSONArray) {
        load(context).forEach { cancel(context, it) }
        val list = (0 until alarms.length()).mapNotNull { alarms.optJSONObject(it) }
        save(context, list)
        list.forEach { schedule(context, it) }
    }

    /** After a reboot or an update: the system dropped every alarm. */
    fun rescheduleAll(context: Context) {
        val now = System.currentTimeMillis()
        val list = load(context).mapNotNull { a ->
            var at = a.optLong("at")
            if (at > now) return@mapNotNull a
            if (!a.optBoolean("weekly")) return@mapNotNull null
            while (at <= now) at += WEEK_MS
            a.put("at", at)
        }
        save(context, list)
        list.forEach { schedule(context, it) }
    }

    fun fire(context: Context, key: String) {
        val list = load(context).toMutableList()
        val alarm = list.firstOrNull { it.optString("key") == key } ?: return
        try {
            val client = TuyaClient.from(WidgetStore.prefs(context))
                ?: throw IllegalStateException("not connected to Smart Life")
            val hub = alarm.getString("hub")
            val remote = alarm.getString("remote")
            if (alarm.optInt("power") == 1) {
                client.sendIrState(
                    hub, remote, 1,
                    alarm.optInt("mode"), alarm.optInt("temp", 24), alarm.optInt("wind"),
                )
            } else {
                client.sendIrPower(hub, remote, false)
            }
        } catch (e: Exception) {
            Log.w(TAG, "IR alarm $key failed", e)
        }
        list.remove(alarm)
        if (alarm.optBoolean("weekly")) {
            val next = JSONObject(alarm.toString()).put("at", alarm.optLong("at") + WEEK_MS)
            list.add(next)
            schedule(context, next)
        }
        save(context, list)
    }

    private fun schedule(context: Context, alarm: JSONObject) {
        val at = alarm.optLong("at")
        if (at <= System.currentTimeMillis()) return
        val pending = pendingIntent(context, alarm.optString("key"))
        val manager = manager(context)
        if (canScheduleExact(context)) {
            // An alarm clock: on time, and the phone leaves Doze for it, so
            // the network is there to reach Tuya.
            val show = PendingIntent.getActivity(
                context, 0, Intent(context, MainActivity::class.java),
                PendingIntent.FLAG_IMMUTABLE,
            )
            manager.setAlarmClock(AlarmManager.AlarmClockInfo(at, show), pending)
        } else {
            manager.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pending)
        }
    }

    private fun cancel(context: Context, alarm: JSONObject) {
        manager(context).cancel(pendingIntent(context, alarm.optString("key")))
    }

    private fun pendingIntent(context: Context, key: String): PendingIntent {
        val intent = Intent(context, IrAlarmReceiver::class.java)
            .setAction(ACTION_FIRE)
            .putExtra("key", key)
        return PendingIntent.getBroadcast(
            context, key.hashCode(), intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    private fun manager(context: Context) =
        context.getSystemService(Context.ALARM_SERVICE) as AlarmManager

    private fun load(context: Context): List<JSONObject> {
        val text = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString(KEY, null)
            ?: return emptyList()
        return try {
            val array = JSONArray(text)
            (0 until array.length()).mapNotNull { array.optJSONObject(it) }
        } catch (_: Exception) {
            emptyList()
        }
    }

    private fun save(context: Context, list: List<JSONObject>) {
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
            .putString(KEY, JSONArray(list).toString())
            .apply()
    }
}

class IrAlarmReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val pending = goAsync()
        Thread {
            try {
                when (intent.action) {
                    IrAlarms.ACTION_FIRE -> IrAlarms.fire(context, intent.getStringExtra("key") ?: "")
                    else -> IrAlarms.rescheduleAll(context)
                }
            } finally {
                pending.finish()
            }
        }.start()
    }
}
