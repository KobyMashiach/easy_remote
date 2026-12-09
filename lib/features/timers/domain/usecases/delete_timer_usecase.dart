import '../entities/timer_rule.dart';
import '../repositories/timers_repository.dart';

class DeleteTimerUseCase {
  final TimersRepository repository;
  DeleteTimerUseCase(this.repository);

  Future<void> call(TimerRule rule) => repository.deleteTimer(rule.id);
}
