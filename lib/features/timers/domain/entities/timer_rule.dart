import '../../../../core/utils/clock_time.dart';

enum TimerMode { turnOnAt, turnOffAt, window }

/// One server-side timer on one device.
///
/// - [TimerMode.turnOnAt]: turn on at [start].
/// - [TimerMode.turnOffAt]: turn off at [end] (a countdown is stored as a
///   one-time rule whose [end] is the moment the countdown runs out).
/// - [TimerMode.window]: turn on at [start] and off at [end]; an [end]
///   earlier than [start] means the window crosses midnight.
///
/// Empty [weekdays] (1 = Monday … 7 = Sunday) means the rule runs once, on
/// [onceDate] — the date its first trigger fires.
class TimerRule {
  final String id;
  final String entityId;
  final TimerMode mode;
  final ClockTime? start;
  final ClockTime? end;
  final Set<int> weekdays;
  final DateTime? onceDate;
  final bool enabled;

  const TimerRule({
    required this.id,
    required this.entityId,
    required this.mode,
    this.start,
    this.end,
    this.weekdays = const {},
    this.onceDate,
    this.enabled = true,
  });

  static String newId(DateTime now) =>
      'easyremote_timer_${now.microsecondsSinceEpoch.toRadixString(36)}';

  bool get isRecurring => weekdays.isNotEmpty;

  bool get crossesMidnight =>
      mode == TimerMode.window &&
      start != null &&
      end != null &&
      end!.compareTo(start!) <= 0;

  bool get hasOn => mode != TimerMode.turnOffAt;
  bool get hasOff => mode != TimerMode.turnOnAt;

  /// The date the off trigger fires for a one-time rule.
  DateTime? get onceOffDate {
    final date = onceDate;
    if (date == null) return null;
    return crossesMidnight
        ? DateTime(date.year, date.month, date.day + 1)
        : date;
  }

  /// When a one-time rule has finished firing for good; null if recurring.
  DateTime? get expiresAt {
    if (isRecurring) return null;
    final last = hasOff ? end : start;
    final date = hasOff ? onceOffDate : onceDate;
    if (last == null || date == null) return null;
    return DateTime(
      date.year,
      date.month,
      date.day,
      last.hour,
      last.minute,
      last.second,
    );
  }

  bool isExpired(DateTime now) => expiresAt?.isBefore(now) ?? false;

  TimerRule copyWith({bool? enabled}) => TimerRule(
    id: id,
    entityId: entityId,
    mode: mode,
    start: start,
    end: end,
    weekdays: weekdays,
    onceDate: onceDate,
    enabled: enabled ?? this.enabled,
  );

  /// A one-time rule anchored to the next time [start] (or [end] for
  /// turn-off rules) comes round after [now].
  factory TimerRule.once({
    required String id,
    required String entityId,
    required TimerMode mode,
    ClockTime? start,
    ClockTime? end,
    required DateTime now,
  }) {
    final anchor = mode == TimerMode.turnOffAt ? end! : start!;
    final next = anchor.nextAfter(now);
    return TimerRule(
      id: id,
      entityId: entityId,
      mode: mode,
      start: start,
      end: end,
      onceDate: DateTime(next.year, next.month, next.day),
    );
  }

  /// "Turn off in [duration]": a one-time turn-off rule at now + duration.
  factory TimerRule.countdown({
    required String id,
    required String entityId,
    required Duration duration,
    required DateTime now,
  }) {
    final at = now.add(duration);
    return TimerRule(
      id: id,
      entityId: entityId,
      mode: TimerMode.turnOffAt,
      end: ClockTime.fromDateTime(at),
      onceDate: DateTime(at.year, at.month, at.day),
    );
  }
}
