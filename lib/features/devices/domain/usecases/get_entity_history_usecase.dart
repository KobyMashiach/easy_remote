import '../entities/state_period.dart';
import '../repositories/devices_repository.dart';

class GetEntityHistoryUseCase {
  final DevicesRepository repository;
  GetEntityHistoryUseCase(this.repository);

  Future<List<StatePeriod>> call(String entityId) =>
      repository.getHistory(entityId);
}
