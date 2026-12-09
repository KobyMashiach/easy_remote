import '../entities/timer_program.dart';
import '../repositories/timer_programs_repository.dart';

class ToggleProgramUseCase {
  final TimerProgramsRepository repository;
  ToggleProgramUseCase(this.repository);

  Future<TimerProgram> call(TimerProgram program, bool enabled) =>
      repository.setEnabled(program, enabled);
}
