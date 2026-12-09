import '../../../../core/home_assistant/auto_off_automation.dart';
import '../../../devices/domain/entities/device_kind.dart';
import '../../../devices/domain/entities/ha_entity.dart';

/// Builds the JSON rows of docs/home_widgets_contract.md.
abstract class WidgetSnapshot {
  /// For Smart Life without Home Assistant: what the widget sends to Tuya.
  static Map<String, Object?>? tuya(HaEntity? entity) {
    final a = entity?.attributes;
    final deviceId = a?['tuya_device_id'];
    if (a == null || deviceId == null) return null;
    return {
      'device_id': deviceId,
      'power_code': ?a['tuya_power_code'],
      'countdown_code': ?a['tuya_countdown_code'],
      'ir_hub_id': ?a['tuya_ir_hub_id'],
    };
  }

  static Map<String, Object?> device(
    HaEntity? entity,
    String entityId,
    DeviceKind kind,
  ) => {
    'entity_id': entityId,
    'name': entity?.friendlyName ?? entityId,
    'icon': kind.widgetIcon,
    'state': entity?.state ?? 'unavailable',
    'tuya': ?tuya(entity),
  };

  static Map<String, Object?> boiler(
    HaEntity? entity,
    String entityId,
    AutoOffState? timer,
    DateTime now,
  ) {
    final running =
        timer != null &&
        timer.endsAt.isAfter(now) &&
        (entity?.isActive ?? false);
    return {
      'entity_id': entityId,
      'name': entity?.friendlyName ?? entityId,
      'state': entity?.state ?? 'unavailable',
      'ends_at': running ? timer.endsAt.millisecondsSinceEpoch : null,
      'duration_ms': running ? timer.duration.inMilliseconds : null,
      'tuya': ?tuya(entity),
    };
  }
}
