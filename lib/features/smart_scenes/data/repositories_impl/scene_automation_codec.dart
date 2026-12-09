import '../../../../core/home_assistant/automation_api.dart';
import '../../../../core/utils/clock_time.dart';
import '../../../../core/utils/weekdays.dart';
import '../../domain/entities/smart_scene.dart';

/// Turns a [SmartScene] into a Home Assistant automation and back.
///
/// Every action runs as its own branch of a `parallel` block, so a timed
/// step ("boiler on for 60 minutes") waits out its delay without holding up
/// the steps after it. A manual scene has no triggers and is run with
/// `automation.trigger`.
abstract class SceneAutomationCodec {
  static const kind = 'scene_';

  static String newId(DateTime now) => SmartScene.newId(now);

  static Map<String, dynamic> encode(SmartScene scene) {
    final trigger = scene.trigger;
    return {
      'id': scene.id,
      'alias': 'easyRemote · ${scene.name}',
      'description': 'Created by easyRemote',
      'mode': 'restart',
      'triggers': [
        if (trigger != null) {'trigger': 'time', 'at': trigger.time.hhmmss},
      ],
      'conditions': [
        if (trigger != null &&
            trigger.weekdays.isNotEmpty &&
            trigger.weekdays.length < 7)
          {'condition': 'time', 'weekday': haWeekdayKeys(trigger.weekdays)},
      ],
      'actions': [
        if (scene.actions.isNotEmpty)
          {
            'parallel': [
              for (final action in scene.actions)
                {'sequence': actionSteps(action)},
            ],
          },
      ],
      'variables': {'easyremote': _payload(scene)},
    };
  }

  static List<Map<String, dynamic>> actionSteps(SceneAction a) {
    final target = {'entity_id': a.entityId};
    Map<String, dynamic> call(String action, [Map<String, dynamic>? data]) => {
      'action': action,
      'target': target,
      if (data != null && data.isNotEmpty) 'data': data,
    };
    switch (a.type) {
      case SceneActionType.turnOn:
        return [call('homeassistant.turn_on')];
      case SceneActionType.turnOff:
        return [call('homeassistant.turn_off')];
      case SceneActionType.onForDuration:
        return [
          call('homeassistant.turn_on'),
          {
            'delay': {'minutes': a.durationMinutes ?? 0},
          },
          call('homeassistant.turn_off'),
        ];
      case SceneActionType.setClimate:
        return [
          if (a.temperature != null)
            call('climate.set_temperature', {
              'temperature': a.temperature,
              'hvac_mode': ?a.hvacMode,
            })
          else if (a.hvacMode != null)
            call('climate.set_hvac_mode', {'hvac_mode': a.hvacMode}),
          if (a.fanMode != null)
            call('climate.set_fan_mode', {'fan_mode': a.fanMode}),
        ];
      case SceneActionType.setLight:
        return [
          call('light.turn_on', {
            'brightness_pct': ?a.brightnessPct,
            'color_temp_kelvin': ?a.colorTempKelvin,
          }),
        ];
      case SceneActionType.setCover:
        return [
          if (a.position != null)
            call('cover.set_cover_position', {'position': a.position})
          else
            call('cover.open_cover'),
        ];
    }
  }

  static Map<String, dynamic> _payload(SmartScene scene) => {
    'kind': 'scene',
    'name': scene.name,
    'time': scene.trigger?.time.hhmmss,
    'weekdays': scene.trigger == null
        ? null
        : (scene.trigger!.weekdays.toList()..sort()),
    'actions': [
      for (final a in scene.actions)
        {
          'entity_id': a.entityId,
          'type': a.type.name,
          'hvac_mode': ?a.hvacMode,
          'temperature': ?a.temperature,
          'fan_mode': ?a.fanMode,
          'brightness_pct': ?a.brightnessPct,
          'color_temp_kelvin': ?a.colorTempKelvin,
          'position': ?a.position,
          'duration_minutes': ?a.durationMinutes,
        },
    ],
  };

  static SmartScene? decode(
    Map<String, dynamic> config, {
    bool enabled = true,
  }) {
    final payload = AutomationApi.payloadOf(config);
    if (payload == null || payload['kind'] != 'scene') return null;
    final time = ClockTime.tryParse(payload['time'] as String?);
    return SmartScene(
      id: config['id'] as String,
      name: '${payload['name'] ?? ''}',
      enabled: enabled,
      trigger: time == null
          ? null
          : SceneTrigger(
              time: time,
              weekdays: {
                for (final d in (payload['weekdays'] as List? ?? const []))
                  if (d is num) d.toInt(),
              },
            ),
      actions: [
        for (final raw
            in (payload['actions'] as List? ?? const []).whereType<Map>())
          if (SceneActionType.values.asNameMap()[raw['type']] case final type?)
            SceneAction(
              entityId: '${raw['entity_id']}',
              type: type,
              hvacMode: raw['hvac_mode'] as String?,
              temperature: (raw['temperature'] as num?)?.toDouble(),
              fanMode: raw['fan_mode'] as String?,
              brightnessPct: (raw['brightness_pct'] as num?)?.toInt(),
              colorTempKelvin: (raw['color_temp_kelvin'] as num?)?.toInt(),
              position: (raw['position'] as num?)?.toInt(),
              durationMinutes: (raw['duration_minutes'] as num?)?.toInt(),
            ),
      ],
    );
  }
}
