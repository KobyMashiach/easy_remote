import '../entities/smart_scene.dart';
import '../repositories/scenes_repository.dart';

class ToggleSceneUseCase {
  final ScenesRepository repository;
  ToggleSceneUseCase(this.repository);

  Future<void> call(SmartScene scene, bool enabled) =>
      repository.setSceneEnabled(scene.id, enabled);
}
