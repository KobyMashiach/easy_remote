/// A wall-clock time of day, independent of Flutter's TimeOfDay so domain
/// code stays pure Dart.
class ClockTime implements Comparable<ClockTime> {
  final int hour;
  final int minute;
  final int second;

  const ClockTime(this.hour, this.minute, [this.second = 0]);

  factory ClockTime.fromDateTime(DateTime t) =>
      ClockTime(t.hour, t.minute, t.second);

  /// Parses `HH:MM` or `HH:MM:SS`.
  static ClockTime? tryParse(String? value) {
    final parts = value?.split(':');
    if (parts == null || parts.length < 2) return null;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    final s = parts.length > 2 ? int.tryParse(parts[2]) ?? 0 : 0;
    if (h == null || m == null) return null;
    return ClockTime(h, m, s);
  }

  int get secondsOfDay => hour * 3600 + minute * 60 + second;

  String get hhmmss => '${_two(hour)}:${_two(minute)}:${_two(second)}';

  String get hhmm => '${_two(hour)}:${_two(minute)}';

  static String _two(int v) => v.toString().padLeft(2, '0');

  ClockTime add(Duration d) {
    final total = (secondsOfDay + d.inSeconds) % 86400;
    return ClockTime(total ~/ 3600, total % 3600 ~/ 60, total % 60);
  }

  /// The next moment, at or after [from], that the clock shows this time.
  DateTime nextAfter(DateTime from) {
    var candidate = DateTime(
      from.year,
      from.month,
      from.day,
      hour,
      minute,
      second,
    );
    if (!candidate.isAfter(from)) {
      candidate = DateTime(
        from.year,
        from.month,
        from.day + 1,
        hour,
        minute,
        second,
      );
    }
    return candidate;
  }

  @override
  int compareTo(ClockTime other) => secondsOfDay.compareTo(other.secondsOfDay);

  @override
  bool operator ==(Object other) =>
      other is ClockTime && other.secondsOfDay == secondsOfDay;

  @override
  int get hashCode => secondsOfDay;

  @override
  String toString() => hhmmss;
}

String formatDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String formatCountdown(Duration d) {
  final total = d.isNegative ? 0 : d.inSeconds;
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(total ~/ 3600)}:${two(total % 3600 ~/ 60)}:${two(total % 60)}';
}
