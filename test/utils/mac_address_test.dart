import 'package:easy_remote/core/utils/mac_address.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('separators and case are normalised', () {
    expect(normalizeMac('aa:bb:cc:dd:ee:ff'), 'AA:BB:CC:DD:EE:FF');
    expect(normalizeMac('AA-BB-CC-DD-EE-FF'), 'AA:BB:CC:DD:EE:FF');
    expect(normalizeMac('aabb.ccdd.eeff'), 'AA:BB:CC:DD:EE:FF');
    expect(normalizeMac(' a0b1c2d3e4f5 '), 'A0:B1:C2:D3:E4:F5');
  });

  test('anything else is rejected', () {
    expect(normalizeMac(''), isNull);
    expect(normalizeMac('AA:BB:CC:DD:EE'), isNull);
    expect(normalizeMac('AA:BB:CC:DD:EE:FF:00'), isNull);
    expect(normalizeMac('GG:BB:CC:DD:EE:FF'), isNull);
  });
}
