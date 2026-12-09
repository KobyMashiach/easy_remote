/// HA's weekday keys, indexed 1 = Monday … 7 = Sunday (DateTime.weekday).
const haWeekdays = {
  1: 'mon',
  2: 'tue',
  3: 'wed',
  4: 'thu',
  5: 'fri',
  6: 'sat',
  7: 'sun',
};

/// Display order for an Israeli week: Sunday first.
const weekdayDisplayOrder = [7, 1, 2, 3, 4, 5, 6];

List<String> haWeekdayKeys(Iterable<int> days) => [
  for (final d in weekdayDisplayOrder)
    if (days.contains(d)) haWeekdays[d]!,
];

Set<int> weekdaysFromKeys(Iterable<Object?> keys) => {
  for (final entry in haWeekdays.entries)
    if (keys.contains(entry.value)) entry.key,
};
