import '../entities/timer_program.dart';
import '../repositories/timer_programs_repository.dart';

class DeleteProgramUseCase {
  final TimerProgramsRepository repository;
  DeleteProgramUseCase(this.repository);

  Future<void> call(TimerProgram program) => repository.delete(program);
}
