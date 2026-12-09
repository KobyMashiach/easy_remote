import 'package:hive_ce/hive.dart';

import '../../features/connection/data/models/server_config_model.dart';
import '../../features/dashboard/data/models/dashboard_card_model.dart';
import '../../features/dashboard/data/models/room_model.dart';
import '../../features/devices/data/models/device_settings_model.dart';
import '../../features/energy/data/datasources/energy_prefs_local_data_source.dart';
import '../../features/home_widgets/data/models/widget_config_model.dart';

class AdaptersController {
  static Future<void> registerAdapters() async {
    await registerModel(
      ServerConfigModelAdapter(),
      boxName: ServerConfigModel.hiveKey,
    );
    await registerModel(RoomModelAdapter(), boxName: RoomModel.hiveKey);
    await registerModel(
      DashboardCardModelAdapter(),
      boxName: DashboardCardModel.hiveKey,
    );
    await registerModel(
      DeviceSettingsModelAdapter(),
      boxName: DeviceSettingsModel.hiveKey,
    );
    await registerModel(
      WidgetConfigModelAdapter(),
      boxName: WidgetConfigModel.hiveKey,
    );
    if (!Hive.isBoxOpen(HiveEnergyPrefsLocalDataSource.boxName)) {
      await Hive.openBox<dynamic>(HiveEnergyPrefsLocalDataSource.boxName);
    }
  }

  static Future<void> registerModel<T>(
    TypeAdapter<T> adapter, {
    String? boxName,
  }) async {
    if (!Hive.isAdapterRegistered(adapter.typeId)) {
      Hive.registerAdapter(adapter);
    }
    if (boxName != null && !Hive.isBoxOpen(boxName)) {
      await Hive.openBox<T>(boxName);
    }
  }
}
