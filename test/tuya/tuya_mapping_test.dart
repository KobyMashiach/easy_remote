import 'package:dio/dio.dart';
import 'package:easy_remote/core/home_assistant/auto_off_automation.dart';
import 'package:easy_remote/core/tuya/tuya_api.dart';
import 'package:easy_remote/core/tuya/tuya_home.dart';
import 'package:easy_remote/core/tuya/tuya_models.dart';
import 'package:easy_remote/features/devices/data/datasources/tuya_devices_remote_data_source.dart';
import 'package:easy_remote/features/devices/data/tuya/tuya_entity_mapper.dart';
import 'package:easy_remote/features/devices/domain/entities/capabilities.dart';
import 'package:easy_remote/features/devices/domain/entities/device_kind.dart';
import 'package:flutter_test/flutter_test.dart';

import 'tuya_fakes.dart';

TuyaDevice _device(String id, String category, Map<String, Object?> status, {String name = 'מכשיר'}) =>
    TuyaDevice(id: id, name: name, category: category, online: true, status: status);

TuyaSpec _spec(List<Map<String, Object?>> functions) =>
    TuyaSpec.fromJson({'functions': functions, 'status': functions});

void main() {
  group('mapping', () {
    test('a two-gang switch is two switches, each with its own countdown', () {
      final mapped = TuyaEntityMapper.mapDevice(
        _device('ABC', 'kg', {'switch_1': true, 'switch_2': false, 'countdown_1': 0, 'countdown_2': 0}, name: 'מפסק'),
        TuyaSpec.empty,
      );
      expect(mapped.map((m) => m.entity.entityId), ['switch.tuya_abc_1', 'switch.tuya_abc_2']);
      expect(mapped.first.entity.state, 'on');
      expect(mapped.first.entity.friendlyName, 'מפסק 1');
      expect(mapped.last.binding.countdown, 'countdown_2');
    });

    test('a boiler switch with power metering gets its sensors', () {
      final mapped = TuyaEntityMapper.mapDevice(
        _device('B1', 'kg', name: 'בוילר', {'switch_1': true, 'countdown_1': 1200, 'cur_power': 25000, 'cur_voltage': 2301}),
        TuyaSpec.empty,
      );
      final sw = mapped.firstWhere((m) => m.entity.domain == 'switch');
      expect(deviceKindOf(sw.entity.entityId, deviceClass: sw.entity.attributes['device_class'] as String?), DeviceKind.boiler);
      expect(sw.entity.entityId, 'switch.tuya_b1');
      expect(sw.binding.countdown, 'countdown_1');
      final power = mapped.firstWhere((m) => m.entity.entityId.endsWith('cur_power')).entity;
      expect(power.state, '2500');
      expect(power.attributes['unit_of_measurement'], 'W');
    });

    test('a dimmable light reports HA brightness and takes percent back', () {
      final spec = _spec([
        {'code': 'switch_led', 'type': 'Boolean', 'values': '{}'},
        {'code': 'bright_value_v2', 'type': 'Integer', 'values': '{"min":10,"max":1000,"scale":0,"step":1}'},
      ]);
      final m = TuyaEntityMapper.mapDevice(_device('L', 'dj', {'switch_led': true, 'bright_value_v2': 1000}), spec).single;
      expect(m.entity.entityId, 'light.tuya_l');
      expect(m.entity.attributes['brightness'], 255);
      expect(LightCapabilities.of(m.entity).brightness, isTrue);
      expect(
        TuyaEntityMapper.commands(m.binding, spec, m.entity, 'turn_on', {'brightness_pct': 50}),
        {'switch_led': true, 'bright_value_v2': 505},
      );
      expect(TuyaEntityMapper.commands(m.binding, spec, m.entity, 'turn_off', const {}), {'switch_led': false});
    });

    test('an air conditioner: modes, scaled temperatures, commands', () {
      final spec = _spec([
        {'code': 'switch', 'type': 'Boolean', 'values': '{}'},
        {'code': 'temp_set', 'type': 'Integer', 'values': '{"min":160,"max":300,"scale":1,"step":10}'},
        {'code': 'temp_current', 'type': 'Integer', 'values': '{"min":-200,"max":500,"scale":1,"step":1}'},
        {'code': 'mode', 'type': 'Enum', 'values': '{"range":["cold","hot","wet","wind","auto"]}'},
        {'code': 'fan_speed_enum', 'type': 'Enum', 'values': '{"range":["low","mid","high","auto"]}'},
      ]);
      final m = TuyaEntityMapper.mapDevice(
        _device('AC', 'kt', {'switch': true, 'temp_set': 240, 'temp_current': 268, 'mode': 'cold', 'fan_speed_enum': 'auto'}),
        spec,
      ).single;
      expect(m.entity.state, 'cool');
      expect(m.entity.attributes['temperature'], 24.0);
      expect(m.entity.attributes['current_temperature'], 26.8);
      final caps = ClimateCapabilities.of(m.entity);
      expect(caps.selectableModes, ['heat', 'cool', 'auto', 'dry', 'fan_only']);
      expect(caps.minTemp, 16);
      expect(caps.step, 1);
      expect(caps.fanModes, ['low', 'mid', 'high', 'auto']);
      expect(TuyaEntityMapper.commands(m.binding, spec, m.entity, 'set_temperature', {'temperature': 22}), {'temp_set': 220});
      expect(
        TuyaEntityMapper.commands(m.binding, spec, m.entity, 'set_hvac_mode', {'hvac_mode': 'heat'}),
        {'switch': true, 'mode': 'hot'},
      );
      expect(TuyaEntityMapper.commands(m.binding, spec, m.entity, 'set_hvac_mode', {'hvac_mode': 'off'}), {'switch': false});
    });

    test('a curtain opens, stops and goes to a position', () {
      final spec = _spec([
        {'code': 'control', 'type': 'Enum', 'values': '{"range":["open","stop","close"]}'},
        {'code': 'percent_control', 'type': 'Integer', 'values': '{"min":0,"max":100}'},
      ]);
      final m = TuyaEntityMapper.mapDevice(_device('C', 'cl', {'control': 'stop', 'percent_control': 40}), spec).single;
      final caps = CoverCapabilities.of(m.entity);
      expect([caps.canOpen, caps.canClose, caps.canStop, caps.canSetPosition], [true, true, true, true]);
      expect(m.entity.attributes['current_position'], 40);
      expect(TuyaEntityMapper.commands(m.binding, spec, m.entity, 'stop_cover', const {}), {'control': 'stop'});
      expect(TuyaEntityMapper.commands(m.binding, spec, m.entity, 'close_cover', const {}), {'control': 'close'});
      expect(
        TuyaEntityMapper.commands(m.binding, spec, m.entity, 'set_cover_position', {'position': 70}),
        {'percent_control': 70},
      );
    });

    test('an IR air conditioner sends its whole state', () {
      const ac = TuyaIrAc(remoteId: 'R1', hubId: 'H1', name: 'מזגן', state: {'power': 0, 'mode': 0, 'temp': 24, 'wind': 0});
      final m = TuyaEntityMapper.mapAirConditioner(ac, online: true);
      expect(m.entity.entityId, 'climate.tuya_r1');
      expect(m.entity.state, 'off');
      expect(
        TuyaEntityMapper.airConditionerState(ac.state, 'climate', 'set_hvac_mode', {'hvac_mode': 'heat'}),
        {'power': 1, 'mode': 1, 'temp': 24, 'wind': 0},
      );
      expect(
        TuyaEntityMapper.airConditionerState(ac.state, 'climate', 'set_temperature', {'temperature': 35}),
        {'power': 1, 'mode': 0, 'temp': 30, 'wind': 0},
      );
    });
  });

  group('data source', () {
    TestWidgetsFlutterBinding.ensureInitialized();

    late FakeTuyaCloud cloud;
    late TuyaHome home;
    late TuyaDevicesRemoteDataSource source;
    final commands = <Object?>[];

    setUp(() {
      commands.clear();
      cloud = FakeTuyaCloud({
        'GET /v1.0/token': token,
        'GET /v1.0/iot-01/associated-users/devices': (_) => ok({
          'devices': [
            {
              'id': 'boiler1',
              'name': 'דוד',
              'category': 'kg',
              'online': true,
              'status': [
                {'code': 'switch_1', 'value': false},
                {'code': 'countdown_1', 'value': 0},
              ],
            },
            {'id': 'hub1', 'name': 'שלט', 'category': 'wnykq', 'online': true, 'status': []},
            {'id': 'ac1', 'name': 'מזגן סלון', 'category': 'infrared_ac', 'online': true, 'status': []},
          ],
          'has_more': false,
        }),
        'GET /v1.0/iot-03/devices/boiler1/specification': (_) => ok({'functions': [], 'status': []}),
        'GET /v1.0/iot-03/devices/hub1/specification': (_) => ok({'functions': [], 'status': []}),
        'GET /v2.0/infrareds/hub1/remotes': (_) => ok([
          {'remote_id': 'ac1', 'category_id': 5, 'remote_index': 1},
        ]),
        'GET /v2.0/infrareds/hub1/remotes/ac1/ac/status': (_) => ok({'power': '1', 'mode': '1', 'temp': '26', 'wind': '2'}),
        'POST /v1.0/iot-03/devices/boiler1/commands': (o) {
          commands.add(o.data);
          return ok(true);
        },
        'GET /v1.0/iot-03/devices/boiler1/status': (_) => ok([
          {'code': 'switch_1', 'value': true},
          {'code': 'countdown_1', 'value': 3540},
        ]),
        'POST /v2.0/infrareds/hub1/air-conditioners/ac1/scenes/command': (o) {
          commands.add(o.data);
          return ok(true);
        },
      });
      final api = TuyaApi(dio: Dio(BaseOptions(validateStatus: (_) => true))..httpClientAdapter = cloud)
        ..credentials = const TuyaCredentials(baseUrl: 'https://openapi.tuyaeu.com', accessId: 'id', accessSecret: 's');
      home = TuyaHome(api: api, specStore: MemoryTuyaSpecStore());
      source = TuyaDevicesRemoteDataSource(home);
    });

    test('lists the boiler and the IR air conditioner, not the hub\'s remote device', () async {
      await home.refresh();
      final states = await source.getStates();
      final ids = states.map((e) => e.entityId).toList();
      expect(ids, containsAll(['switch.tuya_boiler1', 'climate.tuya_ac1']));
      expect(ids.where((id) => id.contains('ac1')), hasLength(1));
      final ac = states.firstWhere((e) => e.entityId == 'climate.tuya_ac1');
      expect(ac.state, 'heat');
      expect(ac.friendlyName, 'מזגן סלון');
      expect(ac.attributes['fan_mode'], 'medium');
    });

    test('reading the same countdown again, after a relaunch, does not restart it', () async {
      final store = MemoryTuyaCountdownStore();
      final endsAt = DateTime.now().add(const Duration(minutes: 20)).millisecondsSinceEpoch;
      await home.refresh();
      // Tuya still returns the value the countdown was set to.
      home.devices['boiler1'] = home.devices['boiler1']!.copyWith(
        status: {...home.devices['boiler1']!.status, 'switch_1': true, 'countdown_1': 3600},
        readAt: DateTime.now(),
      );
      store.map['switch.tuya_boiler1'] = '3600|$endsAt|3600';
      final relaunched = TuyaDevicesRemoteDataSource(home, countdownStore: store);
      final boiler = (await relaunched.getStates()).firstWhere((e) => e.entityId == 'switch.tuya_boiler1');
      final state = AutoOffState.fromAttributes(boiler.attributes);
      expect(state!.endsAt.millisecondsSinceEpoch, endsAt);
      expect(state.duration, const Duration(hours: 1));
    });

    test('the boiler\'s auto-off runs on the device\'s own countdown', () async {
      await home.refresh();
      await source.getStates();

      final state = await source.startAutoOff('switch.tuya_boiler1', const Duration(hours: 1));
      expect(state.duration, const Duration(hours: 1));
      expect(commands.single, '{"commands":[{"code":"switch_1","value":true},{"code":"countdown_1","value":3600}]}');

      final running = await source.getAutoOff('switch.tuya_boiler1');
      expect(running!.remaining(DateTime.now()).inSeconds, closeTo(3540, 6));
      expect(running.duration, const Duration(hours: 1));
    });

    test('turning the AC to cool sends the full IR state', () async {
      await home.refresh();
      await source.getStates();
      await source.callService('climate', 'set_hvac_mode', entityId: 'climate.tuya_ac1', data: {'hvac_mode': 'cool'});
      expect(commands.single, '{"power":1,"mode":0,"temp":26,"wind":2}');
    });
  });
}
