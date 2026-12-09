import '../entities/smart_scene.dart';
import '../repositories/scenes_repository.dart';

class DeleteSceneUseCase {
  final ScenesRepository repository;
  DeleteSceneUseCase(this.repository);

  Future<void> call(SmartScene scene) => repository.deleteScene(scene.id);
}
