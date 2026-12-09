import 'package:hive_ce/hive.dart';

import '../../../connection/data/models/server_config_model.dart';
import '../../../dashboard/data/models/dashboard_card_model.dart';
import '../../../dashboard/data/models/room_model.dart';
import '../../../devices/data/models/device_settings_model.dart';
import '../../../home_widgets/data/models/widget_config_model.dart';
import '../../domain/entities/home_snapshot.dart';

abstract class HomeShareLocalDataSource {
  /// This phone's home; null when not connected.
  Future<HomeSnapshot?> read();

  /// Replaces this phone's rooms, cards, device settings and widgets with
  /// the shared home's. The connection itself is saved by connecting.
  Future<void> apply(HomeSnapshot home);
}

class HomeShareLocalDataSourceImpl implements HomeShareLocalDataSource {
  Future<Box<T>> _box<T>(String name) async =>
      Hive.isBoxOpen(name) ? Hive.box<T>(name) : Hive.openBox<T>(name);

  @override
  Future<HomeSnapshot?> read() async {
    final config = (await _box<ServerConfigModel>(
      ServerConfigModel.hiveKey,
    )).get(ServerConfigModel.singletonKey);
    if (config == null) return null;
    return HomeSnapshot(
      config: config,
      rooms: (await _box<RoomModel>(RoomModel.hiveKey)).values.toList(),
      cards: (await _box<DashboardCardModel>(
        DashboardCardModel.hiveKey,
      )).values.toList(),
      settings: (await _box<DeviceSettingsModel>(
        DeviceSettingsModel.hiveKey,
      )).values.toList(),
      widgets: (await _box<WidgetConfigModel>(
        WidgetConfigModel.hiveKey,
      )).get(WidgetConfigModel.singletonKey),
    );
  }

  @override
  Future<void> apply(HomeSnapshot home) async {
    final rooms = await _box<RoomModel>(RoomModel.hiveKey);
    await rooms.clear();
    await rooms.putAll({for (final r in home.rooms) r.id: r});
    final cards = await _box<DashboardCardModel>(DashboardCardModel.hiveKey);
    await cards.clear();
    await cards.putAll({for (final c in home.cards) c.id: c});
    final settings = await _box<DeviceSettingsModel>(
      DeviceSettingsModel.hiveKey,
    );
    await settings.clear();
    await settings.putAll({for (final s in home.settings) s.entityId: s});
    if (home.widgets case final widgets?) {
      await (await _box<WidgetConfigModel>(
        WidgetConfigModel.hiveKey,
      )).put(WidgetConfigModel.singletonKey, widgets);
    }
  }
}
