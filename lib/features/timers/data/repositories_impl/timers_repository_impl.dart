import '../../domain/entities/timer_rule.dart';
import '../../domain/repositories/timers_repository.dart';
import '../datasources/timers_remote_data_source.dart';

class TimersRepositoryImpl implements TimersRepository {
  final TimersRemoteDataSource remoteDataSource;

  TimersRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<TimerRule>> getTimers(String? entityId) async {
    final all = await remoteDataSource.getAll();
    if (entityId == null) return all;
    return all.where((r) => r.entityId == entityId).toList();
  }

  @override
  Future<void> saveTimer(TimerRule rule, {String? deviceName}) =>
      remoteDataSource.save(rule, deviceName: deviceName);

  @override
  Future<void> deleteTimer(String id) => remoteDataSource.delete(id);

  @override
  Future<void> setTimerEnabled(String id, bool enabled) =>
      remoteDataSource.setEnabled(id, enabled);
}
