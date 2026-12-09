import 'package:hive_ce/hive.dart';

/// What the user set for the usage screen: the price of a kWh, and which
/// meters stay out of the home total (a main meter, a solar panel).
abstract class EnergyPrefsLocalDataSource {
  /// Israel's uniform residential tariff from 2026-07-01, VAT included.
  static const defaultAgorotPerKwh = 63.52;

  double get agorotPerKwh;
  Future<void> setAgorotPerKwh(double value);

  Set<String> get excluded;
  Future<void> setIncluded(String sensorId, bool included);
}

class HiveEnergyPrefsLocalDataSource implements EnergyPrefsLocalDataSource {
  /// Opened at start-up by `AdaptersController`.
  static const boxName = 'energyPrefsBox';
  static const _price = 'agorotPerKwh';
  static const _excluded = 'excluded';

  Box<dynamic> get _box => Hive.box<dynamic>(boxName);

  @override
  double get agorotPerKwh =>
      (_box.get(_price) as num?)?.toDouble() ??
      EnergyPrefsLocalDataSource.defaultAgorotPerKwh;

  @override
  Future<void> setAgorotPerKwh(double value) => _box.put(_price, value);

  @override
  Set<String> get excluded =>
      ((_box.get(_excluded) as List?) ?? const []).cast<String>().toSet();

  @override
  Future<void> setIncluded(String sensorId, bool included) {
    final next = excluded;
    included ? next.remove(sensorId) : next.add(sensorId);
    return _box.put(_excluded, next.toList());
  }
}

class MemoryEnergyPrefsLocalDataSource implements EnergyPrefsLocalDataSource {
  @override
  double agorotPerKwh = EnergyPrefsLocalDataSource.defaultAgorotPerKwh;

  @override
  final Set<String> excluded = {};

  @override
  Future<void> setAgorotPerKwh(double value) async => agorotPerKwh = value;

  @override
  Future<void> setIncluded(String sensorId, bool included) async =>
      included ? excluded.remove(sensorId) : excluded.add(sensorId);
}

/// A price typed by the user, in agorot per kWh: "63.52" or "63,52".
/// Null when it is not a sensible price.
double? parsePrice(String input) {
  final value = double.tryParse(input.trim().replaceAll(',', '.'));
  if (value == null || value <= 0 || value > 1000) return null;
  return value;
}
