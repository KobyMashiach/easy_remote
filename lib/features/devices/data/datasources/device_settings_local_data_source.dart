import 'package:hive_ce/hive.dart';

import '../models/device_settings_model.dart';

abstract class DeviceSettingsLocalDataSource {
  Future<Map<String, DeviceSettingsModel>> getAll();
  Future<void> save(DeviceSettingsModel settings);
}

class DeviceSettingsLocalDataSourceImpl
    implements DeviceSettingsLocalDataSource {
  Future<Box<DeviceSettingsModel>> get _box =>
      Hive.openBox<DeviceSettingsModel>(DeviceSettingsModel.hiveKey);

  @override
  Future<Map<String, DeviceSettingsModel>> getAll() async => {
    for (final s in (await _box).values) s.entityId: s,
  };

  @override
  Future<void> save(DeviceSettingsModel settings) async =>
      (await _box).put(settings.entityId, settings);
}
