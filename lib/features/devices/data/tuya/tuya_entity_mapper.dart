import 'dart:math' as math;

import '../../../../core/errors/app_exception.dart';
import '../../../../core/tuya/tuya_models.dart';
import '../../domain/entities/capabilities.dart';
import '../../domain/entities/ha_entity.dart';

enum TuyaKind {
  switcher,
  light,
  cover,
  climate,
  waterHeater,
  fan,
  sensor,
  irAc,
}

/// Which data points of which device an app entity stands for.
class TuyaBinding {
  final String deviceId;
  final TuyaKind kind;
  final String? power;
  final String? countdown;
  final String? brightness;
  final String? colorTemp;
  final String? workMode;
  final String? control;
  final String? position;
  final String? targetTemp;
  final String? mode;
  final String? fanSpeed;

  const TuyaBinding({
    required this.deviceId,
    required this.kind,
    this.power,
    this.countdown,
    this.brightness,
    this.colorTemp,
    this.workMode,
    this.control,
    this.position,
    this.targetTemp,
    this.mode,
    this.fanSpeed,
  });
}

typedef TuyaMapped = ({HaEntity entity, TuyaBinding binding});

/// Presents Smart Life devices as the entities the rest of the app already
/// knows (the shapes Home Assistant uses), and turns the app's service calls
/// back into Tuya commands. Codes follow Tuya's standard instruction set.
class TuyaEntityMapper {
  const TuyaEntityMapper._();

  static const lightCategories = {
    'dj',
    'dd',
    'xdd',
    'fwd',
    'dc',
    'tgq',
    'tgkg',
    'gyd',
    'sxd',
    'tyndj',
    'fsd',
  };
  static const coverCategories = {'cl', 'clkg', 'mc', 'ckmkzq'};
  static const climateCategories = {'kt', 'ktkzq', 'wk', 'wkf', 'qn', 'wkcz'};
  static const waterHeaterCategories = {'rs'};
  static const fanCategories = {'fs', 'fskg'};
  static const outletCategories = {'cz', 'pc'};

  static const _switchCode = r'^switch(_\d+)?$|^switch_usb\d+$';

  static const _sensors =
      <String, (String unit, String deviceClass, int defaultScale)>{
        'va_temperature': ('°C', 'temperature', 1),
        'temp_current': ('°C', 'temperature', 0),
        'va_humidity': ('%', 'humidity', 0),
        'humidity_value': ('%', 'humidity', 0),
        'battery_percentage': ('%', 'battery', 0),
        'cur_power': ('W', 'power', 1),
        'cur_voltage': ('V', 'voltage', 1),
        'cur_current': ('mA', 'current', 0),
        'add_ele': ('kWh', 'energy', 3),
      };

  /// An IR hub, as a `remote` entity: what a hub card on the dashboard
  /// shows, with the air conditioners learned on it as its children.
  static TuyaMapped mapIrHub(TuyaDevice d) => (
    entity: HaEntity(
      entityId: 'remote.${_objectId(d.id)}',
      state: d.online ? 'on' : 'unavailable',
      attributes: {
        'friendly_name': d.name,
        'tuya_category': d.category,
        'tuya_device_id': d.id,
      },
    ),
    binding: TuyaBinding(deviceId: d.id, kind: TuyaKind.sensor),
  );

  static String _objectId(String deviceId, [String? suffix]) =>
      'tuya_${deviceId.toLowerCase()}${suffix == null ? '' : '_$suffix'}';

  static String? _first(TuyaDevice d, List<String> codes) =>
      codes.where(d.status.containsKey).firstOrNull;

  static double _scaled(Object? raw, int scale) =>
      ((raw as num?) ?? 0) / math.pow(10, scale);

  /// Adds to each entity the Tuya data points the native home widgets act
  /// on (docs/home_widgets_contract.md), read from its binding.
  static List<TuyaMapped> mapDevice(TuyaDevice d, TuyaSpec spec) => [
    for (final m in _mapDevice(d, spec))
      (
        entity: m.entity.copyWith(
          attributes: {
            ...m.entity.attributes,
            'tuya_device_id': m.binding.deviceId,
            'tuya_power_code': ?m.binding.power,
            'tuya_countdown_code': ?m.binding.countdown,
          },
        ),
        binding: m.binding,
      ),
  ];

