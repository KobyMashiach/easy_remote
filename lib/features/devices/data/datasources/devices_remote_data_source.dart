import '../../../../core/errors/app_exception.dart';
import '../../../../core/home_assistant/auto_off_automation.dart';
import '../../../../core/home_assistant/automation_api.dart';
import '../../../../core/network/ha_websocket_client.dart';
import '../../../../core/network/http_calls.dart';
import '../../domain/entities/ha_entity.dart';
import '../../domain/entities/state_period.dart';

abstract class DevicesRemoteDataSource {
  Stream<HaEntity> get changes;
  Stream<void> get onReady;
  Future<List<HaEntity>> getStates();
  Future<void> callService(
    String domain,
    String service, {
    required String? entityId,
    Map<String, dynamic>? data,
  });
  Future<List<StatePeriod>> getHistory(String entityId, DateTime since);
  Future<dynamic> sendCommand(Map<String, dynamic> command);

  /// The running "turn off after" timer of a device, if any.
  Future<AutoOffState?> getAutoOff(String entityId);

  /// Turns the device on, and off again after [duration], on the server or
  /// the device itself, so it happens with the phone off too.
  Future<AutoOffState> startAutoOff(String entityId, Duration duration);

  Future<void> cancelAutoOff(String entityId, {required bool turnOff});
}

class DevicesRemoteDataSourceImpl implements DevicesRemoteDataSource {
  final HaWebSocketClient webSocket;
  final HttpCalls http;
  final AutomationApi automations;

  DevicesRemoteDataSourceImpl({
    required this.webSocket,
    required this.http,
    required this.automations,
  });

  @override
  Stream<HaEntity> get changes => webSocket.stateChanges.map((data) {
    final next = data['new_state'];
    if (next is Map<String, dynamic>) return HaEntity.fromJson(next);
    return HaEntity(entityId: '${data['entity_id']}', state: 'unavailable');
  });

  @override
  Stream<void> get onReady => webSocket.onReady;

  @override
  Future<List<HaEntity>> getStates() async {
    if (webSocket.isConnected) {
      final states = await webSocket.getStates();
      return states.map(HaEntity.fromJson).toList();
    }
    final response = await http.get('/api/states');
    final data = response?.data;
    if (data is! List) throw const AppException(AppErrorType.invalidResponse);
    return data
        .whereType<Map<String, dynamic>>()
        .map(HaEntity.fromJson)
        .toList();
  }

  @override
  Future<void> callService(
    String domain,
    String service, {
    required String? entityId,
    Map<String, dynamic>? data,
  }) async {
    if (webSocket.isConnected) {
      await webSocket.callService(
        domain,
        service,
        data: data,
        target: entityId == null ? null : {'entity_id': entityId},
      );
      return;
    }
    await http.post(
      '/api/services/$domain/$service',
      data: {'entity_id': ?entityId, ...?data},
    );
  }

  @override
  Future<List<StatePeriod>> getHistory(String entityId, DateTime since) async {
    final start = Uri.encodeComponent(since.toUtc().toIso8601String());
    final response = await http.get(
      '/api/history/period/$start'
      '?filter_entity_id=$entityId&minimal_response&no_attributes',
    );
    final series = response?.data;
    if (series is! List || series.isEmpty || series.first is! List) {
      return const [];
    }
    final points = [
      for (final p in (series.first as List).whereType<Map>())
        if (DateTime.tryParse('${p['last_changed']}') case final at?)
          (state: '${p['state']}', at: at.toLocal()),
    ];
    final now = DateTime.now();
    return [
      for (var i = 0; i < points.length; i++)
        StatePeriod(
          state: points[i].state,
          start: points[i].at.isBefore(since) ? since : points[i].at,
          end: i + 1 < points.length ? points[i + 1].at : now,
        ),
    ];
  }

  @override
  Future<dynamic> sendCommand(Map<String, dynamic> command) =>
      webSocket.send(command);

  @override
  Future<AutoOffState?> getAutoOff(String entityId) async {
    final config = await automations.get(AutoOffAutomation.idFor(entityId));
    if (config == null) return null;
    final state = AutoOffState.fromPayload(AutomationApi.payloadOf(config));
    if (state == null || !state.endsAt.isAfter(DateTime.now())) return null;
    return state;
  }

  @override
  Future<AutoOffState> startAutoOff(String entityId, Duration duration) async {
    await callService('homeassistant', 'turn_on', entityId: entityId);
    final now = DateTime.now();
    await automations.save(
      AutoOffAutomation.build(entityId: entityId, now: now, duration: duration),
    );
    return AutoOffState(endsAt: now.add(duration), duration: duration);
  }

  @override
  Future<void> cancelAutoOff(String entityId, {required bool turnOff}) async {
    if (turnOff) {
      await callService('homeassistant', 'turn_off', entityId: entityId);
    }
    await automations.delete(AutoOffAutomation.idFor(entityId));
  }
}
