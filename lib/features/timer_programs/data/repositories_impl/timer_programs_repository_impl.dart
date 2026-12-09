import 'package:flutter/foundation.dart';

import '../../../timers/domain/entities/timer_rule.dart';
import '../../../timers/domain/repositories/timers_repository.dart';
import '../../domain/entities/timer_program.dart';
import '../../domain/repositories/timer_programs_repository.dart';
import '../datasources/timer_programs_local_data_source.dart';

/// Programs on the phone; each entry runs as an ordinary timer of its
/// device (in the cloud, or the phone's alarms for an IR air conditioner).
class TimerProgramsRepositoryImpl implements TimerProgramsRepository {
  final TimerProgramsLocalDataSource local;
  final TimersRepository timers;

  TimerProgramsRepositoryImpl({required this.local, required this.timers});

  @override
  Future<List<TimerProgram>> getAll() async =>
      (await local.all())..sort((a, b) => a.name.compareTo(b.name));

  Future<void> _deleteTimers(List<String> ids) async {
    for (final id in ids) {
      try {
        await timers.deleteTimer(id);
      } catch (e) {
        debugPrint('TimerPrograms: delete timer $id: $e');
      }
    }
  }

  @override
  Future<TimerProgram> save(
    TimerProgram program, {
    Map<String, String> deviceNames = const {},
  }) async {
    // Timer ids must be known to the timers source before it deletes them.
    await timers.getTimers(null);
    await _deleteTimers(program.timerIds);
    final base = DateTime.now().microsecondsSinceEpoch;
    final ids = <String>[];
    for (final (i, e) in program.entries.indexed) {
      final rule = TimerRule(
        id: 'easyremote_timer_${(base + i).toRadixString(36)}',
        entityId: e.entityId,
        mode: TimerMode.window,
        start: e.start,
        end: e.end,
        weekdays: program.weekdays,
        enabled: program.enabled,
      );
      await timers.saveTimer(
        rule,
        deviceName:
            '${program.name} · ${deviceNames[e.entityId] ?? e.entityId}',
      );
      ids.add(rule.id);
    }
    final saved = program.copyWith(timerIds: ids);
    await local.put(saved);
    return saved;
  }

  @override
  Future<void> delete(TimerProgram program) async {
    await timers.getTimers(null);
    await _deleteTimers(program.timerIds);
    await local.remove(program.id);
  }

  @override
  Future<TimerProgram> setEnabled(TimerProgram program, bool enabled) async {
    await timers.getTimers(null);
    for (final id in program.timerIds) {
      await timers.setTimerEnabled(id, enabled);
    }
    final saved = program.copyWith(enabled: enabled);
    await local.put(saved);
    return saved;
  }
}
