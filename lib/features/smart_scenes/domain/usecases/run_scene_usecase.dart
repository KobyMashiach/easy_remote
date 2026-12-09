import '../entities/smart_scene.dart';
import '../repositories/scenes_repository.dart';

class RunSceneUseCase {
  final ScenesRepository repository;
  RunSceneUseCase(this.repository);

  Future<void> call(SmartScene scene) => repository.runScene(scene.id);
}
