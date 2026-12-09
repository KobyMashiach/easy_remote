import '../repositories/devices_repository.dart';

class CancelBoilerTimerUseCase {
  final DevicesRepository repository;
  CancelBoilerTimerUseCase(this.repository);

  Future<void> call(String entityId, {bool turnOff = true}) =>
      repository.cancelAutoOff(entityId, turnOff: turnOff);
}
