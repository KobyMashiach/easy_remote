import '../../../../core/errors/app_exception.dart';
import '../../../../core/tuya/tuya_models.dart';
import '../../../../core/utils/clock_time.dart';
import '../../../smart_scenes/domain/entities/smart_scene.dart';
import '../../../timers/domain/entities/timer_rule.dart';
import 'tuya_entity_mapper.dart';

/// Finds the app entity behind a Tuya device data point, and back.
abstract class TuyaEntityLookup {
  TuyaMapped? byEntity(String entityId);
  TuyaMapped? byDeviceCode(String deviceId, String code);
  TuyaSpec specOf(String deviceId);
}

typedef TuyaTimerSpec = ({ClockTime time, Set<int> weekdays, DateTime? date});

/// Scenes and timers as Tuya "linkage rules", run by Tuya's cloud: a
/// tap-to-run rule for a manual scene, an automation with a timer condition
/// for a scheduled scene or a timer. Timers made here carry a tag in their
/// name (`[er:<token>:on]`) so the two rules of an on/off window are found
/// together again.
class TuyaRuleCodec {
  final TuyaEntityLookup lookup;
  final String timeZone;

  const TuyaRuleCodec(this.lookup, this.timeZone);

  // ── Time ─────────────────────────────────────────────────────────────

  /// Tuya's `loops`: seven 0/1 flags, Sunday first. The app's weekdays are
  /// 1 = Monday … 7 = Sunday.
  static String loops(Set<int> weekdays) => [
    for (var i = 0; i < 7; i++) weekdays.contains(i == 0 ? 7 : i) ? '1' : '0',
  ].join();

  static Set<int> weekdaysOf(String loops) => {
    for (var i = 0; i < loops.length && i < 7; i++)
      if (loops[i] == '1') i == 0 ? 7 : i,
  };

  static String _date(DateTime d) =>
      '${d.year}${'${d.month}'.padLeft(2, '0')}${'${d.day}'.padLeft(2, '0')}';

  static DateTime? _parseDate(Object? value) {
    final s = '${value ?? ''}';
    if (s.length != 8) return null;
    final y = int.tryParse(s.substring(0, 4)),
        m = int.tryParse(s.substring(4, 6)),
        d = int.tryParse(s.substring(6));
    return y == null || m == null || d == null ? null : DateTime(y, m, d);
  }

  /// Every day when [weekdays] is empty and there is no [date]; once on
  /// [date] when given.
  Map<String, Object?> timerCondition(
    ClockTime time, {
    Set<int> weekdays = const {},
    DateTime? date,
  }) => {
    'entity_id': 'timer',
    'entity_type': 'timer',
    'code': 1,
    'expr': {
      'time': time.hhmm,
      'loops': date != null
          ? '0000000'
          : loops(weekdays.isEmpty ? {1, 2, 3, 4, 5, 6, 7} : weekdays),
      'date': ?(date == null ? null : _date(date)),
      'time_zone_id': timeZone,
    },
  };

  /// The rule's single timer condition; null when it has none or other ones.
  static TuyaTimerSpec? timerOf(Map<String, dynamic> rule) {
    final conditions = (rule['conditions'] as List? ?? const [])
        .whereType<Map>()
        .toList();
    if (conditions.length != 1) return null;
    final c = conditions.single;
    if ('${c['entity_type']}' != 'timer' && '${c['entity_type']}' != '6') {
      return null;
    }
    final expr = (c['expr'] ?? c['display']) as Map? ?? const {};
    final time = ClockTime.tryParse('${expr['time'] ?? ''}');
    if (time == null) return null;
    final date = _parseDate(expr['date']);
    final days = weekdaysOf('${expr['loops'] ?? ''}');
    return (
      time: time,
      weekdays: date != null || days.length == 7 ? <int>{} : days,
      date: date,
    );
  }

  // ── Actions ──────────────────────────────────────────────────────────

  static Map<String, Object?> _issue(
    String deviceId,
    String code,
    Object? value,
  ) => {
    'entity_id': deviceId,
    'action_executor': 'device_issue',
    'executor_property': {'function_code': code, 'function_value': value},
  };

