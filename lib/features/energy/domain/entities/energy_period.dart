/// How long a stretch of usage the screen shows.
enum EnergyPeriodKind { day, week, month, year }

/// The size of one bar in a period's chart.
enum EnergyResolution { hour, day, month }

/// One day, week (Sunday to Saturday), month or year, in local time.
class EnergyPeriod {
  final EnergyPeriodKind kind;
  final DateTime start;

  const EnergyPeriod._(this.kind, this.start);

  factory EnergyPeriod.containing(EnergyPeriodKind kind, DateTime at) {
    final start = switch (kind) {
      EnergyPeriodKind.day => DateTime(at.year, at.month, at.day),
      // DateTime.weekday: Monday 1 … Sunday 7.
      EnergyPeriodKind.week => DateTime(
        at.year,
        at.month,
        at.day - at.weekday % 7,
      ),
      EnergyPeriodKind.month => DateTime(at.year, at.month),
      EnergyPeriodKind.year => DateTime(at.year),
    };
    return EnergyPeriod._(kind, start);
  }

  /// Calendar arithmetic, never Duration, so DST never shifts midnight.
  DateTime _shift(int n) => switch (kind) {
    EnergyPeriodKind.day => DateTime(start.year, start.month, start.day + n),
    EnergyPeriodKind.week => DateTime(
      start.year,
      start.month,
      start.day + 7 * n,
    ),
    EnergyPeriodKind.month => DateTime(start.year, start.month + n),
    EnergyPeriodKind.year => DateTime(start.year + n),
  };

  /// Exclusive.
  DateTime get end => _shift(1);

  EnergyPeriod get previous => EnergyPeriod._(kind, _shift(-1));
  EnergyPeriod get next => EnergyPeriod._(kind, _shift(1));

  bool isCurrent(DateTime now) => !now.isBefore(start) && now.isBefore(end);

  EnergyResolution get resolution => switch (kind) {
    EnergyPeriodKind.day => EnergyResolution.hour,
    EnergyPeriodKind.week || EnergyPeriodKind.month => EnergyResolution.day,
    EnergyPeriodKind.year => EnergyResolution.month,
  };

  List<DateTime> get bucketStarts {
    final out = <DateTime>[];
    for (var i = 0; ; i++) {
      final b = switch (resolution) {
        EnergyResolution.hour => DateTime(
          start.year,
          start.month,
          start.day,
          i,
        ),
        EnergyResolution.day => DateTime(
          start.year,
          start.month,
          start.day + i,
        ),
        EnergyResolution.month => DateTime(start.year, start.month + i),
      };
      if (!b.isBefore(end)) return out;
      out.add(b);
    }
  }

  /// Which bucket [at] falls in, or null when outside the period.
  int? bucketIndexOf(DateTime at) {
    if (at.isBefore(start) || !at.isBefore(end)) return null;
    final starts = bucketStarts;
    for (var i = starts.length - 1; i >= 0; i--) {
      if (!at.isBefore(starts[i])) return i;
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is EnergyPeriod && other.kind == kind && other.start == start;

  @override
  int get hashCode => Object.hash(kind, start);
}
