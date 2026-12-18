import 'package:flutter/foundation.dart';

import '../../../../core/home_widgets/home_widget_store.dart';
import '../../../devices/domain/entities/device_kind.dart';
import '../../../devices/domain/entities/ha_entity.dart';
import '../../../devices/domain/repositories/devices_repository.dart';
import '../../domain/entities/widget_shortcuts_entity.dart';
import '../../domain/repositories/home_widgets_repository.dart';
import '../datasources/widget_config_local_data_source.dart';
import '../datasources/widget_snapshot.dart';
import '../models/widget_config_model.dart';

class HomeWidgetsRepositoryImpl implements HomeWidgetsRepository {
  final WidgetConfigLocalDataSource localDataSource;
  final DevicesRepository devicesRepository;
  final HomeWidgetStore store;

  HomeWidgetsRepositoryImpl({
    required this.localDataSource,
    required this.devicesRepository,
    HomeWidgetStore? store,
  }) : store = store ?? HomeWidgetStore();

  @override
  Future<WidgetConfigModel> getConfig() => localDataSource.getConfig();

  @override
  Future<void> saveConfig(WidgetConfigModel config) =>
      localDataSource.saveConfig(config);

  @override
  Future<WidgetShortcutsEntity> getShortcuts() async => WidgetShortcutsEntity(
    tami4Configured: await store.hasTami4(),
    tvMac: await store.tvMac(),
  );

  @override
  Future<void> saveTami4Token(String? refreshToken) =>
      store.saveTami4(refreshToken);

  @override
  Future<void> saveTvMac(String? mac) => store.saveTv(mac);

  @override
  Future<void> sync(WidgetConfigModel config) async {
    final Map<String, HaEntity> entities;
    try {
      entities = {
        for (final e in await devicesRepository.getStates()) e.entityId: e,
      };
    } catch (e) {
      // Offline: leave what the widgets last showed rather than blanking it.
      debugPrint('HomeWidgets sync skipped: $e');
      return;
    }
    final settings = await devicesRepository.getSettings();
    DeviceKind kind(String id) => deviceKindOf(
      id,
      deviceClass: entities[id]?.attributes['device_class'] as String?,
      override: settings[id]?.kind,
    );

    await store.saveList([
      for (final id in config.listEntityIds.take(WidgetConfigModel.listMax))
        WidgetSnapshot.device(entities[id], id, kind(id)),
    ]);
    await store.saveGrid([
      for (final id in config.gridEntityIds.take(WidgetConfigModel.gridMax))
        WidgetSnapshot.device(entities[id], id, kind(id)),
    ]);
    final single = config.singleEntityId;
    if (single == null) {
      await store.saveBoiler(null);
    } else {
      final timer = await devicesRepository
          .getAutoOff(single)
          .catchError((_) => null);
      await store.saveBoiler(
        WidgetSnapshot.boiler(entities[single], single, timer, DateTime.now()),
      );
    }
    await store.refreshAll();
  }
}