  static List<TuyaMapped> _mapDevice(TuyaDevice d, TuyaSpec spec) {
    final out = <TuyaMapped>[];
    String state(String value) => d.online ? value : 'unavailable';
    Map<String, Object?> attrs(
      String name, [
      Map<String, Object?> more = const {},
    ]) => {
      'friendly_name': name,
      'tuya_category': d.category,
      ...more,
    };
    final handled = <String>{};

    if (lightCategories.contains(d.category)) {
      final power = _first(d, [
        'switch_led',
        'switch_led_1',
        'switch_1',
        'switch',
      ]);
      final bright = _first(d, [
        'bright_value_v2',
        'bright_value',
        'bright_value_1',
      ]);
      final temp = _first(d, ['temp_value_v2', 'temp_value', 'temp_value_1']);
      if (power != null) {
        handled.addAll([power, ?bright, ?temp]);
        final more = <String, Object?>{
          'supported_color_modes': [
            if (temp != null)
              'color_temp'
            else if (bright != null)
              'brightness'
            else
              'onoff',
          ],
          'min_color_temp_kelvin': 2700,
          'max_color_temp_kelvin': 6500,
        };
        if (bright != null && d.status[power] == true) {
          final dp = spec.dp(bright);
          final min = dp?.min ?? 10, max = dp?.max ?? 1000;
          final v = ((d.status[bright] as num?) ?? max).toDouble();
          more['brightness'] = ((v - min) / (max - min) * 255)
              .clamp(1, 255)
              .round();
        }
        if (temp != null) {
          final dp = spec.dp(temp);
          final min = dp?.min ?? 0, max = dp?.max ?? 1000;
          final v = ((d.status[temp] as num?) ?? min).toDouble();
          more['color_temp_kelvin'] = (2700 + (v - min) / (max - min) * 3800)
              .round();
        }
        out.add((
          entity: HaEntity(
            entityId: 'light.${_objectId(d.id)}',
            state: state(d.status[power] == true ? 'on' : 'off'),
            attributes: attrs(d.name, more),
          ),
          binding: TuyaBinding(
            deviceId: d.id,
            kind: TuyaKind.light,
            power: power,
            brightness: bright,
            colorTemp: temp,
            workMode: d.status.containsKey('work_mode') ? 'work_mode' : null,
          ),
        ));
      }
    } else if (coverCategories.contains(d.category)) {
      final control =
          _first(d, ['control', 'mach_operate', 'control_1']) ??
          (spec.functions.containsKey('control') ? 'control' : null);
      final target = _first(d, [
        'percent_control',
        'position',
        'percent_control_1',
      ]);
      final reported =
          _first(d, ['percent_state', 'percent_state_1']) ?? target;
      handled.addAll([?control, ?target, ?reported]);
      final position = reported == null
          ? null
          : (d.status[reported] as num?)?.toInt();
      final range = control == null
          ? const <String>[]
          : spec.dp(control)?.range ?? const ['open', 'stop', 'close'];
      final closed = position != null
          ? position == 0
          : d.status[control] == 'close';
      out.add((
        entity: HaEntity(
          entityId: 'cover.${_objectId(d.id)}',
          state: state(closed ? 'closed' : 'open'),
          attributes: attrs(d.name, {
            'current_position': ?position,
            'supported_features':
                (control != null ? CoverFeature.open | CoverFeature.close : 0) |
                (range.contains('stop') ? CoverFeature.stop : 0) |
                (target != null ? CoverFeature.setPosition : 0),
          }),
        ),
        binding: TuyaBinding(
          deviceId: d.id,
          kind: TuyaKind.cover,
          control: control,
          position: target,
        ),
      ));
    } else if (climateCategories.contains(d.category) ||
        waterHeaterCategories.contains(d.category)) {
      final heater = waterHeaterCategories.contains(d.category);
      final power = _first(d, ['switch', 'switch_1', 'Power']);
      final target = _first(d, ['temp_set', 'temp_set_f']);
      final current = _first(d, ['temp_current', 'temp_current_f']);
      final mode = _first(d, ['mode']);
      final fan = _first(d, ['fan_speed_enum', 'windspeed', 'level']);
      handled.addAll([?power, ?target, ?current, ?mode, ?fan]);
      final targetDp = target == null ? null : spec.dp(target);
      final scale = targetDp?.scale ?? 0;
      final currentScale = current == null
          ? 0
          : spec.dp(current)?.scale ?? scale;
      final on = power == null || d.status[power] == true;
      final more = <String, Object?>{
        if (target != null) 'temperature': _scaled(d.status[target], scale),
        if (current != null)
          'current_temperature': _scaled(d.status[current], currentScale),
        if (targetDp?.min != null) 'min_temp': _scaled(targetDp!.min, scale),
        if (targetDp?.max != null) 'max_temp': _scaled(targetDp!.max, scale),
        if (targetDp != null) 'target_temp_step': _scaled(targetDp.step, scale),
      };
      if (heater) {
        out.add((
          entity: HaEntity(
            entityId: 'water_heater.${_objectId(d.id)}',
            state: state(on ? 'on' : 'off'),
            attributes: attrs(d.name, {
              ...more,
              'supported_features':
                  (power != null ? WaterHeaterFeature.onOff : 0) |
                  (target != null ? WaterHeaterFeature.targetTemperature : 0),
            }),
          ),
          binding: TuyaBinding(
            deviceId: d.id,
            kind: TuyaKind.waterHeater,
            power: power,
            targetTemp: target,
            countdown: _first(d, ['countdown', 'countdown_1']),
          ),
        ));
      } else {
        final fallback = d.category.startsWith('kt') ? 'cool' : 'heat';
        final tuyaModes = mode == null
            ? const <String>[]
            : spec.dp(mode)?.range ?? const [];
        final haModes = {for (final m in tuyaModes) ?hvacFromTuya(m)}.toList();
        final hvacModes = [
          'off',
          if (haModes.isEmpty) fallback else ...haModes,
        ];
        final fanModes = fan == null
            ? const <String>[]
            : spec.dp(fan)?.range ?? const [];
        final current = mode == null ? null : hvacFromTuya('${d.status[mode]}');
        out.add((
          entity: HaEntity(
            entityId: 'climate.${_objectId(d.id)}',
            state: state(on ? (current ?? hvacModes[1]) : 'off'),
            attributes: attrs(d.name, {
              ...more,
              'hvac_modes': hvacModes,
              if (fanModes.isNotEmpty) 'fan_modes': fanModes,
              if (fan != null) 'fan_mode': d.status[fan],
              'supported_features':
                  (target != null ? ClimateFeature.targetTemperature : 0) |
                  (fanModes.isNotEmpty ? ClimateFeature.fanMode : 0) |
                  (power != null
                      ? ClimateFeature.turnOn | ClimateFeature.turnOff
                      : 0),
            }),
          ),
          binding: TuyaBinding(
            deviceId: d.id,
            kind: TuyaKind.climate,
            power: power,
            targetTemp: target,
            mode: mode,
            fanSpeed: fan,
          ),
        ));
      }
    } else if (fanCategories.contains(d.category)) {
      final power = _first(d, ['switch', 'switch_fan', 'switch_1']);
      if (power != null) {
        handled.add(power);
        out.add((
          entity: HaEntity(
            entityId: 'fan.${_objectId(d.id)}',
            state: state(d.status[power] == true ? 'on' : 'off'),
            attributes: attrs(d.name),
          ),
          binding: TuyaBinding(
            deviceId: d.id,
            kind: TuyaKind.fan,
            power: power,
          ),
        ));
      }
    }

    // Plain switches, sockets, breakers, boilers: one entity per gang.
    final switches =
        d.status.keys
            .where(
              (c) =>
                  !handled.contains(c) &&
                  RegExp(_switchCode).hasMatch(c) &&
                  d.status[c] is bool,
            )
            .toList()
          ..sort();
    for (final code in switches) {
      final gang = RegExp(r'\d+$').firstMatch(code)?.group(0);
      final countdown = gang == null
          ? _first(d, ['countdown', 'countdown_1'])
          : _first(d, [
              'countdown_$gang',
              if (switches.length == 1) 'countdown',
            ]);
      out.add((
        entity: HaEntity(
          entityId:
              'switch.${_objectId(d.id, switches.length > 1 ? gang ?? code : null)}',
          state: state(d.status[code] == true ? 'on' : 'off'),
          attributes: attrs(
            switches.length > 1 ? '${d.name} ${gang ?? ''}'.trim() : d.name,
            {
              if (_isBoiler(d))
                'device_class': 'boiler'
              else if (outletCategories.contains(d.category))
                'device_class': 'outlet',
            },
          ),
        ),
        binding: TuyaBinding(
          deviceId: d.id,
          kind: TuyaKind.switcher,
          power: code,
          countdown: countdown,
        ),
      ));
    }

    for (final MapEntry(key: code, value: (unit, deviceClass, defaultScale))
        in _sensors.entries) {
      if (handled.contains(code) || d.status[code] is! num) continue;
      final value = _scaled(
        d.status[code],
        spec.dp(code)?.scale ?? defaultScale,
      );
      out.add((
        entity: HaEntity(
          entityId: 'sensor.${_objectId(d.id, code)}',
          state: state(
            value == value.roundToDouble()
                ? '${value.round()}'
                : value.toStringAsFixed(1),
          ),
          attributes: attrs('${d.name} ${_sensorLabel(deviceClass)}', {
            'unit_of_measurement': unit,
            'device_class': deviceClass,
          }),
        ),
        binding: TuyaBinding(deviceId: d.id, kind: TuyaKind.sensor),
      ));
    }
    return out;
  }

