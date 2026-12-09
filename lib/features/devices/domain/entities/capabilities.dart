import 'ha_entity.dart';

/// Feature bits from Home Assistant's entity feature enums.
abstract class ClimateFeature {
  static const targetTemperature = 1;
  static const targetTemperatureRange = 2;
  static const targetHumidity = 4;
  static const fanMode = 8;
  static const presetMode = 16;
  static const swingMode = 32;
  static const turnOff = 128;
  static const turnOn = 256;
}

abstract class CoverFeature {
  static const open = 1;
  static const close = 2;
  static const setPosition = 4;
  static const stop = 8;
}

abstract class WaterHeaterFeature {
  static const targetTemperature = 1;
  static const operationMode = 2;
  static const awayMode = 4;
  static const onOff = 8;
}

class ClimateCapabilities {
  final List<String> hvacModes;
  final List<String> fanModes;
  final List<String> swingModes;
  final List<String> presetModes;
  final double minTemp;
  final double maxTemp;
  final double step;
  final bool hasTargetTemperature;
  final bool canTurnOn;
  final bool canTurnOff;

  const ClimateCapabilities({
    required this.hvacModes,
    required this.fanModes,
    required this.swingModes,
    required this.presetModes,
    required this.minTemp,
    required this.maxTemp,
    required this.step,
    required this.hasTargetTemperature,
    required this.canTurnOn,
    required this.canTurnOff,
  });

  /// The modes the app knows how to present, in display order, restricted
  /// to what the device reports.
  static const knownModes = [
    'heat',
    'cool',
    'auto',
    'heat_cool',
    'dry',
    'fan_only',
  ];

  factory ClimateCapabilities.of(HaEntity entity) {
    final modes = entity.listAttribute('hvac_modes');
    final min = entity.numberAttribute('min_temp') ?? 16;
    final max = entity.numberAttribute('max_temp') ?? 30;
    return ClimateCapabilities(
      hvacModes: modes,
      fanModes: entity.supports(ClimateFeature.fanMode)
          ? entity.listAttribute('fan_modes')
          : const [],
      swingModes: entity.supports(ClimateFeature.swingMode)
          ? entity.listAttribute('swing_modes')
          : const [],
      presetModes: entity.supports(ClimateFeature.presetMode)
          ? entity.listAttribute('preset_modes')
          : const [],
      minTemp: min <= max ? min : max,
      maxTemp: max >= min ? max : min,
      step:
          entity.numberAttribute('target_temp_step') ??
          ((entity.numberAttribute('precision') ?? 1) < 1 ? 0.5 : 1),
      hasTargetTemperature: entity.supports(ClimateFeature.targetTemperature),
      canTurnOn: entity.supports(ClimateFeature.turnOn) || modes.length > 1,
      canTurnOff:
          entity.supports(ClimateFeature.turnOff) || modes.contains('off'),
    );
  }

  /// The operating modes (everything but `off`) the UI offers.
  List<String> get selectableModes => [
    ...knownModes.where(hvacModes.contains),
    ...hvacModes.where((m) => m != 'off' && !knownModes.contains(m)),
  ];

  double clamp(double value) {
    final stepped = (value / step).round() * step;
    return stepped.clamp(minTemp, maxTemp).toDouble();
  }
}

class LightCapabilities {
  final bool brightness;
  final bool colorTemp;
  final bool color;
  final int minKelvin;
  final int maxKelvin;

  const LightCapabilities({
    required this.brightness,
    required this.colorTemp,
    required this.color,
    required this.minKelvin,
    required this.maxKelvin,
  });

  static const _colorModes = {'hs', 'xy', 'rgb', 'rgbw', 'rgbww'};

  factory LightCapabilities.of(HaEntity entity) {
    final modes = entity.listAttribute('supported_color_modes').toSet();
    final colorTemp = modes.contains('color_temp');
    final color = modes.any(_colorModes.contains);
    return LightCapabilities(
      brightness:
          modes.any((m) => m != 'onoff') ||
          entity.attributes.containsKey('brightness'),
      colorTemp: colorTemp,
      color: color,
      minKelvin: (entity.numberAttribute('min_color_temp_kelvin') ?? 2000)
          .toInt(),
      maxKelvin: (entity.numberAttribute('max_color_temp_kelvin') ?? 6500)
          .toInt(),
    );
  }

  /// HA brightness (0–255) as a percentage, or null when off/unknown.
  static int? brightnessPercent(HaEntity entity) {
    final raw = entity.numberAttribute('brightness');
    if (raw == null) return null;
    return (raw / 255 * 100).round().clamp(0, 100);
  }
}

class CoverCapabilities {
  final bool canOpen;
  final bool canClose;
  final bool canStop;
  final bool canSetPosition;

  const CoverCapabilities({
    required this.canOpen,
    required this.canClose,
    required this.canStop,
    required this.canSetPosition,
  });

  factory CoverCapabilities.of(HaEntity entity) => CoverCapabilities(
    canOpen: entity.supports(CoverFeature.open),
    canClose: entity.supports(CoverFeature.close),
    canStop: entity.supports(CoverFeature.stop),
    canSetPosition: entity.supports(CoverFeature.setPosition),
  );
}

class WaterHeaterCapabilities {
  final bool canTurnOnOff;
  final bool hasTargetTemperature;
  final List<String> operationModes;
  final double minTemp;
  final double maxTemp;

  const WaterHeaterCapabilities({
    required this.canTurnOnOff,
    required this.hasTargetTemperature,
    required this.operationModes,
    required this.minTemp,
    required this.maxTemp,
  });

  factory WaterHeaterCapabilities.of(HaEntity entity) =>
      WaterHeaterCapabilities(
        canTurnOnOff: entity.supports(WaterHeaterFeature.onOff),
        hasTargetTemperature: entity.supports(
          WaterHeaterFeature.targetTemperature,
        ),
        operationModes: entity.supports(WaterHeaterFeature.operationMode)
            ? entity.listAttribute('operation_list')
            : const [],
        minTemp: entity.numberAttribute('min_temp') ?? 30,
        maxTemp: entity.numberAttribute('max_temp') ?? 70,
      );
}
