import '../../../connection/data/models/server_config_model.dart';
import '../../../dashboard/data/models/dashboard_card_model.dart';
import '../../../dashboard/data/models/room_model.dart';
import '../../../devices/data/models/device_settings_model.dart';
import '../../../home_widgets/data/models/widget_config_model.dart';

/// Everything that makes a home look and work the same on another phone:
/// the connection, the rooms and their cards, how each device is shown,
/// and what the home-screen widgets show. Scenes and timers live on the
/// server (or Tuya's cloud) and are shared by the connection itself.
class HomeSnapshot {
  final ServerConfigModel config;
  final List<RoomModel> rooms;
  final List<DashboardCardModel> cards;
  final List<DeviceSettingsModel> settings;
  final WidgetConfigModel? widgets;

  const HomeSnapshot({
    required this.config,
    this.rooms = const [],
    this.cards = const [],
    this.settings = const [],
    this.widgets,
  });
}
