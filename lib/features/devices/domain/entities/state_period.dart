/// A stretch of time an entity spent in one state.
class StatePeriod {
  final String state;
  final DateTime start;
  final DateTime end;

  const StatePeriod({
    required this.state,
    required this.start,
    required this.end,
  });

  Duration get duration => end.difference(start);
}
