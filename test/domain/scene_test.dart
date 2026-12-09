import 'package:easy_remote/core/home_assistant/auto_off_automation.dart';
import 'package:easy_remote/core/utils/clock_time.dart';
import 'package:easy_remote/features/smart_scenes/data/repositories_impl/scene_automation_codec.dart';
import 'package:easy_remote/features/smart_scenes/domain/entities/smart_scene.dart';
import 'package:easy_remote/features/smart_scenes/domain/usecases/scene_action_capabilities.dart';
import 'package:flutter_test/flutter_test.dart';

import 'capabilities_test.dart' show electraAc;

void main() {
  test('morning scene encodes the spec example', () {
    const scene = SmartScene(
      id: 'easyremote_scene_m',
      name: 'בוקר',
      trigger: SceneTrigger(time: ClockTime(7, 0), weekdays: {7, 1, 2, 3, 4}),
      actions: [
        SceneAction(entityId: 'light.kitchen', type: SceneActionType.turnOn),
        SceneAction(
          entityId: 'climate.ac',
          type: SceneActionType.setClimate,
          hvacMode: 'heat',
          temperature: 24,
        ),
        SceneAction(
          entityId: 'switch.boiler',
          type: SceneActionType.onForDuration,
          durationMinutes: 60,
        ),
      ],
    );
    final config = SceneAutomationCodec.encode(scene);
    expect((config['triggers'] as List).single['at'], '07:00:00');
    final branches = (config['actions'] as List).single['parallel'] as List;
    expect(branches, hasLength(3));
    final climate = (branches[1]['sequence'] as List).single;
    expect(climate['action'], 'climate.set_temperature');
    expect(climate['data'], {'temperature': 24.0, 'hvac_mode': 'heat'});
    final boiler = branches[2]['sequence'] as List;
    expect(boiler.map((s) => s['action'] ?? 'delay'), [
      'homeassistant.turn_on',
      'delay',
      'homeassistant.turn_off',
    ]);

    final decoded = SceneAutomationCodec.decode(config)!;
    expect(decoded.name, 'בוקר');
    expect(decoded.trigger!.weekdays, {7, 1, 2, 3, 4});
    expect(decoded.actions[1].temperature, 24);
    expect(decoded.actions[2].durationMinutes, 60);
  });

  test('manual scene has no triggers', () {
    const scene = SmartScene(id: 'easyremote_scene_x', name: 'יציאה');
    expect(SceneAutomationCodec.encode(scene)['triggers'], isEmpty);
  });

  group('SceneActionCapabilities', () {
    final caps = SceneActionCapabilities(electraAc());

    test('drops an hvac mode the AC does not report and clamps temperature', () {
      final action = caps.sanitize(
        const SceneAction(
          entityId: 'climate.living_room_ac',
          type: SceneActionType.setClimate,
          hvacMode: 'heat_cool',
          temperature: 35,
          fanMode: 'turbo',
        ),
      )!;
      expect(action.hvacMode, isNull);
      expect(action.temperature, 30);
      expect(action.fanMode, isNull);
    });

    test('rejects action types the device cannot do', () {
      expect(caps.availableTypes, isNot(contains(SceneActionType.setLight)));
      expect(
        caps.sanitize(
          const SceneAction(
            entityId: 'climate.living_room_ac',
            type: SceneActionType.setLight,
            brightnessPct: 50,
          ),
        ),
        isNull,
      );
    });
  });

  test('auto-off automation matches the widget contract', () {
    final config = AutoOffAutomation.build(
      entityId: 'switch.boiler',
      now: DateTime(2026, 12, 8, 23, 30, 15),
      duration: const Duration(minutes: 60),
    );
    expect(config['id'], 'easyremote_autooff_switch_boiler');
    expect((config['triggers'] as List).single['at'], '00:30:15');
    expect(
      (config['conditions'] as List).single['value_template'],
      "{{ now().strftime('%Y-%m-%d') == '2026-12-09' }}",
    );
    final state = AutoOffState.fromPayload(
      (config['variables'] as Map)['easyremote'] as Map<String, dynamic>,
    )!;
    expect(state.duration, const Duration(hours: 1));
    expect(state.fraction(DateTime(2026, 12, 9, 0, 0, 15)), closeTo(0.5, 0.001));
  });
}
