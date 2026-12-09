import 'package:easy_remote/core/utils/clock_time.dart';
import 'package:easy_remote/features/timers/data/datasources/ir_timer_local_store.dart';
import 'package:easy_remote/features/timers/domain/entities/timer_rule.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 8, 22, 0); // a Tuesday

  test('a one-time window rings on, then off', () {
    final m = timerMoments(
      TimerRule(
        id: 't',
        entityId: 'climate.x',
        mode: TimerMode.window,
        start: const ClockTime(23, 0),
        end: const ClockTime(6, 30),
        onceDate: DateTime(2026, 12, 8),
      ),
      now,
    );
    expect(m.map((e) => (e.at, e.on, e.weekly)), [
      (DateTime(2026, 12, 8, 23), true, false),
      (DateTime(2026, 12, 9, 6, 30), false, false),
    ]);
  });

  test('a weekly rule rings once on each of its days, past ones next week', () {
    final m = timerMoments(
      const TimerRule(
        id: 't',
        entityId: 'climate.x',
        mode: TimerMode.turnOnAt,
        start: ClockTime(7, 0),
        weekdays: {2, 4}, // Tuesday, Thursday
      ),
      now,
    );
    final times = m.map((e) => e.at).toList()..sort();
    expect(times, [DateTime(2026, 12, 10, 7), DateTime(2026, 12, 15, 7)]);
    expect(m.every((e) => e.on && e.weekly), isTrue);
  });

  test('a stored rule reads back the same', () {
    const rule = TimerRule(
      id: 'easyremote_timer_x',
      entityId: 'climate.tuya_ac',
      mode: TimerMode.window,
      start: ClockTime(7, 0),
      end: ClockTime(8, 0),
      weekdays: {1, 5},
      enabled: false,
    );
    final back = decodeTimerRule(encodeTimerRule(rule))!;
    expect(back.id, rule.id);
    expect(back.mode, TimerMode.window);
    expect(back.start, const ClockTime(7, 0));
    expect(back.weekdays, {1, 5});
    expect(back.enabled, isFalse);
  });
}
