import 'package:flutter/foundation.dart';

import '../../../../core/home_assistant/automation_api.dart';
import '../../domain/entities/timer_rule.dart';
import 'timer_automation_codec.dart';

abstract class TimersRemoteDataSource {
  Future<List<TimerRule>> getAll();
  Future<void> save(TimerRule rule, {String? deviceName});
  Future<void> delete(String id);
  Future<void> setEnabled(String id, bool enabled);
}

class TimersRemoteDataSourceImpl implements TimersRemoteDataSource {
  final AutomationApi automations;

  TimersRemoteDataSourceImpl(this.automations);

  /// Config id → automation entity id, from the last listing.
  final Map<String, String> _entityIds = {};

  @override
  Future<List<TimerRule>> getAll() async {
    final owned = await automations.listOwned(kind: TimerAutomationCodec.kind);
    final now = DateTime.now();
    final configs = await Future.wait(owned.map((a) => automations.get(a.id)));
    final rules = <TimerRule>[];
    for (var i = 0; i < owned.length; i++) {
      _entityIds[owned[i].id] = owned[i].entityId;
      final config = configs[i];
      if (config == null) continue;
      final rule = TimerAutomationCodec.decode(
        config,
        enabled: owned[i].enabled,
      );
      if (rule == null) continue;
      // A one-time rule that has fired for good is removed from the server
      // rather than left behind as a dead automation.
      if (rule.isExpired(now)) {
        try {
          await automations.delete(rule.id);
        } catch (e) {
          debugPrint('Timers: cleanup of ${rule.id} failed: $e');
        }
        continue;
      }
      rules.add(rule);
    }
    return rules;
  }

  @override
  Future<void> save(TimerRule rule, {String? deviceName}) => automations.save(
    TimerAutomationCodec.encode(rule, deviceName: deviceName),
  );

  @override
  Future<void> delete(String id) async {
    await automations.delete(id);
    _entityIds.remove(id);
  }

  @override
  Future<void> setEnabled(String id, bool enabled) async {
    final entityId = _entityIds[id];
    if (entityId == null) return;
    await automations.setEnabled(entityId, enabled);
  }
}