  /// A key pressed on an IR air conditioner (the format Smart Life uses).
  static Map<String, Object?> _irIssue(String remoteId, String key) => {
    'entity_id': remoteId,
    'action_executor': 'ir_issue_vii',
    'executor_property': {'function_code': 'keyId', 'function_value': key},
  };

  static Map<String, Object?> _delay(int seconds) => {
    'entity_id': 'delay',
    'action_executor': 'delay',
    'executor_property': {'delay_seconds': seconds},
  };

  TuyaMapped _mapped(String entityId) {
    final m = lookup.byEntity(entityId);
    if (m == null || m.binding.kind == TuyaKind.sensor) {
      throw AppException(AppErrorType.notSupported, message: entityId);
    }
    return m;
  }

  List<Map<String, Object?>> _call(
    String entityId,
    String service, [
    Map<String, dynamic> data = const {},
  ]) {
    final m = _mapped(entityId);
    if (m.binding.kind == TuyaKind.irAc) {
      final state = TuyaEntityMapper.airConditionerState(
        TuyaEntityMapper.irStateOf(m.entity),
        'climate',
        service,
        data,
      );
      return [_irIssue(m.binding.deviceId, TuyaEntityMapper.irKeyOf(state))];
    }
    final commands = TuyaEntityMapper.commands(
      m.binding,
      lookup.specOf(m.binding.deviceId),
      m.entity,
      service,
      data,
    );
    return [
      for (final e in commands.entries)
        _issue(m.binding.deviceId, e.key, e.value),
    ];
  }

  List<Map<String, Object?>> actionsFor(SceneAction a) {
    final domain = a.domain;
    switch (a.type) {
      case SceneActionType.turnOn:
        return _call(a.entityId, domain == 'cover' ? 'open_cover' : 'turn_on');
      case SceneActionType.turnOff:
        return _call(
          a.entityId,
          domain == 'cover' ? 'close_cover' : 'turn_off',
        );
      case SceneActionType.setLight:
        return _call(a.entityId, 'turn_on', {
          'brightness_pct': ?a.brightnessPct,
          'color_temp_kelvin': ?a.colorTempKelvin,
        });
      case SceneActionType.setCover:
        return a.position != null &&
                _mapped(a.entityId).binding.position != null
            ? _call(a.entityId, 'set_cover_position', {'position': a.position})
            : _call(a.entityId, 'open_cover');
      case SceneActionType.setClimate:
        if (a.hvacMode == 'off') return _call(a.entityId, 'turn_off');
        final ir = _mapped(a.entityId);
        if (ir.binding.kind == TuyaKind.irAc) {
          final state = TuyaEntityMapper.irStateOf(ir.entity)..['power'] = 1;
          final mode = TuyaEntityMapper.irModes.indexOf(a.hvacMode ?? '');
          if (mode >= 0) state['mode'] = mode;
          if (a.temperature != null) {
            state['temp'] = a.temperature!.round().clamp(16, 30);
          }
          final wind = TuyaEntityMapper.irFans.indexOf(a.fanMode ?? '');
          if (wind >= 0) state['wind'] = wind;
          return [
            _irIssue(ir.binding.deviceId, TuyaEntityMapper.irKeyOf(state)),
          ];
        }
        final merged = <String, Object?>{};
        void add(List<Map<String, Object?>> actions) {
          for (final action in actions) {
            final p = action['executor_property']! as Map;
            merged['${p['function_code']}'] = p['function_value'];
          }
        }
        if (_mapped(a.entityId).binding.power != null) {
          add(_call(a.entityId, 'turn_on'));
        }
        if (a.hvacMode != null) {
          add(_call(a.entityId, 'set_hvac_mode', {'hvac_mode': a.hvacMode}));
        }
        if (a.temperature != null) {
          add(
            _call(a.entityId, 'set_temperature', {
              'temperature': a.temperature,
            }),
          );
        }
        if (a.fanMode != null) {
          add(_call(a.entityId, 'set_fan_mode', {'fan_mode': a.fanMode}));
        }
        final deviceId = _mapped(a.entityId).binding.deviceId;
        return [
          for (final e in merged.entries) _issue(deviceId, e.key, e.value),
        ];
      case SceneActionType.onForDuration:
        return [
          ..._call(a.entityId, 'turn_on'),
          _delay((a.durationMinutes ?? 1) * 60),
          ..._call(a.entityId, 'turn_off'),
        ];
    }
  }

