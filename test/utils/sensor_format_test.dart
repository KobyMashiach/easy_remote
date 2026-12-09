import 'package:easy_remote/core/utils/sensor_format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('milliamps are shown in amperes', () {
    expect(formatElectrical('10007', 'mA'), '10.007 A');
    expect(formatElectrical('500', 'mA'), '0.5 A');
    expect(formatElectrical('0', 'mA'), '0 A');
  });

  test('amps, watts and kilowatts', () {
    expect(formatElectrical('10.2', 'A'), '10.2 A');
    expect(formatElectrical('2300', 'W'), '2300 W');
    expect(formatElectrical('2.3', 'kW'), '2300 W');
  });

  test('non-numeric state passes through', () {
    expect(formatElectrical('unavailable', 'mA'), 'unavailable mA');
  });
}
