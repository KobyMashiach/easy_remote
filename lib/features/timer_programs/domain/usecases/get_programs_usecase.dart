import '../entities/timer_program.dart';
import '../repositories/timer_programs_repository.dart';

class GetProgramsUseCase {
  final TimerProgramsRepository repository;
  GetProgramsUseCase(this.repository);

  Future<List<TimerProgram>> call() => repository.getAll();
}
