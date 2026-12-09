import '../../../../core/backend/active_backend.dart';
import '../../domain/entities/smart_scene.dart';
import 'scenes_remote_data_source.dart';

/// Scenes on Home Assistant, or on Tuya's cloud for Smart Life alone.
class BackendScenesRemoteDataSource implements ScenesRemoteDataSource {
  final ScenesRemoteDataSource homeAssistant;
  final ScenesRemoteDataSource tuya;

  BackendScenesRemoteDataSource({
    required this.homeAssistant,
    required this.tuya,
  });

  ScenesRemoteDataSource get _active =>
      ActiveBackend.isTuya ? tuya : homeAssistant;

  @override
  Future<List<SmartScene>> getAll() => _active.getAll();

  @override
  Future<void> save(SmartScene scene) => _active.save(scene);

  @override
  Future<void> delete(String id) => _active.delete(id);

  @override
  Future<void> setEnabled(String id, bool enabled) =>
      _active.setEnabled(id, enabled);

  @override
  Future<void> run(String id) => _active.run(id);
}
