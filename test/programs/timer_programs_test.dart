import 'package:easy_remote/core/utils/clock_time.dart';
import 'package:easy_remote/features/timer_programs/data/datasources/timer_programs_local_data_source.dart';
import 'package:easy_remote/features/timer_programs/data/repositories_impl/timer_programs_repository_impl.dart';
import 'package:easy_remote/features/timer_programs/domain/entities/timer_program.dart';
import 'package:easy_remote/features/timers/domain/entities/timer_rule.dart';
import 'package:easy_remote/features/timers/domain/repositories/timers_repository.dart';
import 'package:flutter_test/flutter_test.dart';

class _Timers implements TimersRepository {
  final rules = <String, TimerRule>{};
  final names = <String, String?>{};

  @override
  Future<void> deleteTimer(String id) async => rules.remove(id);

  @override
  Future<List<TimerRule>> getTimers(String? entityId) async => rules.values.toList();

  @override
  Future<void> saveTimer(TimerRule rule, {String? deviceName}) async {
    rules[rule.id] = rule;
    names[rule.id] = deviceName;
  }

  @override
  Future<void> setTimerEnabled(String id, bool enabled) async =>
      rules[id] = rules[id]!.copyWith(enabled: enabled);
}

void main() {
  late _Timers timers;
  late TimerProgramsRepositoryImpl repo;
  const shabbat = TimerProgram(
    id: 'program_1',
    name: 'שבת',
    weekdays: {5, 6},
    entries: [
      ProgramEntry(entityId: 'climate.salon', start: ClockTime(16, 0), end: ClockTime(23, 0)),
      ProgramEntry(entityId: 'climate.room', start: ClockTime(21, 0), end: ClockTime(7, 0)),
    ],
  );

  setUp(() {
    timers = _Timers();
    repo = TimerProgramsRepositoryImpl(local: MemoryTimerProgramsLocalDataSource(), timers: timers);
  });

  test('each device of the program becomes a weekly on/off timer', () async {
    final saved = await repo.save(shabbat, deviceNames: {'climate.salon': 'מזגן סלון'});
    expect(saved.timerIds, hasLength(2));
    final rules = timers.rules.values.toList();
    expect(rules.every((r) => r.mode == TimerMode.window && r.weekdays.length == 2), isTrue);
    expect(rules.firstWhere((r) => r.entityId == 'climate.room').crossesMidnight, isTrue);
    expect(timers.names.values, contains('שבת · מזגן סלון'));
  });

  test('editing replaces the timers; switching off turns them all off; delete removes them', () async {
    var saved = await repo.save(shabbat);
    saved = await repo.save(saved.copyWith(entries: [shabbat.entries.first]));
    expect(timers.rules, hasLength(1));
    saved = await repo.setEnabled(saved, false);
    expect(timers.rules.values.single.enabled, isFalse);
    expect((await repo.getAll()).single.enabled, isFalse);
    await repo.delete(saved);
    expect(timers.rules, isEmpty);
    expect(await repo.getAll(), isEmpty);
  });

  test('a stored program reads back the same', () {
    final back = decodeProgram(encodeProgram(shabbat))!;
    expect(back.name, 'שבת');
    expect(back.weekdays, {5, 6});
    expect(back.entries.last.end, const ClockTime(7, 0));
  });
}
