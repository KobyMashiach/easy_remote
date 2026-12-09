import 'energy_period.dart';

/// Consumption in one bar of a period's chart.
class EnergyBucket {
  final DateTime start;
  final double kwh;

  const EnergyBucket({required this.start, required this.kwh});
}

/// Where a device's numbers came from.
enum UsageSource { statistics, logs, homeAssistant, none }

/// A device whose consumption is measured: its energy sensor, and where to
/// ask Tuya for its history.
class EnergyMeter {
  final String sensorId;
  final String name;
  final String? tuyaDeviceId;

  const EnergyMeter({
    required this.sensorId,
    required this.name,
    this.tuyaDeviceId,
  });

  @override
  bool operator ==(Object other) =>
      other is EnergyMeter &&
      other.sensorId == sensorId &&
      other.name == name &&
      other.tuyaDeviceId == tuyaDeviceId;

  @override
  int get hashCode => Object.hash(sensorId, name, tuyaDeviceId);
}

/// One device's consumption over a period.
class DeviceUsage {
  final String sensorId;
  final String name;
  final List<EnergyBucket> buckets;
  final UsageSource source;

  /// The data does not cover the whole period (only a week of logs, or no
  /// data at all).
  final bool partial;

  const DeviceUsage({
    required this.sensorId,
    required this.name,
    required this.buckets,
    required this.source,
    required this.partial,
  });

  double get totalKwh => buckets.fold(0, (sum, b) => sum + b.kwh);
}

/// The home over a period: every metered device, and which of them the
/// user left out of the total.
class UsageReport {
  final EnergyPeriod period;
  final List<DeviceUsage> devices;
  final Set<String> excluded;

  const UsageReport({
    required this.period,
    required this.devices,
    this.excluded = const {},
  });

  Iterable<DeviceUsage> get included =>
      devices.where((d) => !excluded.contains(d.sensorId));

  double get totalKwh => included.fold(0, (sum, d) => sum + d.totalKwh);

  bool get partial => included.any((d) => d.partial);

  /// Per bucket, summed over the included devices.
  List<EnergyBucket> get buckets => [
    for (final (i, start) in period.bucketStarts.indexed)
      EnergyBucket(
        start: start,
        kwh: included.fold(
          0,
          (sum, d) => sum + (i < d.buckets.length ? d.buckets[i].kwh : 0),
        ),
      ),
  ];

  UsageReport copyWith({Set<String>? excluded}) => UsageReport(
    period: period,
    devices: devices,
    excluded: excluded ?? this.excluded,
  );
}

/// Shekels for [kwh] at [agorotPerKwh].
double costShekels(double kwh, double agorotPerKwh) => kwh * agorotPerKwh / 100;
