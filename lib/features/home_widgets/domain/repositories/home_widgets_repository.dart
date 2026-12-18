import '../../data/models/widget_config_model.dart';
import '../entities/widget_shortcuts_entity.dart';

abstract class HomeWidgetsRepository {
  Future<WidgetConfigModel> getConfig();
  Future<void> saveConfig(WidgetConfigModel config);

  /// Writes what the native widgets show and asks them to redraw.
  Future<void> sync(WidgetConfigModel config);

  /// The 1x1 quick buttons. They do not go through the home backend, so
  /// their settings live only in the widgets' own store.
  Future<WidgetShortcutsEntity> getShortcuts();

  /// Tami4 Edge refresh token; null removes it.
  Future<void> saveTami4Token(String? refreshToken);

  /// MAC address of the TV to wake; null removes it.
  Future<void> saveTvMac(String? mac);
}
