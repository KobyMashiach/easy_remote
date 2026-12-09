import '../../../../core/home_assistant/automation_api.dart';
import '../../../../core/utils/clock_time.dart';
import '../../../../core/utils/weekdays.dart';
import '../../domain/entities/timer_rule.dart';

/// Turns a [TimerRule] into a Home Assistant automation and back.
///
/// The on and off halves are separate time triggers with ids `on` / `off`,
/// each guarded by its own day condition inside a `choose`, so a window that
/// crosses midnight turns off on the day after the one it turned on. The
/// rule itself rides along in `variables.easyremote` for an exact round trip.
abstract class TimerAutomationCodec {
  static const kind = 'timer_';

  static String newId(DateTime now) => TimerRule.newId(now);

  static Map<String, dynamic> encode(TimerRule rule, {String? deviceName}) {
    final triggers = <Map<String, dynamic>>[
      if (rule.hasOn) {'trigger': 'time', 'at': rule.start!.hhmmss, 'id': 'on'},
      if (rule.hasOff) {'trigger': 'time', 'at': rule.end!.hhmmss, 'id': 'off'},
    ];
    final target = {'entity_id': rule.entityId};
    return {
      'id': rule.id,
      'alias': 'easyRemote · timer · ${deviceName ?? rule.entityId}',
      'description': 'Created by easyRemote',
      'mode': 'queued',
      'triggers': triggers,
      'conditions': const [],
      'actions': [
        {
          'choose': [
            if (rule.hasOn)
              {
                'conditions': [
                  {'condition': 'trigger', 'id': 'on'},
                  _dayCondition(rule, off: false),
                ],
                'sequence': [
                  {'action': 'homeassistant.turn_on', 'target': target},
                ],
              },
            if (rule.hasOff)
              {
                'conditions': [
                  {'condition': 'trigger', 'id': 'off'},
                  _dayCondition(rule, off: true),
                ],
                'sequence': [
                  {'action': 'homeassistant.turn_off', 'target': target},
                ],
              },
          ],
        },
      ],
      'variables': {'easyremote': _payload(rule)},
    };
  }

  static Map<String, dynamic> _dayCondition(
    TimerRule rule, {
    required bool off,
  }) {
    if (rule.isRecurring) {
      final shift = off && rule.crossesMidnight;
      final days = shift ? rule.weekdays.map((d) => d % 7 + 1) : rule.weekdays;
      return {'condition': 'time', 'weekday': haWeekdayKeys(days)};
    }
    final date = off ? rule.onceOffDate! : rule.onceDate!;
    return {
      'condition': 'template',
      'value_template':
          "{{ now().strftime('%Y-%m-%d') == '${formatDate(date)}' }}",
    };
  }

  static Map<String, dynamic> _payload(TimerRule rule) => {
    'kind': 'timer',
    'entity_id': rule.entityId,
    'mode': rule.mode.name,
    'start': rule.start?.hhmmss,
    'end': rule.end?.hhmmss,
    'weekdays': (rule.weekdays.toList()..sort()),
    'once_date': rule.onceDate == null ? null : formatDate(rule.onceDate!),
  };

  static TimerRule? decode(Map<String, dynamic> config, {bool enabled = true}) {
    final payload = AutomationApi.payloadOf(config);
    if (payload == null || payload['kind'] != 'timer') return null;
    final mode = TimerMode.values.asNameMap()[payload['mode']];
    final entityId = payload['entity_id'];
    if (mode == null || entityId is! String) return null;
    return TimerRule(
      id: config['id'] as String,
      entityId: entityId,
      mode: mode,
      start: ClockTime.tryParse(payload['start'] as String?),
      end: ClockTime.tryParse(payload['end'] as String?),
      weekdays: {
        for (final d in (payload['weekdays'] as List? ?? const []))
          if (d is num) d.toInt(),
      },
      onceDate: DateTime.tryParse('${payload['once_date']}'),
      enabled: enabled,
    );
  }
}
