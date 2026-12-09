import 'package:flutter/foundation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/tuya/ir_alarm_scheduler.dart';

import '../../../../core/tuya/tuya_home.dart';
import '../../../../core/utils/local_time_zone.dart';
import '../../../devices/data/datasources/tuya_devices_remote_data_source.dart';
import '../../../devices/data/tuya/tuya_entity_mapper.dart';
import '../../../devices/data/tuya/tuya_rule_codec.dart';
import '../../domain/entities/timer_rule.dart';
import 'ir_timer_local_store.dart';
import 'timers_remote_data_source.dart';

/// Timers as Tuya automations with a timer condition, run by Tuya's cloud
/// with the phone off too. An on/off window is two automations.
///
/// IR air conditioners are the exception: Tuya refuses rules that press an
/// IR remote's keys, so their timers are kept on the phone and run by the
/// phone's alarms ([IrAlarmScheduler], Android only).
class TuyaTimersRemoteDataSource implements TimersRemoteDataSource {
  final TuyaHome home;
  final TuyaDevicesRemoteDataSource devices;
  final Future<String> Function() timeZone;
  final IrTimerStore irStore;
  final IrAlarmScheduler alarms;

  TuyaTimersRemoteDataSource({
    required this.home,
    required this.devices,
    Future<String> Function()? timeZone,
    IrTimerStore? irStore,
    IrAlarmScheduler? alarms,
  }) : timeZone = timeZone ?? localTimeZone,
       irStore = irStore ?? MemoryIrTimerStore(),
       alarms = alarms ?? IrAlarmScheduler();

  final Set<String> _irIds = {};

  bool _isIr(String entityId) =>
      devices.byEntity(entityId)?.binding.kind == TuyaKind.irAc;

  /// The phone's IR timers, without the finished ones, alarms re-armed.
  Future<List<TimerRule>> _irTimers() async {
    final now = DateTime.now();
    final kept = <TimerRule>[];
    for (final r in await irStore.all()) {
      if (r.isExpired(now)) {
        await irStore.remove(r.id);
      } else {
        kept.add(r);
      }
    }
    _irIds
      ..clear()
      ..addAll(kept.map((r) => r.id));
    await _syncAlarms(kept);
    return kept;
  }

  Future<void> _syncAlarms([List<TimerRule>? rules]) async {
    final now = DateTime.now();
    final list = <IrAlarm>[];
    for (final r in rules ?? await irStore.all()) {
      if (!r.enabled) continue;
      final m = devices.byEntity(r.entityId);
      if (m == null) continue;
      final state = TuyaEntityMapper.irStateOf(m.entity);
      for (final moment in timerMoments(r, now)) {
        list.add((
          key:
              '${r.id}:${moment.on ? 'on' : 'off'}:${moment.at.millisecondsSinceEpoch}',
          at: moment.at,
          hubId: '${m.entity.attributes['tuya_ir_hub_id'] ?? ''}',
          remoteId: m.binding.deviceId,
          on: moment.on,
          mode: state['mode'] ?? 0,
          temp: state['temp'] ?? 24,
          wind: state['wind'] ?? 0,
          weekly: moment.weekly,
        ));
      }
    }
    try {
      await alarms.sync(list);
    } catch (e) {
      debugPrint('Tuya timers: IR alarms: $e');
    }
  }

  final Map<String, List<String>> _ruleIds = {};

  Future<TuyaRuleCodec> _codec() async {
    await devices.ensureMapped();
    return TuyaRuleCodec(devices, await timeZone());
  }

  @override
  Future<List<TimerRule>> getAll() async {
    final codec = await _codec();
    final ir = await _irTimers();
    final decoded = codec.decodeTimers(await home.listRules());
    final now = DateTime.now();
    final rules = <TimerRule>[];
    _ruleIds.clear();
    for (final t in decoded) {
      if (t.rule.isExpired(now)) {
        try {
          await home.deleteRules(t.ruleIds);
        } catch (e) {
          debugPrint('Tuya timers: cleanup of ${t.rule.id} failed: $e');
        }
        continue;
      }
      _ruleIds[t.rule.id] = t.ruleIds;
      rules.add(t.rule);
    }
    return [...rules, ...ir];
  }

  @override
  Future<void> save(TimerRule rule, {String? deviceName}) async {
    final codec = await _codec();
    if (_isIr(rule.entityId)) {
      if (!alarms.isSupported) {
        throw const AppException(
          AppErrorType.notSupported,
          message: 'ir-timer',
        );
      }
      await irStore.put(rule);
      _irIds.add(rule.id);
      await _syncAlarms();
      if (!await alarms.canScheduleExact()) await alarms.requestExact();
      return;
    }
    final name =
        deviceName ??
        devices.byEntity(rule.entityId)?.entity.friendlyName ??
        rule.entityId;
    final built = codec.timerRules(rule, deviceName: name);
    // Replace: the old rules of this timer go, the new ones are made.
    final old = _ruleIds[rule.id] ?? const [];
    final created = <String>[];
    for (final r in built) {
      created.add(await home.createRule(r));
    }
    if (old.isNotEmpty) await home.deleteRules(old);
    _ruleIds[rule.id] = created;
    if (!rule.enabled) await home.setRulesEnabled(created, false);
  }

  @override
  Future<void> delete(String id) async {
    if (_irIds.remove(id)) {
      await irStore.remove(id);
      await _syncAlarms();
      return;
    }
    await home.deleteRules(_ruleIds.remove(id) ?? const []);
  }

  @override
  Future<void> setEnabled(String id, bool enabled) async {
    if (_irIds.contains(id)) {
      final rule = (await irStore.all()).where((r) => r.id == id).firstOrNull;
      if (rule != null) await irStore.put(rule.copyWith(enabled: enabled));
      await _syncAlarms();
      return;
    }
    await home.setRulesEnabled(_ruleIds[id] ?? const [], enabled);
  }
}
