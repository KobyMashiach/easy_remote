import 'package:easy_remote/features/energy/data/datasources/energy_prefs_local_data_source.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('price defaults to the 2026 residential tariff', () {
    expect(MemoryEnergyPrefsLocalDataSource().agorotPerKwh, 63.52);
    expect(EnergyPrefsLocalDataSource.defaultAgorotPerKwh, 63.52);
  });

  test('price and inclusion persist', () async {
    final prefs = MemoryEnergyPrefsLocalDataSource();
    await prefs.setAgorotPerKwh(70);
    expect(prefs.agorotPerKwh, 70);
    await prefs.setIncluded('s1', false);
    expect(prefs.excluded, {'s1'});
    await prefs.setIncluded('s1', true);
    expect(prefs.excluded, isEmpty);
  });

  test('parsePrice accepts a dot or a comma, rejects nonsense', () {
    expect(parsePrice('63.52'), 63.52);
    expect(parsePrice(' 63,52 '), 63.52);
    expect(parsePrice('0'), isNull);
    expect(parsePrice('-5'), isNull);
    expect(parsePrice('abc'), isNull);
    expect(parsePrice(''), isNull);
    expect(parsePrice('5000'), isNull);
  });
}
