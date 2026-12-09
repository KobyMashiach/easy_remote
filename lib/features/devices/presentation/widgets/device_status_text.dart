import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/sensor_format.dart';
import '../../domain/entities/capabilities.dart';
import '../../domain/entities/device_kind.dart';
import '../../domain/entities/ha_entity.dart';

/// One short line saying what a device is doing right now.
String deviceStatusText(HaEntity? entity, DeviceKind kind) {
  if (entity == null || !entity.isAvailable) return t.common.unavailable;
  switch (entity.domain) {
    case 'climate':
      if (entity.state == 'off') return t.common.off;
      final temp = entity.numberAttribute('temperature');
      final mode = climateModeLabel(entity.state);
      return temp == null ? mode : '$mode · ${_num(temp)}°';
    case 'light':
      if (!entity.isActive) return t.common.off;
      final pct = LightCapabilities.brightnessPercent(entity);
      return pct == null ? t.common.on : '${t.common.on} · $pct%';
    case 'cover':
      final position = entity.numberAttribute('current_position');
      if (position != null && position > 0 && position < 100) {
        return t.cover.percentOpen(n: position.round());
      }
      return entity.state == 'closed' ? t.cover.closed : t.cover.opened;
    case 'sensor':
      return formatElectrical(
        entity.state,
        entity.attributes['unit_of_measurement'] as String?,
      );
    default:
      return entity.isActive ? t.common.on : t.common.off;
  }
}

String climateModeLabel(String mode) => switch (mode) {
  'heat' => t.climate.modes.heat,
  'cool' => t.climate.modes.cool,
  'auto' => t.climate.modes.auto,
  'heat_cool' => t.climate.modes.heat_cool,
  'dry' => t.climate.modes.dry,
  'fan_only' => t.climate.modes.fan_only,
  'off' => t.climate.modes.off,
  _ => mode,
};

/// Fan speeds as devices name them (Home Assistant, Tuya, IR remotes).
String fanModeLabel(String mode) {
  final m = mode.toLowerCase().trim();
  final f = t.climate.fanModes;
  final level = RegExp(
    r'^(?:level_?|speed_?|fan_?)?(\d+)$',
  ).firstMatch(m)?.group(1);
  if (level != null) return f.level(n: level);
  return switch (m) {
    'auto' || 'automatic' => f.auto,
    'low' || 'min' || 'minimum' => f.low,
    'mid' || 'medium' || 'middle' || 'med' => f.medium,
    'high' || 'max' || 'maximum' => f.high,
    'strong' || 'turbo' || 'powerful' => f.turbo,
    'quiet' || 'silent' || 'mute' || 'sleep' || 'night' => f.quiet,
    'on' => t.common.on,
    'off' => t.common.off,
    _ => mode,
  };
}

String deviceKindLabel(DeviceKind kind) => switch (kind) {
  DeviceKind.boiler => t.device.kinds.boiler,
  DeviceKind.climate => t.device.kinds.climate,
  DeviceKind.light => t.device.kinds.light,
  DeviceKind.cover => t.device.kinds.cover,
  DeviceKind.fan => t.device.kinds.fan,
  DeviceKind.plug => t.device.kinds.plug,
  DeviceKind.switcher => t.device.kinds.switcher,
  DeviceKind.irHub => t.device.kinds.irHub,
  DeviceKind.sensor => t.device.kinds.sensor,
  DeviceKind.generic => t.device.kinds.generic,
};

String _num(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

String formatTemperature(double v) => _num(v);
