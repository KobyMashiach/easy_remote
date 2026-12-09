import '../entities/timer_program.dart';
import '../repositories/timer_programs_repository.dart';

class SaveProgramUseCase {
  final TimerProgramsRepository repository;
  SaveProgramUseCase(this.repository);

  Future<TimerProgram> call(
    TimerProgram program, {
    Map<String, String> deviceNames = const {},
  }) => repository.save(program, deviceNames: deviceNames);
}
