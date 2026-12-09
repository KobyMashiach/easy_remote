import '../../../../core/backend/active_backend.dart';
import '../../domain/entities/timer_rule.dart';
import 'timers_remote_data_source.dart';

/// Timers on Home Assistant, or on Tuya's cloud for Smart Life alone.
class BackendTimersRemoteDataSource implements TimersRemoteDataSource {
  final TimersRemoteDataSource homeAssistant;
  final TimersRemoteDataSource tuya;

  BackendTimersRemoteDataSource({
    required this.homeAssistant,
    required this.tuya,
  });

  TimersRemoteDataSource get _active =>
      ActiveBackend.isTuya ? tuya : homeAssistant;

  @override
  Future<List<TimerRule>> getAll() => _active.getAll();

  @override
  Future<void> save(TimerRule rule, {String? deviceName}) =>
      _active.save(rule, deviceName: deviceName);

  @override
  Future<void> delete(String id) => _active.delete(id);

  @override
  Future<void> setEnabled(String id, bool enabled) =>
      _active.setEnabled(id, enabled);
}
