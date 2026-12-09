import '../../../../core/errors/app_exception.dart';
import '../../../../core/home_assistant/automation_api.dart';
import '../../domain/entities/smart_scene.dart';
import '../repositories_impl/scene_automation_codec.dart';

abstract class ScenesRemoteDataSource {
  Future<List<SmartScene>> getAll();
  Future<void> save(SmartScene scene);
  Future<void> delete(String id);
  Future<void> setEnabled(String id, bool enabled);
  Future<void> run(String id);
}

class ScenesRemoteDataSourceImpl implements ScenesRemoteDataSource {
  final AutomationApi automations;

  ScenesRemoteDataSourceImpl(this.automations);

  final Map<String, String> _entityIds = {};

  Future<List<OwnedAutomation>> _list() async {
    final owned = await automations.listOwned(kind: SceneAutomationCodec.kind);
    for (final a in owned) {
      _entityIds[a.id] = a.entityId;
    }
    return owned;
  }

  /// The automation entity of a scene; a scene saved moments ago may only
  /// now have one, so a miss lists again before giving up.
  Future<String> _entityIdOf(String id) async {
    if (_entityIds[id] case final known?) return known;
    await _list();
    return _entityIds[id] ??
        (throw AppException(AppErrorType.invalidResponse, message: id));
  }

  @override
  Future<List<SmartScene>> getAll() async {
    final owned = await _list();
    final configs = await Future.wait(owned.map((a) => automations.get(a.id)));
    return [
      for (var i = 0; i < owned.length; i++)
        if (configs[i] case final config?)
          ?SceneAutomationCodec.decode(config, enabled: owned[i].enabled),
    ];
  }

  @override
  Future<void> save(SmartScene scene) =>
      automations.save(SceneAutomationCodec.encode(scene));

  @override
  Future<void> delete(String id) async {
    await automations.delete(id);
    _entityIds.remove(id);
  }

  @override
  Future<void> setEnabled(String id, bool enabled) async =>
      automations.setEnabled(await _entityIdOf(id), enabled);

  @override
  Future<void> run(String id) async =>
      automations.trigger(await _entityIdOf(id));
}
