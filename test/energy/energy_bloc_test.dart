import 'package:bloc_test/bloc_test.dart';
import 'package:easy_remote/features/devices/data/models/device_settings_model.dart';
import 'package:easy_remote/features/devices/domain/entities/ha_entity.dart';
import 'package:easy_remote/features/energy/data/datasources/energy_prefs_local_data_source.dart';
import 'package:easy_remote/features/energy/data/datasources/energy_remote_data_source.dart';
import 'package:easy_remote/features/energy/data/repositories_impl/energy_repository_impl.dart';
import 'package:easy_remote/features/energy/domain/entities/energy_period.dart';
import 'package:easy_remote/features/energy/domain/entities/usage.dart';
import 'package:easy_remote/features/energy/domain/usecases/find_meters_usecase.dart';
import 'package:easy_remote/features/energy/presentation/bloc/energy_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

HaEntity _e(String id, Map<String, Object?> attrs, [String state = '0']) =>
    HaEntity(entityId: id, state: state, attributes: attrs);

final _tuyaEntities = {
  'switch.tuya_d1': _e('switch.tuya_d1', {
    'friendly_name': 'Boiler',
    'tuya_device_id': 'D1',
  }),
  'sensor.tuya_d1_add_ele': _e('sensor.tuya_d1_add_ele', {
    'friendly_name': 'Boiler צריכה',
    'unit_of_measurement': 'kWh',
    'device_class': 'energy',
    'tuya_device_id': 'D1',
  }),
  'sensor.tuya_d1_cur_power': _e('sensor.tuya_d1_cur_power', {
    'friendly_name': 'Boiler הספק',
    'unit_of_measurement': 'W',
    'tuya_device_id': 'D1',
  }),
  'switch.tuya_d2': _e('switch.tuya_d2', {
    'friendly_name': 'Water heater relay',
    'tuya_device_id': 'D2',
  }),
};

/// Fixed kWh per bucket per sensor; counts calls.
class _FakeRemote implements EnergyRemoteDataSource {
  final Map<String, double> perBucket;
  int calls = 0;
  _FakeRemote(this.perBucket);

  @override
  Future<DeviceUsage> usage(EnergyMeter meter, EnergyPeriod period) async {
    calls++;
    return DeviceUsage(
      sensorId: meter.sensorId,
      name: meter.name,
      buckets: [
        for (final s in period.bucketStarts)
          EnergyBucket(start: s, kwh: perBucket[meter.sensorId] ?? 0),
      ],
      source: UsageSource.statistics,
      partial: false,
    );
  }
}