  /// A water-heater switch, by its product or its name.
  static bool _isBoiler(TuyaDevice d) {
    final text = '${d.productName} ${d.name}'.toLowerCase();
    return const ['boiler', 'water heater', 'בוילר', 'דוד'].any(text.contains);
  }

  static String _sensorLabel(String deviceClass) => switch (deviceClass) {
    'temperature' => 'טמפרטורה',
    'humidity' => 'לחות',
    'battery' => 'סוללה',
    'power' => 'הספק',
    'voltage' => 'מתח',
    'current' => 'זרם',
    'energy' => 'צריכה',
    _ => deviceClass,
  };

  static const _hvac = {
    'cold': 'cool',
    'cool': 'cool',
    'cooling': 'cool',
    'hot': 'heat',
    'heat': 'heat',
    'heating': 'heat',
    'manual': 'heat',
    'wet': 'dry',
    'dry': 'dry',
    'dehumidification': 'dry',
    'wind': 'fan_only',
    'fan': 'fan_only',
    'auto': 'auto',
  };

  static String? hvacFromTuya(String mode) => _hvac[mode.toLowerCase()];

  // IR air conditioners: 0 cool, 1 heat, 2 auto, 3 fan, 4 dry.
  static const irModes = ['cool', 'heat', 'auto', 'fan_only', 'dry'];
  static const irFans = ['auto', 'low', 'medium', 'high'];

