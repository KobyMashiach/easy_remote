import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/tuya/tuya_home.dart';
import '../../../../core/utils/local_time_zone.dart';
import '../../../devices/data/datasources/tuya_devices_remote_data_source.dart';
import '../../../devices/data/tuya/tuya_rule_codec.dart';
import '../../domain/entities/smart_scene.dart';
import 'scenes_remote_data_source.dart';

/// Scenes as Tuya linkage rules: the same list the Smart Life app shows, so
/// scenes made there appear here and the other way round.
class TuyaScenesRemoteDataSource implements ScenesRemoteDataSource {
  final TuyaHome home;
  final TuyaDevicesRemoteDataSource devices;
  final Future<String> Function() timeZone;

  TuyaScenesRemoteDataSource({
    required this.home,
    required this.devices,
    Future<String> Function()? timeZone,
  }) : timeZone = timeZone ?? localTimeZone;

  /// Rule ids this app knows of; a new scene's id is the app's own until
  /// Tuya gives it one.
  final Set<String> _known = {};

  Future<TuyaRuleCodec> _codec() async {
    await devices.ensureMapped();
    return TuyaRuleCodec(devices, await timeZone());
  }

  @override
  Future<List<SmartScene>> getAll() async {
    final codec = await _codec();
    final rules = await home.listRules();
    _logUnknownActions(rules);
    final scenes = [
      for (final r in rules)
        if (!TuyaRuleCodec.isTimerRule(r)) codec.decodeScene(r),
    ];
    _known
      ..clear()
      ..addAll(scenes.map((s) => s.id));
    return scenes;
  }

  /// Actions this app can't encode yet (an IR air conditioner's, made in
  /// Smart Life), printed whole: Tuya does not document their format.
  void _logUnknownActions(List<Map<String, dynamic>> rules) {
    final irAcs = {
      ...home.airConditioners.keys,
      for (final d in home.devices.values)
        if (d.isIrAirConditioner) d.id,
    };
    for (final r in rules) {
      for (final a in (r['actions'] as List? ?? const []).whereType<Map>()) {
        final executor = a['action_executor'];
        if (irAcs.contains(a['entity_id']) ||
            (executor != 'device_issue' && executor != 'delay')) {
          debugPrint('TuyaRule action "${r['name']}": ${jsonEncode(a)}');
        }
      }
    }
  }

  @override
  Future<void> save(SmartScene scene) async {
    final rule = (await _codec()).sceneRule(scene);
    if ((rule['actions'] as List).isEmpty) {
      throw const AppException(AppErrorType.notSupported, message: 'empty');
    }
    if (_known.contains(scene.id)) {
      await home.updateRule(scene.id, rule);
    } else {
      _known.add(await home.createRule(rule));
    }
  }

  @override
  Future<void> delete(String id) async {
    await home.deleteRules([id]);
    _known.remove(id);
  }

  @override
  Future<void> setEnabled(String id, bool enabled) =>
      home.setRulesEnabled([id], enabled);

  @override
  Future<void> run(String id) => home.triggerRule(id);
}
