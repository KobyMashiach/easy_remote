import '../../../devices/domain/entities/capabilities.dart';
import '../../../devices/domain/entities/ha_entity.dart';
import '../entities/smart_scene.dart';

/// What a scene may ask of one device, read from the device's own
/// attributes — never from a fixed list — and the gate every action passes
/// through before it is saved.
class SceneActionCapabilities {
  final HaEntity entity;

  const SceneActionCapabilities(this.entity);

  List<SceneActionType> get availableTypes {
    final types = <SceneActionType>[];
    switch (entity.domain) {
      case 'climate':
        final climate = ClimateCapabilities.of(entity);
        if (climate.selectableModes.isNotEmpty ||
            climate.hasTargetTemperature) {
          types.add(SceneActionType.setClimate);
        }
        if (climate.canTurnOff) types.add(SceneActionType.turnOff);
      case 'light':
        types.add(SceneActionType.turnOn);
        final light = LightCapabilities.of(entity);
        if (light.brightness || light.colorTemp) {
          types.add(SceneActionType.setLight);
        }
        types.addAll([SceneActionType.onForDuration, SceneActionType.turnOff]);
      case 'cover':
        final cover = CoverCapabilities.of(entity);
        if (cover.canOpen || cover.canSetPosition) {
          types.add(SceneActionType.setCover);
        }
        if (cover.canClose) types.add(SceneActionType.turnOff);
      default:
        if (entity.isToggleable) {
          types.addAll([
            SceneActionType.turnOn,
            SceneActionType.onForDuration,
            SceneActionType.turnOff,
          ]);
        }
    }
    return types;
  }

  /// The action with every parameter the device does not support dropped
  /// and every number clamped into the device's range; null when the
  /// action type itself is not available for this device.
  SceneAction? sanitize(SceneAction action) {
    if (action.entityId != entity.entityId ||
        !availableTypes.contains(action.type)) {
      return null;
    }
    switch (action.type) {
      case SceneActionType.setClimate:
        final climate = ClimateCapabilities.of(entity);
        final mode = climate.hvacModes.contains(action.hvacMode)
            ? action.hvacMode
            : null;
        final temperature =
            climate.hasTargetTemperature && action.temperature != null
            ? climate.clamp(action.temperature!)
            : null;
        final fan = climate.fanModes.contains(action.fanMode)
            ? action.fanMode
            : null;
        if (mode == null && temperature == null) return null;
        return SceneAction(
          entityId: action.entityId,
          type: action.type,
          hvacMode: mode,
          temperature: temperature,
          fanMode: fan,
        );
      case SceneActionType.setLight:
        final light = LightCapabilities.of(entity);
        final brightness = light.brightness
            ? action.brightnessPct?.clamp(1, 100)
            : null;
        final kelvin = light.colorTemp
            ? action.colorTempKelvin?.clamp(light.minKelvin, light.maxKelvin)
            : null;
        if (brightness == null && kelvin == null) return null;
        return SceneAction(
          entityId: action.entityId,
          type: action.type,
          brightnessPct: brightness,
          colorTempKelvin: kelvin,
        );
      case SceneActionType.setCover:
        final cover = CoverCapabilities.of(entity);
        return SceneAction(
          entityId: action.entityId,
          type: action.type,
          position: cover.canSetPosition
              ? action.position?.clamp(0, 100)
              : null,
        );
      case SceneActionType.onForDuration:
        final minutes = action.durationMinutes;
        if (minutes == null || minutes <= 0) return null;
        return SceneAction(
          entityId: action.entityId,
          type: action.type,
          durationMinutes: minutes.clamp(1, 24 * 60),
        );
      case SceneActionType.turnOn || SceneActionType.turnOff:
        return SceneAction(entityId: action.entityId, type: action.type);
    }
  }
}
