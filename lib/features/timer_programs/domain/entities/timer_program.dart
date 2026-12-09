import '../../../../core/utils/clock_time.dart';

/// One device's on/off window inside a [TimerProgram].
class ProgramEntry {
  final String entityId;
  final ClockTime start;
  final ClockTime end;

  const ProgramEntry({
    required this.entityId,
    required this.start,
    required this.end,
  });
}

/// A named weekly schedule of several devices ("Shabbat": the living-room
/// AC 16:00–23:00 and the bedroom AC 21:00–07:00, Friday and Saturday),
/// switched on, off or edited as one. Each entry runs as a timer of its
/// device; [timerIds] are those timers.
class TimerProgram {
  final String id;
  final String name;
  final Set<int> weekdays;
  final List<ProgramEntry> entries;
  final bool enabled;
  final List<String> timerIds;

  const TimerProgram({
    required this.id,
    required this.name,
    required this.weekdays,
    required this.entries,
    this.enabled = true,
    this.timerIds = const [],
  });

  static String newId(DateTime now) =>
      'program_${now.microsecondsSinceEpoch.toRadixString(36)}';

  TimerProgram copyWith({
    String? name,
    Set<int>? weekdays,
    List<ProgramEntry>? entries,
    bool? enabled,
    List<String>? timerIds,
  }) => TimerProgram(
    id: id,
    name: name ?? this.name,
    weekdays: weekdays ?? this.weekdays,
    entries: entries ?? this.entries,
    enabled: enabled ?? this.enabled,
    timerIds: timerIds ?? this.timerIds,
  );
}