  /// The app's actions for a rule's actions; null when the rule does
  /// something the app can't show (it is then only run, not edited).
  List<SceneAction>? decodeActions(List<dynamic> raw) {
    final steps =
        <({TuyaMapped? m, Map<String, Object?> commands, int? delay})>[];
    for (final action in raw.whereType<Map>()) {
      final executor = '${action['action_executor']}';
      final p = (action['executor_property'] as Map?) ?? const {};
      if (executor == 'delay') {
        final seconds =
            (p['delay_seconds'] as num?)?.toInt() ??
            ((int.tryParse('${p['hours'] ?? 0}') ?? 0) * 3600 +
                (int.tryParse('${p['minutes'] ?? 0}') ?? 0) * 60 +
                (int.tryParse('${p['seconds'] ?? 0}') ?? 0));
        steps.add((m: null, commands: const {}, delay: seconds));
        continue;
      }
      if (executor == 'ir_issue_vii' || executor == 'ir_issue') {
        final key = '${p['function_value'] ?? ''}';
        final m = lookup.byDeviceCode('${action['entity_id']}', 'keyId');
        if (m == null || TuyaEntityMapper.irStateOfKey(key) == null) {
          return null;
        }
        steps.add((m: m, commands: {'keyId': key}, delay: null));
        continue;
      }
      if (executor != 'device_issue' && executor != 'dpIssue') return null;
      final code = '${p['function_code'] ?? p.keys.firstOrNull ?? ''}';
      final value = p.containsKey('function_value')
          ? p['function_value']
          : p[code];
      final m = lookup.byDeviceCode('${action['entity_id']}', code);
      if (m == null) return null;
      final last = steps.lastOrNull;
      if (last != null &&
          last.delay == null &&
          last.m?.entity.entityId == m.entity.entityId) {
        steps[steps.length - 1] = (
          m: m,
          commands: {...last.commands, code: value},
          delay: null,
        );
      } else {
        steps.add((m: m, commands: {code: value}, delay: null));
      }
    }
    final out = <SceneAction>[];
    for (var i = 0; i < steps.length; i++) {
      final s = steps[i];
      if (s.delay != null) return null;
      final m = s.m!;
      final b = m.binding;
      // on → wait → off on the same device: "on for a while".
      final isIr = b.kind == TuyaKind.irAc;
      if (isIr &&
          i + 2 < steps.length &&
          steps[i + 1].delay != null &&
          steps[i + 2].m?.entity.entityId == m.entity.entityId &&
          s.commands['keyId'] != 'power_off' &&
          steps[i + 2].commands['keyId'] == 'power_off') {
        out.add(
          SceneAction(
            entityId: m.entity.entityId,
            type: SceneActionType.onForDuration,
            durationMinutes: (steps[i + 1].delay! / 60).round().clamp(
              1,
              24 * 60,
            ),
          ),
        );
        i += 2;
        continue;
      }
      if (!isIr &&
          i + 2 < steps.length &&
          steps[i + 1].delay != null &&
          steps[i + 2].m?.entity.entityId == m.entity.entityId &&
          s.commands.length == 1 &&
          s.commands[b.power] == true &&
          steps[i + 2].commands.length == 1 &&
          steps[i + 2].commands[b.power] == false) {
        out.add(
          SceneAction(
            entityId: m.entity.entityId,
            type: SceneActionType.onForDuration,
            durationMinutes: (steps[i + 1].delay! / 60).round().clamp(
              1,
              24 * 60,
            ),
          ),
        );
        i += 2;
        continue;
      }
      final action = _decodeGroup(m, s.commands);
      if (action == null) return null;
      out.add(action);
    }
    return out;
  }

