import '../../../devices/data/models/device_settings_model.dart';
import '../../../devices/domain/entities/ha_entity.dart';
import '../entities/usage.dart';

const _tuyaEnergySuffix = '_add_ele';

bool _isTuyaEnergy(HaEntity e) =>
    e.domain == 'sensor' &&
    e.entityId.endsWith(_tuyaEnergySuffix) &&
    e.attributes['tuya_device_id'] != null;

/// A Home Assistant sensor that counts consumption up over time.
bool _isHaEnergy(HaEntity e) =>
    e.domain == 'sensor' &&
    e.attributes['device_class'] == 'energy' &&
    const {'kWh', 'Wh'}.contains(e.attributes['unit_of_measurement']) &&
    const {
      'total',
      'total_increasing',
    }.contains(e.attributes['state_class']);

/// The device a Tuya energy sensor measures, by name: its switch, not
/// "Boiler צריכה".
String _tuyaName(HaEntity sensor, Map<String, HaEntity> entities) {
  final id = sensor.attributes['tuya_device_id'];
  for (final e in entities.values) {
    if (e.domain != 'sensor' &&
        e.isToggleable &&
        e.attributes['tuya_device_id'] == id) {
      return e.friendlyName;
    }
  }
  return sensor.friendlyName;
}

EnergyMeter _tuyaMeter(HaEntity sensor, Map<String, HaEntity> entities) =>
    EnergyMeter(
      sensorId: sensor.entityId,
      name: _tuyaName(sensor, entities),
      tuyaDeviceId: sensor.attributes['tuya_device_id'] as String,
    );

/// Every device whose consumption is measured, once each.
List<EnergyMeter> findMeters(
  Map<String, HaEntity> entities,
  Map<String, DeviceSettingsModel> settings,
) {
  final out = <String, EnergyMeter>{};
  // A sensor the user linked to a device carries that device's name.
  for (final s in settings.values) {
    final id = s.energySensorId;
    final device = entities[s.entityId];
    if (id == null || !entities.containsKey(id)) continue;
    out[id] = EnergyMeter(
      sensorId: id,
      name: device?.friendlyName ?? entities[id]!.friendlyName,
    );
  }
  for (final e in entities.values) {
    if (out.containsKey(e.entityId)) continue;
    if (_isTuyaEnergy(e)) {
      out[e.entityId] = _tuyaMeter(e, entities);
    } else if (_isHaEnergy(e)) {
      out[e.entityId] = EnergyMeter(sensorId: e.entityId, name: e.friendlyName);
    }
  }
  return out.values.toList()..sort((a, b) => a.name.compareTo(b.name));
}

/// The meter for one device's page, when its consumption is measured.
EnergyMeter? meterFor(
  String entityId,
  Map<String, HaEntity> entities,
  Map<String, DeviceSettingsModel> settings,
) {
  final s = settings[entityId];
  final linked = s?.energySensorId;
  if (linked != null && entities.containsKey(linked)) {
    final device = entities[entityId];
    return EnergyMeter(
      sensorId: linked,
      name: device?.friendlyName ?? entities[linked]!.friendlyName,
    );
  }
  HaEntity? tuyaSensorOf(Object? deviceId) {
    if (deviceId == null) return null;
    for (final e in entities.values) {
      if (_isTuyaEnergy(e) && e.attributes['tuya_device_id'] == deviceId) {
        return e;
      }
    }
    return null;
  }

  final sensor =
      tuyaSensorOf(entities[entityId]?.attributes['tuya_device_id']) ??
      tuyaSensorOf(
        entities[s?.powerSensorId]?.attributes['tuya_device_id'],
      );
  if (sensor == null) return null;
  return _tuyaMeter(sensor, entities);
}
