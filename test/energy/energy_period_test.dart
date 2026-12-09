import 'package:easy_remote/features/energy/domain/entities/energy_period.dart';
import 'package:easy_remote/features/energy/domain/entities/usage.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EnergyPeriod', () {
    test('week starts on Sunday', () {
      final p = EnergyPeriod.containing(
        EnergyPeriodKind.week,
        DateTime(2026, 12, 9, 15),
      );
      expect(p.start, DateTime(2026, 12, 6));
      expect(p.end, DateTime(2026, 12, 13));
      expect(p.bucketStarts.length, 7);
      expect(p.resolution, EnergyResolution.day);
    });

    test('a Sunday is the first day of its own week', () {
      final p = EnergyPeriod.containing(
        EnergyPeriodKind.week,
        DateTime(2026, 12, 6),
      );
      expect(p.start, DateTime(2026, 12, 6));
    });

    test('month buckets follow the month length', () {
      expect(
        EnergyPeriod.containing(EnergyPeriodKind.month, DateTime(2026, 2, 15))
            .bucketStarts
            .length,
        28,
      );
      expect(
        EnergyPeriod.containing(EnergyPeriodKind.month, DateTime(2026, 12, 1))
            .bucketStarts
            .length,
        31,
      );
    });

    test('next and previous cross the year boundary', () {
      final dec = EnergyPeriod.containing(
        EnergyPeriodKind.month,
        DateTime(2026, 12, 1),
      );
      expect(dec.next.start, DateTime(2027, 1, 1));
      expect(dec.previous.start, DateTime(2026, 11, 1));
      final jan = EnergyPeriod.containing(
        EnergyPeriodKind.day,
        DateTime(2027, 1, 1, 8),
      );
      expect(jan.previous.start, DateTime(2026, 12, 31));
    });

    test('year has 12 monthly buckets, day has 24 hourly ones', () {
      final y = EnergyPeriod.containing(EnergyPeriodKind.year, DateTime(2026, 5, 5));
      expect(y.start, DateTime(2026, 1, 1));
      expect(y.end, DateTime(2027, 1, 1));
      expect(y.bucketStarts.length, 12);
      expect(y.resolution, EnergyResolution.month);
      final d = EnergyPeriod.containing(EnergyPeriodKind.day, DateTime(2026, 5, 5, 13));
      expect(d.bucketStarts.length, 24);
      expect(d.bucketStarts[13], DateTime(2026, 5, 5, 13));
      expect(d.resolution, EnergyResolution.hour);
    });

    test('isCurrent', () {
      final now = DateTime(2026, 12, 9, 10);
      final p = EnergyPeriod.containing(EnergyPeriodKind.month, now);
      expect(p.isCurrent(now), isTrue);
      expect(p.previous.isCurrent(now), isFalse);
    });

    test('bucketIndexOf maps a moment into its bucket', () {
      final m = EnergyPeriod.containing(EnergyPeriodKind.month, DateTime(2026, 12, 1));
      expect(m.bucketIndexOf(DateTime(2026, 12, 3, 23, 59)), 2);
      expect(m.bucketIndexOf(DateTime(2027, 1, 1)), isNull);
      final y = EnergyPeriod.containing(EnergyPeriodKind.year, DateTime(2026, 1, 1));
      expect(y.bucketIndexOf(DateTime(2026, 7, 20)), 6);
    });
  });

  group('UsageReport', () {
    DeviceUsage usage(String id, double kwh, {bool partial = false}) =>
        DeviceUsage(
          sensorId: id,
          name: id,
          buckets: [EnergyBucket(start: DateTime(2026, 12, 1), kwh: kwh)],
          source: UsageSource.statistics,
          partial: partial,
        );

    test('excluded devices do not count in total or partial', () {
      final report = UsageReport(
        period: EnergyPeriod.containing(EnergyPeriodKind.month, DateTime(2026, 12, 1)),
        devices: [usage('a', 1.5), usage('b', 2.0, partial: true)],
        excluded: const {'b'},
      );
      expect(report.totalKwh, 1.5);
      expect(report.partial, isFalse);
    });

    test('an included partial device makes the report partial', () {
      final report = UsageReport(
        period: EnergyPeriod.containing(EnergyPeriodKind.month, DateTime(2026, 12, 1)),
        devices: [usage('a', 1.5), usage('b', 2.0, partial: true)],
        excluded: const {},
      );
      expect(report.totalKwh, 3.5);
      expect(report.partial, isTrue);
    });
  });

  test('costShekels', () {
    expect(costShekels(10, 63.52), closeTo(6.352, 1e-9));
  });
}
