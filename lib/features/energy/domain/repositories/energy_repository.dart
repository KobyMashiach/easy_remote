import '../entities/energy_period.dart';
import '../entities/usage.dart';

abstract class EnergyRepository {
  Future<UsageReport> report(List<EnergyMeter> meters, EnergyPeriod period);

  double get agorotPerKwh;
  Future<void> setAgorotPerKwh(double value);

  Set<String> get excluded;
  Future<void> setIncluded(String sensorId, bool included);
}
