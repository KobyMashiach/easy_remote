import '../../../../core/home_assistant/auto_off_automation.dart';
import '../../data/models/device_settings_model.dart';
import '../entities/ha_entity.dart';
import '../entities/state_period.dart';

abstract class DevicesRepository {
  /// Every state change pushed by the server.
  Stream<HaEntity> get changes;

  /// Fires after each (re)connection — the moment to refetch all states.
  Stream<void> get onReady;

  Future<List<HaEntity>> getStates();

  Future<void> callService(
    String domain,
    String service, {
    required String? entityId,
    Map<String, dynamic>? data,
  });

  Future<List<StatePeriod>> getHistory(String entityId, {Duration window});

  Future<AutoOffState?> getAutoOff(String entityId);

  /// Turns the device on and saves a server-side automation that turns it
  /// off after [duration].
  Future<AutoOffState> startAutoOff(String entityId, Duration duration);

  Future<void> cancelAutoOff(String entityId, {bool turnOff = true});

  Future<Map<String, DeviceSettingsModel>> getSettings();

  Future<void> saveSettings(DeviceSettingsModel settings);

  /// Opens zigbee2mqtt for joining for [seconds].
  Future<void> permitZigbeeJoin({int seconds = 240});

  Future<void> commissionMatter(String code);
}
