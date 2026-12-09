import '../entities/timer_rule.dart';
import '../repositories/timers_repository.dart';

class SaveTimerUseCase {
  final TimersRepository repository;
  SaveTimerUseCase(this.repository);

  Future<void> call(TimerRule rule, {String? deviceName}) =>
      repository.saveTimer(rule, deviceName: deviceName);
}
