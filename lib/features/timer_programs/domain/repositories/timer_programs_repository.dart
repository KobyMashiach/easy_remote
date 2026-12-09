import '../entities/timer_program.dart';

abstract class TimerProgramsRepository {
  Future<List<TimerProgram>> getAll();

  /// Saves [program] and replaces its timers; returns it with their ids.
  /// [deviceNames] name the timers (Smart Life shows them).
  Future<TimerProgram> save(
    TimerProgram program, {
    Map<String, String> deviceNames = const {},
  });
  Future<void> delete(TimerProgram program);
  Future<TimerProgram> setEnabled(TimerProgram program, bool enabled);
}
