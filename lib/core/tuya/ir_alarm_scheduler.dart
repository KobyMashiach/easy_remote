import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// One moment an IR air conditioner is switched by the phone.
typedef IrAlarm = ({
  String key,
  DateTime at,
  String hubId,
  String remoteId,
  bool on,
  int mode,
  int temp,
  int wind,
  bool weekly,
});

/// The phone's own alarms for IR air conditioners (Android): Tuya's cloud
/// rules can't press an IR remote's keys, so the system alarm does it,
/// through Tuya's cloud, with the app closed and after a reboot too.
class IrAlarmScheduler {
  static const _channel = MethodChannel('easy_remote/ir_alarms');

  bool get isSupported => !kIsWeb && Platform.isAndroid;

  /// Replaces every alarm with [alarms].
  Future<void> sync(List<IrAlarm> alarms) async {
    if (!isSupported) return;
    final json = jsonEncode([
      for (final a in alarms)
        {
          'key': a.key,
          'at': a.at.millisecondsSinceEpoch,
          'hub': a.hubId,
          'remote': a.remoteId,
          'power': a.on ? 1 : 0,
          'mode': a.mode,
          'temp': a.temp,
          'wind': a.wind,
          'weekly': a.weekly,
        },
    ]);
    await _channel.invokeMethod<void>('sync', {'alarms': json});
  }

  /// Whether alarms ring on the minute (Android 12+ asks the user).
  Future<bool> canScheduleExact() async {
    if (!isSupported) return false;
    return await _channel.invokeMethod<bool>('canScheduleExact') ?? true;
  }

  /// Opens the system page that allows exact alarms.
  Future<void> requestExact() async {
    if (isSupported) await _channel.invokeMethod<void>('requestExact');
  }
}
