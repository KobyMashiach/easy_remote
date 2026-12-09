import 'dart:math';

import 'package:flutter/foundation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/tuya/tuya_home.dart';
import '../../domain/entities/energy_period.dart';
import '../../domain/entities/usage.dart';
import 'energy_remote_data_source.dart';

/// Smart Life consumption, from the `add_ele` data point.
///
/// First Tuya's cloud statistics (hour / day / month totals, kept for
/// years). When the cloud project is not allowed to read them, the device
/// log: every `add_ele` report is an increment, but the log only reaches
/// back about a week.
class TuyaEnergyRemoteDataSource implements EnergyRemoteDataSource {
  final TuyaHome home;
  final DateTime Function() _clock;

  TuyaEnergyRemoteDataSource(this.home, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  static const code = 'add_ele';
  static const logsReach = Duration(days: 7);

  /// Statistics Tuya refused this session, per device and resolution: a
  /// project may have days and months but not hours.
  final Set<(String, EnergyResolution)> _noStatistics = {};

  @override
  Future<DeviceUsage> usage(EnergyMeter meter, EnergyPeriod period) async {
    final deviceId = meter.tuyaDeviceId;
    if (deviceId == null) return _none(meter, period);
    final key = (deviceId, period.resolution);
    if (!_noStatistics.contains(key)) {
      try {
        final stats = await _statistics(meter, deviceId, period);
        // An empty answer is no answer: try the log rather than show 0.
        if (stats != null) return stats;
      } on AppException catch (e) {
        if (!_refused(e)) rethrow;
        debugPrint('Tuya statistics refused for $deviceId: $e');
        _noStatistics.add(key);
      }
    }
    try {
      return await _logs(meter, deviceId, period);
    } on AppException catch (e) {
      if (!_refused(e)) rethrow;
      debugPrint('Tuya logs refused for $deviceId: $e');
      return _none(meter, period);
    }
  }

  /// Tuya answered and said no (permission, unsupported path) — as
  /// opposed to the network failing, which is worth retrying.
  static bool _refused(AppException e) => e.type == AppErrorType.serverError;

  /// Null when Tuya has no figures at all for the period.
  Future<DeviceUsage?> _statistics(
    EnergyMeter meter,
    String deviceId,
    EnergyPeriod period,
  ) async {
    final starts = period.bucketStarts;
    final last = starts.last;
    final (path, query, key, format) = switch (period.resolution) {
      EnergyResolution.hour => (
        'hours',
        {'start_hour': _fmt(starts.first, 'h'), 'end_hour': _fmt(last, 'h')},
        'hours',
        'h',
      ),
      EnergyResolution.day => (
        'days',
        {'start_day': _fmt(starts.first, 'd'), 'end_day': _fmt(last, 'd')},
        'days',
        'd',
      ),
      EnergyResolution.month => (
        'months',
        {
          'start_month': _fmt(starts.first, 'm'),
          'end_month': _fmt(last, 'm'),
        },
        'months',
        'm',
      ),
    };
    final result = await home.api.get(
      '/v1.0/devices/$deviceId/statistics/$path',
      query: {'code': code, ...query},
    );
    final values = result is Map && result[key] is Map
        ? Map<String, dynamic>.from(result[key] as Map)
        : const <String, dynamic>{};
    if (values.isEmpty) return null;
    // Values arrive already in kWh, as strings ("1.25").
    return DeviceUsage(
      sensorId: meter.sensorId,
      name: meter.name,
      buckets: [
        for (final s in starts)
          EnergyBucket(start: s, kwh: _number(values[_fmt(s, format)])),
      ],
      source: UsageSource.statistics,
      partial: false,
    );
  }

  Future<DeviceUsage> _logs(
    EnergyMeter meter,
    String deviceId,
    EnergyPeriod period,
  ) async {
    final now = _clock();
    final reach = now.subtract(logsReach);
    final from = period.start.isBefore(reach) ? reach : period.start;
    final to = period.end.isAfter(now) ? now : period.end;
    final kwh = List<double>.filled(period.bucketStarts.length, 0);
    final scale = home.specs[deviceId]?.dp(code)?.scale ?? 3;
    final divisor = pow(10, scale);

    String? rowKey;
    String? previousKey;
    // A page Tuya hands out twice must not count twice.
    final seen = <(int, String)>{};
    var guard = 0;
    while (from.isBefore(to) && guard++ < 50) {
      final result = await home.api.get(
        '/v1.0/devices/$deviceId/logs',
        query: {
          'type': '7',
          'codes': code,
          'start_time': '${from.millisecondsSinceEpoch}',
          'end_time': '${to.millisecondsSinceEpoch}',
          'size': '100',
          'start_row_key': ?rowKey,
        },
      );
      if (result is! Map) break;
      for (final log in (result['logs'] as List? ?? const []).whereType<Map>()) {
        if (log['code'] != code) continue;
        final time = (log['event_time'] as num?)?.toInt();
        if (time == null || !seen.add((time, '${log['value']}'))) continue;
        final i = period.bucketIndexOf(
          DateTime.fromMillisecondsSinceEpoch(time),
        );
        if (i != null) kwh[i] += _number(log['value']) / divisor;
      }
      // The next page's key; `current_row_key` echoes the page just read.
      previousKey = rowKey;
      rowKey = (result['next_row_key'] ?? result['current_row_key'])
          ?.toString();
      if (result['has_next'] != true ||
          rowKey == null ||
          rowKey == previousKey) {
        break;
      }
    }

    return DeviceUsage(
      sensorId: meter.sensorId,
      name: meter.name,
      buckets: [
        for (final (i, s) in period.bucketStarts.indexed)
          EnergyBucket(start: s, kwh: kwh[i]),
      ],
      source: UsageSource.logs,
      partial: period.start.isBefore(reach),
    );
  }

  DeviceUsage _none(EnergyMeter meter, EnergyPeriod period) => DeviceUsage(
    sensorId: meter.sensorId,
    name: meter.name,
    buckets: [
      for (final s in period.bucketStarts) EnergyBucket(start: s, kwh: 0),
    ],
    source: UsageSource.none,
    partial: true,
  );

  static double _number(Object? v) => switch (v) {
    num n => n.toDouble(),
    String s => double.tryParse(s) ?? 0,
    _ => 0,
  };

  static String _two(int n) => n.toString().padLeft(2, '0');

  /// Tuya's statistics keys: yyyyMMddHH, yyyyMMdd, yyyyMM.
  static String _fmt(DateTime t, String unit) => switch (unit) {
    'h' => '${t.year}${_two(t.month)}${_two(t.day)}${_two(t.hour)}',
    'd' => '${t.year}${_two(t.month)}${_two(t.day)}',
    _ => '${t.year}${_two(t.month)}',
  };
}