  SceneAction? _decodeGroup(TuyaMapped m, Map<String, Object?> c) {
    final b = m.binding;
    final id = m.entity.entityId;
    final spec = lookup.specOf(b.deviceId);
    final power = b.power == null ? null : c[b.power];
    SceneAction simple(SceneActionType type) =>
        SceneAction(entityId: id, type: type);
    switch (b.kind) {
      case TuyaKind.switcher || TuyaKind.fan:
        if (c.length == 1 && power is bool) {
          return simple(
            power ? SceneActionType.turnOn : SceneActionType.turnOff,
          );
        }
      case TuyaKind.waterHeater:
        if (c.length == 1 && power is bool) {
          return simple(
            power ? SceneActionType.turnOn : SceneActionType.turnOff,
          );
        }
      case TuyaKind.light:
        if (power == false) return simple(SceneActionType.turnOff);
        int? pct, kelvin;
        if (b.brightness != null && c[b.brightness] is num) {
          final dp = spec.dp(b.brightness!);
          final min = dp?.min ?? 10, max = dp?.max ?? 1000;
          pct = (((c[b.brightness] as num) - min) / (max - min) * 100)
              .round()
              .clamp(1, 100);
        }
        if (b.colorTemp != null && c[b.colorTemp] is num) {
          final dp = spec.dp(b.colorTemp!);
          final min = dp?.min ?? 0, max = dp?.max ?? 1000;
          kelvin = (2700 + ((c[b.colorTemp] as num) - min) / (max - min) * 3800)
              .round();
        }
        if (pct == null && kelvin == null) {
          return simple(SceneActionType.turnOn);
        }
        return SceneAction(
          entityId: id,
          type: SceneActionType.setLight,
          brightnessPct: pct,
          colorTempKelvin: kelvin,
        );
      case TuyaKind.cover:
        if (b.position != null && c[b.position] is num) {
          return SceneAction(
            entityId: id,
            type: SceneActionType.setCover,
            position: (c[b.position] as num).toInt(),
          );
        }
        final control = b.control == null ? null : '${c[b.control]}';
        if (control == 'close' || control == 'off') {
          return simple(SceneActionType.turnOff);
        }
        if (control == 'open' || control == 'on') {
          return SceneAction(
            entityId: id,
            type: SceneActionType.setCover,
            position: b.position != null ? 100 : null,
          );
        }
      case TuyaKind.climate:
        if (power == false && c.length == 1) {
          return simple(SceneActionType.turnOff);
        }
        final mode = b.mode == null || c[b.mode] == null
            ? null
            : TuyaEntityMapper.hvacFromTuya('${c[b.mode]}');
        double? temperature;
        if (b.targetTemp != null && c[b.targetTemp] is num) {
          final scale = spec.dp(b.targetTemp!)?.scale ?? 0;
          temperature = (c[b.targetTemp] as num) / _pow10(scale);
        }
        final fan = b.fanSpeed == null ? null : c[b.fanSpeed] as String?;
        if (mode == null && temperature == null) {
          return power == true
              ? SceneAction(
                  entityId: id,
                  type: SceneActionType.setClimate,
                  hvacMode: _firstMode(m),
                )
              : null;
        }
        return SceneAction(
          entityId: id,
          type: SceneActionType.setClimate,
          hvacMode: mode ?? _firstMode(m),
          temperature: temperature,
          fanMode: fan,
        );
      case TuyaKind.irAc:
        final state = TuyaEntityMapper.irStateOfKey('${c['keyId']}');
        if (state == null) return null;
        if (state['power'] == 0) return simple(SceneActionType.turnOff);
        return SceneAction(
          entityId: id,
          type: SceneActionType.setClimate,
          hvacMode: TuyaEntityMapper.irModes[state['mode']!],
          temperature: state['temp']!.toDouble(),
          fanMode: TuyaEntityMapper.irFans[state['wind']!],
        );
      case TuyaKind.sensor:
        break;
    }
    return null;
  }

  static num _pow10(int scale) => [1, 10, 100, 1000, 10000][scale.clamp(0, 4)];

  static String? _firstMode(TuyaMapped m) =>
      m.entity.listAttribute('hvac_modes').where((x) => x != 'off').firstOrNull;

  // ── Scenes ───────────────────────────────────────────────────────────

  static final _timerTag = RegExp(r'\[er:([a-z0-9]+):(on|off)\]');

  static bool isTimerRule(Map<String, dynamic> rule) =>
      _timerTag.hasMatch('${rule['name'] ?? ''}');