  static TuyaMapped mapAirConditioner(TuyaIrAc ac, {required bool online}) {
    final s = ac.state;
    final on = s['power'] == 1;
    return (
      entity: HaEntity(
        entityId: 'climate.${_objectId(ac.remoteId)}',
        state: online
            ? (on ? irModes[(s['mode'] ?? 0).clamp(0, 4)] : 'off')
            : 'unavailable',
        attributes: {
          'friendly_name': ac.name,
          'tuya_category': 'infrared_ac',
          'tuya_device_id': ac.remoteId,
          'tuya_ir_hub_id': ac.hubId,
          'tuya_ir_mode': (s['mode'] ?? 0).clamp(0, 4),
          'hvac_modes': ['off', ...irModes],
          'fan_modes': irFans,
          'fan_mode': irFans[(s['wind'] ?? 0).clamp(0, 3)],
          'temperature': (s['temp'] ?? 24).toDouble(),
          'min_temp': 16.0,
          'max_temp': 30.0,
          'target_temp_step': 1.0,
          'supported_features':
              ClimateFeature.targetTemperature |
              ClimateFeature.fanMode |
              ClimateFeature.turnOn |
              ClimateFeature.turnOff,
        },
      ),
      binding: TuyaBinding(deviceId: ac.remoteId, kind: TuyaKind.irAc),
    );
  }

  /// An air conditioner's IR state as its entity shows it.
  static Map<String, int> irStateOf(HaEntity e) {
    final mode = irModes.indexOf(e.state);
    return {
      'power': mode >= 0 ? 1 : 0,
      'mode': mode >= 0
          ? mode
          : ((e.attributes['tuya_ir_mode'] as num?)?.toInt() ?? 0),
      'temp': (e.numberAttribute('temperature') ?? 24).round().clamp(16, 30),
      'wind': math.max(0, irFans.indexOf('${e.attributes['fan_mode']}')),
    };
  }

  /// The key a Smart Life rule presses on an air conditioner for [state]:
  /// `power_off`, or `M<mode>_T<temp>_S<wind>` to run it that way.
  static String irKeyOf(Map<String, int> state) => state['power'] == 0
      ? 'power_off'
      : 'M${state['mode'] ?? 0}_T${state['temp'] ?? 24}_S${state['wind'] ?? 0}';

  static final _irKey = RegExp(r'^M(\d)_T(\d+)_S(\d)$');

  /// The state behind a rule's key; null for a key this app doesn't know.
  static Map<String, int>? irStateOfKey(String key) {
    if (key == 'power_off') return {'power': 0};
    final m = _irKey.firstMatch(key);
    if (m == null) return null;
    return {
      'power': 1,
      'mode': int.parse(m.group(1)!).clamp(0, 4),
      'temp': int.parse(m.group(2)!),
      'wind': int.parse(m.group(3)!).clamp(0, 3),
    };
  }

