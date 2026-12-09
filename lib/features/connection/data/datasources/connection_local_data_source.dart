import 'package:hive_ce/hive.dart';

import '../models/server_config_model.dart';

abstract class ConnectionLocalDataSource {
  Future<ServerConfigModel?> getConfig();
  Future<void> saveConfig(ServerConfigModel config);
  Future<void> clear();
}

class ConnectionLocalDataSourceImpl implements ConnectionLocalDataSource {
  Future<Box<ServerConfigModel>> get _box =>
      Hive.openBox<ServerConfigModel>(ServerConfigModel.hiveKey);

  @override
  Future<ServerConfigModel?> getConfig() async =>
      (await _box).get(ServerConfigModel.singletonKey);

  @override
  Future<void> saveConfig(ServerConfigModel config) async =>
      (await _box).put(ServerConfigModel.singletonKey, config);

  @override
  Future<void> clear() async => (await _box).clear();
}
