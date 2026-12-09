import 'package:easy_remote/core/tuya/tuya_models.dart';
import 'package:easy_remote/core/utils/clock_time.dart';
import 'package:easy_remote/features/devices/data/tuya/tuya_entity_mapper.dart';
import 'package:easy_remote/features/devices/data/tuya/tuya_rule_codec.dart';
import 'package:easy_remote/features/smart_scenes/domain/entities/smart_scene.dart';
import 'package:easy_remote/features/timers/domain/entities/timer_rule.dart';
import 'package:flutter_test/flutter_test.dart';

class _Lookup implements TuyaEntityLookup {
  final TuyaMapped ac;
  _Lookup(this.ac);

  @override
  TuyaMapped? byEntity(String entityId) => entityId == ac.entity.entityId ? ac : null;

  @override
  TuyaMapped? byDeviceCode(String deviceId, String code) =>
      deviceId == ac.binding.deviceId && code == 'keyId' ? ac : null;

  @override
  TuyaSpec specOf(String deviceId) => TuyaSpec.empty;
}

void main() {
  // Heat (mode 1), 28°, fan auto, currently off.
  final ac = TuyaEntityMapper.mapAirConditioner(
    const TuyaIrAc(
      remoteId: 'bfe6f04c9fb2841d83age5',
      hubId: 'hub',
      name: 'מזגן חדר',
      state: {'power': 0, 'mode': 1, 'temp': 28, 'wind': 0},
    ),
    online: true,
  );
  final codec = TuyaRuleCodec(_Lookup(ac), 'Asia/Jerusalem');
  final id = ac.entity.entityId;

  test('reads the Smart Life rules the way Smart Life writes them', () {
    final actions = codec.decodeActions([
      {
        'action_executor': 'ir_issue_vii',
        'entity_id': 'bfe6f04c9fb2841d83age5',
        'executor_property': {'function_code': 'keyId', 'function_value': 'M1_T28_S0'},
      },
    ])!;
    expect(actions.single.type, SceneActionType.setClimate);
    expect(actions.single.hvacMode, 'heat');
    expect(actions.single.temperature, 28);
    expect(actions.single.fanMode, 'auto');

    final off = codec.decodeActions([
      {
        'action_executor': 'ir_issue_vii',
        'entity_id': 'bfe6f04c9fb2841d83age5',
        'executor_property': {'function_code': 'keyId', 'function_value': 'power_off'},
      },
    ])!;
    expect(off.single.type, SceneActionType.turnOff);
  });

  test('an on/off timer presses the AC keys, keeping its last mode', () {
    final rules = codec.timerRules(
      TimerRule(
        id: 'easyremote_timer_abc',
        entityId: id,
        mode: TimerMode.window,
        start: ClockTime.tryParse('07:00'),
        end: ClockTime.tryParse('08:30'),
      ),
      deviceName: 'מזגן חדר',
    );
    expect(rules, hasLength(2));
    Map<String, Object?> action(Map<String, Object?> r) => (r['actions']! as List).single as Map<String, Object?>;
    expect(action(rules[0])['action_executor'], 'ir_issue_vii');
    expect((action(rules[0])['executor_property']! as Map)['function_value'], 'M1_T28_S0');
    expect((action(rules[1])['executor_property']! as Map)['function_value'], 'power_off');

    final decoded = codec.decodeTimers([
      for (final (i, r) in rules.indexed) {...r, 'id': 'r$i'},
    ]);
    expect(decoded.single.rule.entityId, id);
    expect(decoded.single.rule.mode, TimerMode.window);
  });

  test('a scene sets the AC mode, temperature and fan in one key', () {
    final actions = codec.actionsFor(
      SceneAction(entityId: id, type: SceneActionType.setClimate, hvacMode: 'cool', temperature: 23, fanMode: 'high'),
    );
    expect((actions.single['executor_property']! as Map)['function_value'], 'M0_T23_S3');
  });
}
