import '../../../../core/home_assistant/auto_off_automation.dart';
import '../../../../core/home_widgets/home_widget_store.dart';
import '../../domain/entities/ha_entity.dart';
import '../../domain/entities/state_period.dart';
import '../../domain/repositories/devices_repository.dart';
import '../datasources/device_settings_local_data_source.dart';
import '../datasources/devices_remote_data_source.dart';
import '../models/device_settings_model.dart';

class DevicesRepositoryImpl implements DevicesRepository {
  final DevicesRemoteDataSource remoteDataSource;
  final DeviceSettingsLocalDataSource localDataSource;

  DevicesRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Stream<HaEntity> get changes => remoteDataSource.changes;

  @override
  Stream<void> get onReady => remoteDataSource.onReady;

  @override
  Future<List<HaEntity>> getStates() => remoteDataSource.getStates();

  @override
  Future<void> callService(
    String domain,
    String service, {
    required String? entityId,
    Map<String, dynamic>? data,
  }) => remoteDataSource.callService(
    domain,
    service,
    entityId: entityId,
    data: data,
  );

  @override
  Future<List<StatePeriod>> getHistory(
    String entityId, {
    Duration window = const Duration(hours: 24),
  }) => remoteDataSource.getHistory(entityId, DateTime.now().subtract(window));

  @override
  Future<AutoOffState?> getAutoOff(String entityId) =>
      remoteDataSource.getAutoOff(entityId);

  @override
  Future<AutoOffState> startAutoOff(String entityId, Duration duration) async {
    final state = await remoteDataSource.startAutoOff(entityId, duration);
    await HomeWidgetStore().refresh(HomeWidgetStore.boilerWidget);
    return state;
  }

  @override
  Future<void> cancelAutoOff(String entityId, {bool turnOff = true}) =>
      remoteDataSource.cancelAutoOff(entityId, turnOff: turnOff);

  @override
  Future<Map<String, DeviceSettingsModel>> getSettings() =>
      localDataSource.getAll();

  @override
  Future<void> saveSettings(DeviceSettingsModel settings) =>
      localDataSource.save(settings);

  @override
  Future<void> permitZigbeeJoin({int seconds = 240}) async {
    await remoteDataSource.callService(
      'mqtt',
      'publish',
      entityId: null,
      data: {
        'topic': 'zigbee2mqtt/bridge/request/permit_join',
        'payload': '{"time": $seconds}',
      },
    );
  }

  @override
  Future<void> commissionMatter(String code) async {
    await remoteDataSource.sendCommand({
      'type': 'matter/commission',
      'code': code.trim(),
      'network_only': true,
    });
  }
}
