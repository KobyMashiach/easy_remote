import 'package:easy_remote/features/energy/data/datasources/ha_energy_remote_data_source.dart';
import 'package:easy_remote/features/energy/domain/entities/energy_period.dart';
import 'package:easy_remote/features/energy/domain/entities/usage.dart';
import 'package:flutter_test/flutter_test.dart';

const _meter = EnergyMeter(sensorId: 'sensor.boiler_kwh', name: 'Boiler');

void main() {
  test('hourly changes land in the right buckets of the day', () async {
    final sent = <Map<String, dynamic>>[];
    final day = EnergyPeriod.containing(
      EnergyPeriodKind.day,
      DateTime(2026, 12, 9),
    );
    final source = HaEnergyRemoteDataSource((command) async {
      sent.add(command);
      return {
        'sensor.boiler_kwh': [
          {
            'start': DateTime(2026, 12, 9, 6).millisecondsSinceEpoch,
            'change': 0.4,
          },
          {
            'start': DateTime(2026, 12, 9, 7).toUtc().toIso8601String(),
            'change': 1.1,
          },
        ],
      };
    });
    final usage = await source.usage(_meter, day);

    expect(usage.buckets, hasLength(24));
    expect(usage.buckets[6].kwh, 0.4);
    expect(usage.buckets[7].kwh, 1.1);
    expect(usage.totalKwh, closeTo(1.5, 1e-9));
    expect(usage.source, UsageSource.homeAssistant);
    expect(usage.partial, isFalse);

    final c = sent.single;
    expect(c['type'], 'recorder/statistics_during_period');
    expect(c['statistic_ids'], ['sensor.boiler_kwh']);
    expect(c['period'], 'hour');
    expect(c['types'], ['change']);
    expect(c['units'], {'energy': 'kWh'});
    expect(c['start_time'], day.start.toUtc().toIso8601String());
    expect(c['end_time'], day.end.toUtc().toIso8601String());
  });

  test('a year asks for months', () async {
    String? period;
    final source = HaEnergyRemoteDataSource((c) async {
      period = c['period'] as String;
      return {};
    });
    final usage = await source.usage(
      _meter,
      EnergyPeriod.containing(EnergyPeriodKind.year, DateTime(2026, 3, 1)),
    );
    expect(period, 'month');
    expect(usage.buckets, hasLength(12));
    expect(usage.totalKwh, 0);
    expect(usage.source, UsageSource.homeAssistant);
  });
}
