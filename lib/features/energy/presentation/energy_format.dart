import '../../../core/utils/i18n/strings.g.dart';
import '../domain/entities/energy_period.dart';

/// "10", "1.25", "0.08": at most two decimals, no trailing zeros.
String formatKwh(double kwh) {
  final fixed = kwh.toStringAsFixed(2);
  return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
}

String formatShekels(double shekels) => '₪${shekels.toStringAsFixed(2)}';

/// "9.12.2026", "6.12 – 12.12.2026", "דצמבר 2026", "2026".
String periodLabel(EnergyPeriod p) {
  final s = p.start;
  switch (p.kind) {
    case EnergyPeriodKind.day:
      return '${s.day}.${s.month}.${s.year}';
    case EnergyPeriodKind.week:
      final last = DateTime(s.year, s.month, s.day + 6);
      return '${s.day}.${s.month} – ${last.day}.${last.month}.${last.year}';
    case EnergyPeriodKind.month:
      return '${t.energy.months[s.month - 1]} ${s.year}';
    case EnergyPeriodKind.year:
      return '${s.year}';
  }
}

String periodKindLabel(EnergyPeriodKind kind) => switch (kind) {
  EnergyPeriodKind.day => t.energy.periods.day,
  EnergyPeriodKind.week => t.energy.periods.week,
  EnergyPeriodKind.month => t.energy.periods.month,
  EnergyPeriodKind.year => t.energy.periods.year,
};