void main() {
  group('findMeters', () {
    test('a Tuya energy sensor, named after its switch', () {
      final meters = findMeters(_tuyaEntities, const {});
      expect(meters, [
        const EnergyMeter(
          sensorId: 'sensor.tuya_d1_add_ele',
          name: 'Boiler',
          tuyaDeviceId: 'D1',
        ),
      ]);
    });

    test('meterFor finds the device\'s own sensor', () {
      expect(
        meterFor('switch.tuya_d1', _tuyaEntities, const {})?.sensorId,
        'sensor.tuya_d1_add_ele',
      );
    });

    test('meterFor follows the linked power sensor to another device', () {
      final meter = meterFor('switch.tuya_d2', _tuyaEntities, {
        'switch.tuya_d2': const DeviceSettingsModel(
          entityId: 'switch.tuya_d2',
          powerSensorId: 'sensor.tuya_d1_cur_power',
        ),
      });
      expect(meter?.sensorId, 'sensor.tuya_d1_add_ele');
    });

    test('Home Assistant: linked sensor and total_increasing energy sensors', () {
      final entities = {
        'switch.boiler': _e('switch.boiler', {'friendly_name': 'Boiler'}),
        'sensor.boiler_kwh': _e('sensor.boiler_kwh', {
          'friendly_name': 'plug energy',
          'unit_of_measurement': 'kWh',
          'device_class': 'energy',
          'state_class': 'total_increasing',
        }),
        'sensor.dryer_kwh': _e('sensor.dryer_kwh', {
          'friendly_name': 'Dryer energy',
          'unit_of_measurement': 'Wh',
          'device_class': 'energy',
          'state_class': 'total',
        }),
        'sensor.tariff': _e('sensor.tariff', {
          'unit_of_measurement': 'kWh',
          'device_class': 'energy',
        }),
      };
      final settings = {
        'switch.boiler': const DeviceSettingsModel(
          entityId: 'switch.boiler',
          energySensorId: 'sensor.boiler_kwh',
        ),
      };
      final meters = findMeters(entities, settings);
      expect(meters.map((m) => m.sensorId), [
        'sensor.boiler_kwh',
        'sensor.dryer_kwh',
      ]);
      expect(meters.first.name, 'Boiler');
      expect(meterFor('switch.boiler', entities, settings)?.sensorId,
          'sensor.boiler_kwh');
    });
  });

  group('EnergyRepositoryImpl', () {
    test('caches past periods, not the current one', () async {
      final remote = _FakeRemote({'s1': 1});
      final now = DateTime(2026, 12, 9);
      final repo = EnergyRepositoryImpl(
        remote: remote,
        prefs: MemoryEnergyPrefsLocalDataSource(),
        clock: () => now,
      );
      const meters = [EnergyMeter(sensorId: 's1', name: 'a')];
      final current = EnergyPeriod.containing(EnergyPeriodKind.week, now);
      await repo.report(meters, current);
      await repo.report(meters, current);
      expect(remote.calls, 2);
      await repo.report(meters, current.previous);
      await repo.report(meters, current.previous);
      expect(remote.calls, 3);
    });
  });

  group('EnergyBloc', () {
    const meters = [
      EnergyMeter(sensorId: 's1', name: 'Boiler'),
      EnergyMeter(sensorId: 's2', name: 'Main'),
    ];
    final now = DateTime(2026, 12, 9, 10);
    late MemoryEnergyPrefsLocalDataSource prefs;

    EnergyBloc build() {
      prefs = MemoryEnergyPrefsLocalDataSource();
      return EnergyBloc(
        repository: EnergyRepositoryImpl(
          remote: _FakeRemote({'s1': 1, 's2': 2}),
          prefs: prefs,
          clock: () => now,
        ),
        clock: () => now,
      );
    }

    blocTest<EnergyBloc, EnergyState>(
      'init loads the current month',
      build: build,
      act: (b) => b.add(const EnergyEvent.init(meters)),
      verify: (b) {
        final s = b.state as EnergyLoaded;
        expect(s.period, EnergyPeriod.containing(EnergyPeriodKind.month, now));
        expect(s.report!.totalKwh, 31 * 3);
        expect(s.agorotPerKwh, 63.52);
      },
    );

    blocTest<EnergyBloc, EnergyState>(
      'next does not go past the current period; previous does go back',
      build: build,
      act: (b) async {
        b.add(const EnergyEvent.init(meters, kind: EnergyPeriodKind.week));
        await Future<void>.delayed(Duration.zero);
        b.add(const EnergyEvent.next());
        await Future<void>.delayed(Duration.zero);
        expect(b.state.period, EnergyPeriod.containing(EnergyPeriodKind.week, now));
        b.add(const EnergyEvent.previous());
      },
      verify: (b) => expect(
        b.state.period,
        EnergyPeriod.containing(EnergyPeriodKind.week, now).previous,
      ),
    );

    blocTest<EnergyBloc, EnergyState>(
      'excluding a meter drops it from the total and persists',
      build: build,
      act: (b) async {
        b.add(const EnergyEvent.init(meters, kind: EnergyPeriodKind.week));
        await Future<void>.delayed(Duration.zero);
        b.add(const EnergyEvent.toggleIncluded('s2'));
      },
      verify: (b) {
        expect(b.state.report!.excluded, {'s2'});
        expect(b.state.report!.totalKwh, 7);
        expect(prefs.excluded, {'s2'});
      },
    );

    blocTest<EnergyBloc, EnergyState>(
      'setPrice persists',
      build: build,
      act: (b) => b.add(const EnergyEvent.setPrice(70)),
      verify: (b) {
        expect(b.state.agorotPerKwh, 70);
        expect(prefs.agorotPerKwh, 70);
      },
    );
  });
}
