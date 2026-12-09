import 'package:easy_remote/features/devices/domain/entities/capabilities.dart';
import 'package:easy_remote/features/devices/domain/entities/ha_entity.dart';
import 'package:flutter_test/flutter_test.dart';

HaEntity electraAc({int features = 1 | 8 | 32 | 128 | 256}) => HaEntity(
  entityId: 'climate.living_room_ac',
  state: 'cool',
  attributes: {
    'friendly_name': 'מזגן סלון',
    'hvac_modes': ['off', 'cool', 'heat', 'dry', 'fan_only'],
    'fan_modes': ['low', 'mid', 'high', 'auto'],
    'swing_modes': ['on', 'off'],
    'min_temp': 16,
    'max_temp': 30,
    'target_temp_step': 1,
    'temperature': 24,
    'supported_features': features,
  },
);

void main() {
  group('ClimateCapabilities', () {
    test('reads modes and range from attributes', () {
      final caps = ClimateCapabilities.of(electraAc());
      expect(caps.selectableModes, ['heat', 'cool', 'dry', 'fan_only']);
      expect(caps.fanModes, ['low', 'mid', 'high', 'auto']);
      expect(caps.swingModes, ['on', 'off']);
      expect(caps.minTemp, 16);
      expect(caps.maxTemp, 30);
      expect(caps.canTurnOff, isTrue);
    });

    test('hides fan and swing when the feature bits are missing', () {
      final caps = ClimateCapabilities.of(electraAc(features: 1));
      expect(caps.fanModes, isEmpty);
      expect(caps.swingModes, isEmpty);
    });

    test('clamps and steps the target temperature', () {
      final caps = ClimateCapabilities.of(electraAc());
      expect(caps.clamp(40), 30);
      expect(caps.clamp(3), 16);
      expect(caps.clamp(23.6), 24);
    });
  });

  group('LightCapabilities', () {
    test('onoff-only light has no sliders', () {
      final caps = LightCapabilities.of(
        const HaEntity(
          entityId: 'light.hall',
          state: 'on',
          attributes: {'supported_color_modes': ['onoff']},
        ),
      );
      expect(caps.brightness, isFalse);
      expect(caps.colorTemp, isFalse);
    });

    test('color_temp light exposes brightness and kelvin range', () {
      final caps = LightCapabilities.of(
        const HaEntity(
          entityId: 'light.bed',
          state: 'on',
          attributes: {
            'supported_color_modes': ['color_temp'],
            'min_color_temp_kelvin': 2700,
            'max_color_temp_kelvin': 6000,
          },
        ),
      );
      expect(caps.brightness, isTrue);
      expect(caps.colorTemp, isTrue);
      expect(caps.minKelvin, 2700);
      expect(caps.maxKelvin, 6000);
    });
  });
}