  /// The new IR state for a service call on an air conditioner.
  static Map<String, int> airConditionerState(
    Map<String, int> current,
    String domain,
    String service,
    Map<String, dynamic> data,
  ) {
    final next = {...current};
    switch (service) {
      case 'turn_on':
        next['power'] = 1;
      case 'turn_off':
        next['power'] = 0;
      case 'toggle':
        next['power'] = current['power'] == 1 ? 0 : 1;
      case 'set_temperature':
        next['temp'] = ((data['temperature'] as num?) ?? 24).round().clamp(
          16,
          30,
        );
        next['power'] = 1;
      case 'set_hvac_mode':
        final mode = '${data['hvac_mode']}';
        if (mode == 'off') {
          next['power'] = 0;
        } else {
          next['power'] = 1;
          next['mode'] = math.max(0, irModes.indexOf(mode));
        }
      case 'set_fan_mode':
        next['wind'] = math.max(0, irFans.indexOf('${data['fan_mode']}'));
      default:
        throw AppException(
          AppErrorType.unknown,
          message: 'unsupported: $domain.$service',
        );
    }
    return next;
  }

  /// Tuya commands for a service call the app makes on an entity.
  static Map<String, Object?> commands(
    TuyaBinding b,
    TuyaSpec spec,
    HaEntity entity,
    String service,
    Map<String, dynamic> data,
  ) {
    final turnOn = switch (service) {
      'turn_on' || 'open_cover' => true,
      'turn_off' || 'close_cover' => false,
      'toggle' => !entity.isActive,
      _ => null,
    };
    switch (b.kind) {
      case TuyaKind.cover:
        final control = b.control;
        final range = control == null
            ? const <String>[]
            : spec.dp(control)?.range ?? const ['open', 'stop', 'close'];
        String pick(List<String> options) =>
            options.firstWhere(range.contains, orElse: () => options.first);
        if (service == 'set_cover_position' && b.position != null) {
          return {
            b.position!: ((data['position'] as num?) ?? 0).round().clamp(
              0,
              100,
            ),
          };
        }
        if (control == null) break;
        if (service == 'stop_cover') {
          return {
            control: pick(const ['stop', 'continue', 'pause']),
          };
        }
        if (turnOn != null) {
          return {
            control: turnOn
                ? pick(const ['open', 'on'])
                : pick(const ['close', 'off']),
          };
        }
      case TuyaKind.light:
        final power = b.power!;
        if (turnOn != null && service != 'turn_on') return {power: turnOn};
        final out = <String, Object?>{power: true};
        if (data['brightness_pct'] case final num pct
            when b.brightness != null) {
          final dp = spec.dp(b.brightness!);
          final min = dp?.min ?? 10, max = dp?.max ?? 1000;
          out[b.brightness!] = (min + (pct.clamp(1, 100) / 100) * (max - min))
              .round();
        }
        if (data['color_temp_kelvin'] case final num kelvin
            when b.colorTemp != null) {
          final dp = spec.dp(b.colorTemp!);
          final min = dp?.min ?? 0, max = dp?.max ?? 1000;
          out[b.colorTemp!] =
              (min + ((kelvin - 2700) / 3800).clamp(0, 1) * (max - min))
                  .round();
          if (b.workMode != null) out[b.workMode!] = 'white';
        }
        return out;
      case TuyaKind.climate || TuyaKind.waterHeater:
        final power = b.power;
        if (service == 'set_temperature' && b.targetTemp != null) {
          final scale = spec.dp(b.targetTemp!)?.scale ?? 0;
          final value =
              ((data['temperature'] as num?) ?? 0) * math.pow(10, scale);
          return {b.targetTemp!: value.round()};
        }
        if (service == 'set_hvac_mode') {
          final mode = '${data['hvac_mode']}';
          if (mode == 'off') return {?power: false};
          final range = b.mode == null
              ? const <String>[]
              : spec.dp(b.mode!)?.range ?? const [];
          final tuya = range.where((m) => hvacFromTuya(m) == mode).firstOrNull;
          return {?power: true, b.mode!: ?tuya};
        }
        if (service == 'set_fan_mode' && b.fanSpeed != null) {
          return {b.fanSpeed!: data['fan_mode']};
        }
        if (turnOn != null && power != null) return {power: turnOn};
      case TuyaKind.switcher || TuyaKind.fan:
        if (turnOn != null) return {b.power!: turnOn};
      case TuyaKind.sensor || TuyaKind.irAc:
        break;
    }
    throw AppException(
      AppErrorType.unknown,
      message: 'unsupported: ${entity.entityId} $service',
    );
  }
}
