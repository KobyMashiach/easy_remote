import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../../../../core/utils/clock_time.dart';
import '../../domain/entities/timer_program.dart';

/// Programs kept on the phone, as JSON.
abstract interface class TimerProgramsLocalDataSource {
  Future<List<TimerProgram>> all();
  Future<void> put(TimerProgram program);
  Future<void> remove(String id);
}

String encodeProgram(TimerProgram p) => jsonEncode({
  'id': p.id,
  'name': p.name,
  'weekdays': p.weekdays.toList(),
  'enabled': p.enabled,
  'timer_ids': p.timerIds,
  'entries': [
    for (final e in p.entries)
      {'entity_id': e.entityId, 'start': e.start.hhmm, 'end': e.end.hhmm},
  ],
});

TimerProgram? decodeProgram(String text) {
  try {
    final m = jsonDecode(text) as Map<String, dynamic>;
    return TimerProgram(
      id: m['id'] as String,
      name: m['name'] as String,
      weekdays: {for (final d in m['weekdays'] as List) (d as num).toInt()},
      enabled: m['enabled'] as bool? ?? true,
      timerIds: [for (final id in m['timer_ids'] as List? ?? const []) '$id'],
      entries: [
        for (final e in (m['entries'] as List).cast<Map<String, dynamic>>())
          ProgramEntry(
            entityId: e['entity_id'] as String,
            start: ClockTime.tryParse(e['start'] as String)!,
            end: ClockTime.tryParse(e['end'] as String)!,
          ),
      ],
    );
  } catch (_) {
    return null;
  }
}

class HiveTimerProgramsLocalDataSource implements TimerProgramsLocalDataSource {
  static const boxName = 'timerProgramsBox';

  Future<Box<String>> _box() async => Hive.isBoxOpen(boxName)
      ? Hive.box<String>(boxName)
      : Hive.openBox<String>(boxName);

  @override
  Future<List<TimerProgram>> all() async => [
    for (final text in (await _box()).values) ?decodeProgram(text),
  ];

  @override
  Future<void> put(TimerProgram program) async =>
      (await _box()).put(program.id, encodeProgram(program));

  @override
  Future<void> remove(String id) async => (await _box()).delete(id);
}

class MemoryTimerProgramsLocalDataSource
    implements TimerProgramsLocalDataSource {
  final map = <String, TimerProgram>{};

  @override
  Future<List<TimerProgram>> all() async => map.values.toList();

  @override
  Future<void> put(TimerProgram program) async => map[program.id] = program;

  @override
  Future<void> remove(String id) async => map.remove(id);
}
