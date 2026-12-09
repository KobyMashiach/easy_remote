import '../../data/models/widget_config_model.dart';

abstract class HomeWidgetsRepository {
  Future<WidgetConfigModel> getConfig();
  Future<void> saveConfig(WidgetConfigModel config);

  /// Writes what the native widgets show and asks them to redraw.
  Future<void> sync(WidgetConfigModel config);
}
