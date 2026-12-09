import '../entities/smart_scene.dart';

abstract class ScenesRepository {
  Future<List<SmartScene>> getScenes();
  Future<void> saveScene(SmartScene scene);
  Future<void> deleteScene(String id);
  Future<void> setSceneEnabled(String id, bool enabled);
  Future<void> runScene(String id);
}
