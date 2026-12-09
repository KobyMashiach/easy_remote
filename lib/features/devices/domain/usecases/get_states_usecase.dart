import '../entities/ha_entity.dart';
import '../repositories/devices_repository.dart';

class GetStatesUseCase {
  final DevicesRepository repository;
  GetStatesUseCase(this.repository);

  Future<List<HaEntity>> call() => repository.getStates();
}
