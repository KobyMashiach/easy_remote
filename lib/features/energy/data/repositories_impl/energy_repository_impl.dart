import '../../domain/entities/energy_period.dart';
import '../../domain/entities/usage.dart';
import '../../domain/repositories/energy_repository.dart';
import '../datasources/energy_prefs_local_data_source.dart';
import '../datasources/energy_remote_data_source.dart';

class EnergyRepositoryImpl implements EnergyRepository {
  final EnergyRemoteDataSource remote;
  final EnergyPrefsLocalDataSource prefs;
  final DateTime Function() _clock;

  EnergyRepositoryImpl({
    required this.remote,
    required this.prefs,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  /// Finished periods never change: kept for the session. The current one
  /// is fetched each time.
  final Map<(String, EnergyPeriod), DeviceUsage> _cache = {};

  @override
  Future<UsageReport> report(
    List<EnergyMeter> meters,
    EnergyPeriod period,
  ) async {
    final current = period.end.isAfter(_clock());
    final devices = await Future.wait([
      for (final m in meters)
        if (!current && _cache[(m.sensorId, period)] != null)
          Future.value(_cache[(m.sensorId, period)]!)
        else
          remote.usage(m, period).then((u) {
            if (!current && u.source != UsageSource.none) {
              _cache[(m.sensorId, period)] = u;
            }
            return u;
          }),
    ]);
    return UsageReport(
      period: period,
      devices: devices,
      excluded: prefs.excluded,
    );
  }

  @override
  double get agorotPerKwh => prefs.agorotPerKwh;

  @override
  Future<void> setAgorotPerKwh(double value) => prefs.setAgorotPerKwh(value);

  @override
  Set<String> get excluded => prefs.excluded;

  @override
  Future<void> setIncluded(String sensorId, bool included) =>
      prefs.setIncluded(sensorId, included);
}