  Map<String, Object?> sceneRule(SmartScene scene) {
    final trigger = scene.trigger;
    return {
      'name': scene.name,
      'type': trigger == null ? 'scene' : 'automation',
      if (trigger != null) 'decision_expr': 'and',
      if (trigger != null)
        'conditions': [
          timerCondition(trigger.time, weekdays: trigger.weekdays),
        ],
      'actions': [for (final a in scene.actions) ...actionsFor(a)],
    };
  }

  SmartScene decodeScene(Map<String, dynamic> rule) {
    final isAutomation = '${rule['type']}' == 'automation';
    final timer = isAutomation ? timerOf(rule) : null;
    final actions = decodeActions(rule['actions'] as List? ?? const []);
    final understood =
        actions != null &&
        (!isAutomation || (timer != null && timer.date == null));
    return SmartScene(
      id: '${rule['id']}',
      name: '${rule['name'] ?? ''}',
      trigger: timer == null
          ? null
          : SceneTrigger(time: timer.time, weekdays: timer.weekdays),
      actions: actions ?? const [],
      enabled:
          '${rule['status'] ?? rule['enabled'] ?? 'enable'}' != 'disable' &&
          rule['enabled'] != false,
      editable: understood,
      runnable: !isAutomation,
    );
  }

  // ── Timers ───────────────────────────────────────────────────────────

  static String tokenOf(String timerId) =>
      timerId.replaceFirst('easyremote_timer_', '');

  /// One automation for "on at", one for "off at", two for a window.
  List<Map<String, Object?>> timerRules(
    TimerRule rule, {
    required String deviceName,
  }) {
    final token = tokenOf(rule.id);
    Map<String, Object?> build(bool on, ClockTime time, DateTime? date) => {
      'name':
          '$deviceName · ${on ? 'ON' : 'OFF'} ${time.hhmm} [er:$token:${on ? 'on' : 'off'}]',
      'type': 'automation',
      'decision_expr': 'and',
      'conditions': [
        timerCondition(
          time,
          weekdays: rule.weekdays,
          date: rule.isRecurring ? null : date,
        ),
      ],
      'actions': _call(rule.entityId, on ? 'turn_on' : 'turn_off'),
    };
    return [
      if (rule.hasOn) build(true, rule.start!, rule.onceDate),
      if (rule.hasOff) build(false, rule.end!, rule.onceOffDate),
    ];
  }

  /// The app's timers from Tuya's rules, with the rule ids behind each.
  List<({TimerRule rule, List<String> ruleIds})> decodeTimers(
    List<Map<String, dynamic>> rules,
  ) {
    final groups = <String, Map<String, Map<String, dynamic>>>{};
    for (final r in rules) {
      final match = _timerTag.firstMatch('${r['name'] ?? ''}');
      if (match == null) continue;
      groups.putIfAbsent(match.group(1)!, () => {})[match.group(2)!] = r;
    }
    final out = <({TimerRule rule, List<String> ruleIds})>[];
    for (final MapEntry(key: token, value: parts) in groups.entries) {
      final on = parts['on'], off = parts['off'];
      final onTimer = on == null ? null : timerOf(on);
      final offTimer = off == null ? null : timerOf(off);
      final anyRule = on ?? off!;
      final actions = decodeActions(anyRule['actions'] as List? ?? const []);
      if (actions == null || actions.isEmpty) continue;
      final mode = onTimer != null && offTimer != null
          ? TimerMode.window
          : onTimer != null
          ? TimerMode.turnOnAt
          : TimerMode.turnOffAt;
      final first = onTimer ?? offTimer;
      if (first == null) continue;
      bool enabled(Map<String, dynamic>? r) =>
          r == null || '${r['status'] ?? 'enable'}' != 'disable';
      out.add((
        rule: TimerRule(
          id: 'easyremote_timer_$token',
          entityId: actions.first.entityId,
          mode: mode,
          start: onTimer?.time,
          end: offTimer?.time,
          weekdays: first.weekdays,
          onceDate: first.date,
          enabled: enabled(on) && enabled(off),
        ),
        ruleIds: [for (final r in parts.values) '${r['id']}'],
      ));
    }
    return out;
  }
}
