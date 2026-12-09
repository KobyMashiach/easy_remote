// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_settings_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DeviceSettingsModelAdapter extends TypeAdapter<DeviceSettingsModel> {
  @override
  final typeId = 4;

  @override
  DeviceSettingsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DeviceSettingsModel(
      entityId: fields[0] as String,
      kind: fields[1] as String?,
      currentSensorId: fields[2] as String?,
      powerSensorId: fields[3] as String?,
      energySensorId: fields[4] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, DeviceSettingsModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.entityId)
      ..writeByte(1)
      ..write(obj.kind)
      ..writeByte(2)
      ..write(obj.currentSensorId)
      ..writeByte(3)
      ..write(obj.powerSensorId)
      ..writeByte(4)
      ..write(obj.energySensorId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeviceSettingsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceSettingsModel _$DeviceSettingsModelFromJson(Map<String, dynamic> json) =>
    _DeviceSettingsModel(
      entityId: json['entity_id'] as String,
      kind: json['kind'] as String?,
      currentSensorId: json['current_sensor_id'] as String?,
      powerSensorId: json['power_sensor_id'] as String?,
      energySensorId: json['energy_sensor_id'] as String?,
    );

Map<String, dynamic> _$DeviceSettingsModelToJson(
  _DeviceSettingsModel instance,
) => <String, dynamic>{
  'entity_id': instance.entityId,
  'kind': instance.kind,
  'current_sensor_id': instance.currentSensorId,
  'power_sensor_id': instance.powerSensorId,
  'energy_sensor_id': instance.energySensorId,
};
