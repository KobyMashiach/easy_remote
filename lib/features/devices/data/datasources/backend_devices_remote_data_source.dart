import 'dart:async';

import '../../../../core/backend/active_backend.dart';
import '../../../../core/home_assistant/auto_off_automation.dart';
import '../../domain/entities/ha_entity.dart';
import '../../domain/entities/state_period.dart';
import 'devices_remote_data_source.dart';

/// Sends each call to the backend in use: Home Assistant, or Smart Life
/// through Tuya's cloud. Only the active one produces state changes.
class BackendDevicesRemoteDataSource implements DevicesRemoteDataSource {
  final DevicesRemoteDataSource homeAssistant;
  final DevicesRemoteDataSource tuya;

  BackendDevicesRemoteDataSource({
    required this.homeAssistant,
    required this.tuya,
  });

  DevicesRemoteDataSource get _active =>
      ActiveBackend.isTuya ? tuya : homeAssistant;

  static Stream<T> _merge<T>(Stream<T> a, Stream<T> b) {
    final subs = <StreamSubscription<T>>[];
    late final StreamController<T> controller;
    controller = StreamController<T>.broadcast(
      onListen: () =>
          subs.addAll([a.listen(controller.add), b.listen(controller.add)]),
      onCancel: () async {
        for (final s in subs) {
          await s.cancel();
        }
        subs.clear();
      },
    );
    return controller.stream;
  }

  @override
  late final Stream<HaEntity> changes = _merge(
    homeAssistant.changes,
    tuya.changes,
  );

  @override
  late final Stream<void> onReady = _merge(homeAssistant.onReady, tuya.onReady);

  @override
  Future<List<HaEntity>> getStates() => _active.getStates();

  @override
  Future<void> callService(
    String domain,
    String service, {
    required String? entityId,
    Map<String, dynamic>? data,
  }) => _active.callService(domain, service, entityId: entityId, data: data);

  @override
  Future<List<StatePeriod>> getHistory(String entityId, DateTime since) =>
      _active.getHistory(entityId, since);

  @override
  Future<dynamic> sendCommand(Map<String, dynamic> command) =>
      _active.sendCommand(command);

  @override
  Future<AutoOffState?> getAutoOff(String entityId) =>
      _active.getAutoOff(entityId);

  @override
  Future<AutoOffState> startAutoOff(String entityId, Duration duration) =>
      _active.startAutoOff(entityId, duration);

  @override
  Future<void> cancelAutoOff(String entityId, {required bool turnOff}) =>
      _active.cancelAutoOff(entityId, turnOff: turnOff);
}
