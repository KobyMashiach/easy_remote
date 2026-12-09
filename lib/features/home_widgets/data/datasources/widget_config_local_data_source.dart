import 'package:hive_ce/hive.dart';

import '../models/widget_config_model.dart';

abstract class WidgetConfigLocalDataSource {
  Future<WidgetConfigModel> getConfig();
  Future<void> saveConfig(WidgetConfigModel config);
}

class WidgetConfigLocalDataSourceImpl implements WidgetConfigLocalDataSource {
  Future<Box<WidgetConfigModel>> get _box =>
      Hive.openBox<WidgetConfigModel>(WidgetConfigModel.hiveKey);

  @override
  Future<WidgetConfigModel> getConfig() async =>
      (await _box).get(WidgetConfigModel.singletonKey) ??
      const WidgetConfigModel();

  @override
  Future<void> saveConfig(WidgetConfigModel config) async =>
      (await _box).put(WidgetConfigModel.singletonKey, config);
}
