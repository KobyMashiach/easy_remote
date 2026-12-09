import 'package:easy_remote/core/utils/clock_time.dart';
import 'package:easy_remote/features/timers/data/datasources/timer_automation_codec.dart';
import 'package:easy_remote/features/timers/domain/entities/timer_rule.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime(2026, 12, 8, 22, 0);

  test('recurring window crossing midnight shifts the off days', () {
    const rule = TimerRule(
      id: 'easyremote_timer_a',
      entityId: 'switch.boiler',
      mode: TimerMode.window,
      start: ClockTime(23, 0),
      end: ClockTime(1, 0),
      weekdays: {7, 4}, // Sunday, Thursday
    );
    final config = TimerAutomationCodec.encode(rule);
    final choose = (config['actions'] as List).single['choose'] as List;
    final onDays = (choose[0]['conditions'] as List)[1]['weekday'];
    final offDays = (choose[1]['conditions'] as List)[1]['weekday'];
    expect(onDays, ['sun', 'thu']);
    expect(offDays, ['mon', 'fri']);
    expect((config['triggers'] as List).map((t) => t['at']), ['23:00:00', '01:00:00']);
  });

  test('one-time turn-on anchors to the next occurrence', () {
    final rule = TimerRule.once(
      id: 'x',
      entityId: 'light.hall',
      mode: TimerMode.turnOnAt,
      start: const ClockTime(7, 0),
      now: now,
    );
    expect(rule.onceDate, DateTime(2026, 12, 9));
    expect(rule.isExpired(now), isFalse);
    expect(rule.isExpired(DateTime(2026, 12, 9, 7, 1)), isTrue);
  });

  test('countdown becomes a one-time turn-off', () {
    final rule = TimerRule.countdown(
      id: 'x',
      entityId: 'switch.boiler',
      duration: const Duration(minutes: 90),
      now: now,
    );
    expect(rule.mode, TimerMode.turnOffAt);
    expect(rule.end, const ClockTime(23, 30));
    final config = TimerAutomationCodec.encode(rule);
    final cond = ((config['actions'] as List).single['choose'] as List)
        .single['conditions'][1];
    expect(cond['value_template'], contains("'2026-12-08'"));
  });

  test('round-trips through the automation payload', () {
    const rule = TimerRule(
      id: 'easyremote_timer_b',
      entityId: 'climate.ac',
      mode: TimerMode.turnOnAt,
      start: ClockTime(6, 45),
      weekdays: {1, 2, 3},
    );
    final decoded = TimerAutomationCodec.decode(TimerAutomationCodec.encode(rule))!;
    expect(decoded.id, rule.id);
    expect(decoded.mode, rule.mode);
    expect(decoded.start, rule.start);
    expect(decoded.weekdays, rule.weekdays);
  });
}
