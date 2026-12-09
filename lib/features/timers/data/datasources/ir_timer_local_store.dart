import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../../../../core/utils/clock_time.dart';
import '../../domain/entities/timer_rule.dart';

/// Timers of IR air conditioners, kept on the phone: Tuya's cloud can't
/// run them, the phone's alarms do.
abstract interface class IrTimerStore {
  Future<List<TimerRule>> all();
  Future<void> put(TimerRule rule);
  Future<void> remove(String id);
}

String encodeTimerRule(TimerRule r) => jsonEncode({
  'id': r.id,
  'entity_id': r.entityId,
  'mode': r.mode.name,
  'start': r.start?.hhmmss,
  'end': r.end?.hhmmss,
  'weekdays': r.weekdays.toList(),
  'once': r.onceDate?.toIso8601String(),
  'enabled': r.enabled,
});

TimerRule? decodeTimerRule(String text) {
  try {
    final m = jsonDecode(text) as Map<String, dynamic>;
    return TimerRule(
      id: m['id'] as String,
      entityId: m['entity_id'] as String,
      mode: TimerMode.values.byName(m['mode'] as String),
      start: ClockTime.tryParse(m['start'] as String?),
      end: ClockTime.tryParse(m['end'] as String?),
      weekdays: {for (final d in m['weekdays'] as List) (d as num).toInt()},
      onceDate: m['once'] == null ? null : DateTime.parse(m['once'] as String),
      enabled: m['enabled'] as bool? ?? true,
    );
  } catch (_) {
    return null;
  }
}

class HiveIrTimerStore implements IrTimerStore {
  static const boxName = 'irTimersBox';

  Future<Box<String>> _box() async => Hive.isBoxOpen(boxName)
      ? Hive.box<String>(boxName)
      : Hive.openBox<String>(boxName);

  @override
  Future<List<TimerRule>> all() async => [
    for (final text in (await _box()).values) ?decodeTimerRule(text),
  ];

  @override
  Future<void> put(TimerRule rule) async =>
      (await _box()).put(rule.id, encodeTimerRule(rule));

  @override
  Future<void> remove(String id) async => (await _box()).delete(id);
}

class MemoryIrTimerStore implements IrTimerStore {
  final map = <String, TimerRule>{};

  @override
  Future<List<TimerRule>> all() async => map.values.toList();

  @override
  Future<void> put(TimerRule rule) async => map[rule.id] = rule;

  @override
  Future<void> remove(String id) async => map.remove(id);
}

/// The alarm moments of [rule] from [now]: a one-time rule's once, a
/// recurring rule's next one on each of its weekdays (each then repeats
/// weekly on its own).
List<({DateTime at, bool on, bool weekly})> timerMoments(
  TimerRule rule,
  DateTime now,
) {
  final out = <({DateTime at, bool on, bool weekly})>[];
  DateTime at(DateTime day, ClockTime t) =>
      DateTime(day.year, day.month, day.day, t.hour, t.minute);
  if (!rule.isRecurring) {
    if (rule.hasOn && rule.start != null && rule.onceDate != null) {
      out.add((at: at(rule.onceDate!, rule.start!), on: true, weekly: false));
    }
    if (rule.hasOff && rule.end != null && rule.onceOffDate != null) {
      out.add((at: at(rule.onceOffDate!, rule.end!), on: false, weekly: false));
    }
    return [
      for (final m in out)
        if (m.at.isAfter(now)) m,
    ];
  }
  final today = DateTime(now.year, now.month, now.day);
  for (var d = -1; d < 7; d++) {
    final day = DateTime(today.year, today.month, today.day + d);
    if (!rule.weekdays.contains(day.weekday)) continue;
    if (rule.hasOn && rule.start != null) {
      out.add((at: at(day, rule.start!), on: true, weekly: true));
    }
    if (rule.hasOff && rule.end != null) {
      final offDay = rule.crossesMidnight
          ? DateTime(day.year, day.month, day.day + 1)
          : day;
      out.add((at: at(offDay, rule.end!), on: false, weekly: true));
    }
  }
  // A moment already past this week rings next week.
  return [
        for (final m in out)
          m.at.isAfter(now)
              ? m
              : (at: m.at.add(const Duration(days: 7)), on: m.on, weekly: true),
      ]
      .where((m) => m.at.isAfter(now))
      .fold<Map<String, ({DateTime at, bool on, bool weekly})>>({}, (map, m) {
        map['${m.on}${m.at.millisecondsSinceEpoch}'] = m;
        return map;
      })
      .values
      .toList();
}
