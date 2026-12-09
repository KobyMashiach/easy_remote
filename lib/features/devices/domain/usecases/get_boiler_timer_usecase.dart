import '../../../../core/home_assistant/auto_off_automation.dart';
import '../repositories/devices_repository.dart';

class GetBoilerTimerUseCase {
  final DevicesRepository repository;
  GetBoilerTimerUseCase(this.repository);

  Future<AutoOffState?> call(String entityId) =>
      repository.getAutoOff(entityId);
}
