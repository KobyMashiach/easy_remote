import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'device_settings_model.freezed.dart';
part 'device_settings_model.g.dart';

/// What the user told the app about a device that Home Assistant does not
/// say: that a `switch` is a boiler, which sensors measure its draw.
@freezed
@HiveType(typeId: 4)
sealed class DeviceSettingsModel with _$DeviceSettingsModel {
  static const hiveKey = 'deviceSettingsBox';

  const factory DeviceSettingsModel({
    @HiveField(0) @JsonKey(name: 'entity_id') required String entityId,
    @HiveField(1) @JsonKey(name: 'kind') String? kind,
    @HiveField(2) @JsonKey(name: 'current_sensor_id') String? currentSensorId,
    @HiveField(3) @JsonKey(name: 'power_sensor_id') String? powerSensorId,
    @HiveField(4) @JsonKey(name: 'energy_sensor_id') String? energySensorId,
  }) = _DeviceSettingsModel;

  factory DeviceSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceSettingsModelFromJson(json);
}
