import '../entities/smart_scene.dart';
import '../repositories/scenes_repository.dart';

class SaveSceneUseCase {
  final ScenesRepository repository;
  SaveSceneUseCase(this.repository);

  Future<void> call(SmartScene scene) => repository.saveScene(scene);
}
