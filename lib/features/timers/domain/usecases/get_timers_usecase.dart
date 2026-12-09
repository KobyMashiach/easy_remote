import '../entities/timer_rule.dart';
import '../repositories/timers_repository.dart';

class GetTimersUseCase {
  final TimersRepository repository;
  GetTimersUseCase(this.repository);

  /// One device's timers; every device's when [entityId] is null.
  Future<List<TimerRule>> call(String? entityId) =>
      repository.getTimers(entityId);
}
