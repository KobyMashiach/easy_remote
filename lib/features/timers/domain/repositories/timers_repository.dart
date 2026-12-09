import '../entities/timer_rule.dart';

abstract class TimersRepository {
  Future<List<TimerRule>> getTimers(String? entityId);
  Future<void> saveTimer(TimerRule rule, {String? deviceName});
  Future<void> deleteTimer(String id);
  Future<void> setTimerEnabled(String id, bool enabled);
}
