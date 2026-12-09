import '../../domain/entities/energy_period.dart';
import '../../domain/entities/usage.dart';
import 'energy_remote_data_source.dart';

/// Home Assistant's long-term statistics: how much an energy sensor grew
/// in each hour, day or month (the recorder keeps them for years).
class HaEnergyRemoteDataSource implements EnergyRemoteDataSource {
  /// Sends one WebSocket command and completes with its result.
  final Future<dynamic> Function(Map<String, dynamic> command) send;

  HaEnergyRemoteDataSource(this.send);

  @override
  Future<DeviceUsage> usage(EnergyMeter meter, EnergyPeriod period) async {
    final result = await send({
      'type': 'recorder/statistics_during_period',
      'start_time': period.start.toUtc().toIso8601String(),
      'end_time': period.end.toUtc().toIso8601String(),
      'statistic_ids': [meter.sensorId],
      'period': switch (period.resolution) {
        EnergyResolution.hour => 'hour',
        EnergyResolution.day => 'day',
        EnergyResolution.month => 'month',
      },
      'types': ['change'],
      'units': {'energy': 'kWh'},
    });
    final kwh = List<double>.filled(period.bucketStarts.length, 0);
    final rows = result is Map ? result[meter.sensorId] : null;
    for (final row in (rows is List ? rows : const []).whereType<Map>()) {
      final start = _time(row['start']);
      final change = row['change'];
      if (start == null || change is! num) continue;
      final i = period.bucketIndexOf(start);
      if (i != null) kwh[i] += change.toDouble();
    }
    return DeviceUsage(
      sensorId: meter.sensorId,
      name: meter.name,
      buckets: [
        for (final (i, s) in period.bucketStarts.indexed)
          EnergyBucket(start: s, kwh: kwh[i]),
      ],
      source: UsageSource.homeAssistant,
      partial: false,
    );
  }

  /// Newer Home Assistant sends epoch milliseconds, older an ISO string.
  static DateTime? _time(Object? v) => switch (v) {
    num ms => DateTime.fromMillisecondsSinceEpoch(ms.toInt()),
    String s => DateTime.tryParse(s)?.toLocal(),
    _ => null,
  };
}
