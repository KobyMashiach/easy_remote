import '../entities/timer_rule.dart';
import '../repositories/timers_repository.dart';

class ToggleTimerUseCase {
  final TimersRepository repository;
  ToggleTimerUseCase(this.repository);

  Future<void> call(TimerRule rule, bool enabled) =>
      repository.setTimerEnabled(rule.id, enabled);
}
