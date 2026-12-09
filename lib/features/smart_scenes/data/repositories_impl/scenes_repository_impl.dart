import '../../domain/entities/smart_scene.dart';
import '../../domain/repositories/scenes_repository.dart';
import '../datasources/scenes_remote_data_source.dart';

class ScenesRepositoryImpl implements ScenesRepository {
  final ScenesRemoteDataSource remoteDataSource;

  ScenesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SmartScene>> getScenes() async {
    final scenes = await remoteDataSource.getAll();
    return scenes..sort((a, b) => a.name.compareTo(b.name));
  }

  @override
  Future<void> saveScene(SmartScene scene) => remoteDataSource.save(scene);

  @override
  Future<void> deleteScene(String id) => remoteDataSource.delete(id);

  @override
  Future<void> setSceneEnabled(String id, bool enabled) =>
      remoteDataSource.setEnabled(id, enabled);

  @override
  Future<void> runScene(String id) => remoteDataSource.run(id);
}
