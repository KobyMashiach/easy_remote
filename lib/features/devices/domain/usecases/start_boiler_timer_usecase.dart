import '../../../../core/home_assistant/auto_off_automation.dart';
import '../repositories/devices_repository.dart';

class StartBoilerTimerUseCase {
  final DevicesRepository repository;
  StartBoilerTimerUseCase(this.repository);

  Future<AutoOffState> call(String entityId, Duration duration) =>
      repository.startAutoOff(entityId, duration);
}
