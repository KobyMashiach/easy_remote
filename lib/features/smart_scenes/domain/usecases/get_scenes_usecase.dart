import '../entities/smart_scene.dart';
import '../repositories/scenes_repository.dart';

class GetScenesUseCase {
  final ScenesRepository repository;
  GetScenesUseCase(this.repository);

  Future<List<SmartScene>> call() => repository.getScenes();
}
