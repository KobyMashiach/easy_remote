import 'package:dio/dio.dart';
import 'package:easy_remote/core/errors/app_exception.dart';
import 'package:easy_remote/core/tuya/tuya_api.dart';
import 'package:easy_remote/core/tuya/tuya_home.dart';
import 'package:easy_remote/features/energy/data/datasources/tuya_energy_remote_data_source.dart';
import 'package:easy_remote/features/energy/domain/entities/energy_period.dart';
import 'package:easy_remote/features/energy/domain/entities/usage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../tuya/tuya_fakes.dart';

const _meter = EnergyMeter(
  sensorId: 'sensor.tuya_d1_add_ele',
  name: 'Boiler',
  tuyaDeviceId: 'D1',
);

final _now = DateTime(2026, 12, 9, 12);

TuyaEnergyRemoteDataSource _source(FakeTuyaCloud cloud) {
  final api = TuyaApi(
    dio: Dio(BaseOptions(validateStatus: (_) => true))
      ..httpClientAdapter = cloud,
  )..credentials = const TuyaCredentials(
      baseUrl: 'https://openapi.tuyaeu.com',
      accessId: 'id',
      accessSecret: 's',
    );
  return TuyaEnergyRemoteDataSource(
    TuyaHome(api: api, specStore: MemoryTuyaSpecStore()),
    clock: () => _now,
  );
}

Map<String, Object?> _denied(RequestOptions _) =>
    {'success': false, 'code': 1106, 'msg': 'permission deny'};

void main() {
  test('days statistics fill month buckets', () async {
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/devices/D1/statistics/days': (_) => ok({
        'days': {'20261201': '1.25', '20261203': '0.75'},
      }),
    });
    final usage = await _source(cloud).usage(
      _meter,
      EnergyPeriod.containing(EnergyPeriodKind.month, DateTime(2026, 12, 1)),
    );
    expect(usage.buckets, hasLength(31));
    expect(usage.buckets[0].kwh, 1.25);
    expect(usage.buckets[1].kwh, 0);
    expect(usage.buckets[2].kwh, 0.75);
    expect(usage.totalKwh, 2.0);
    expect(usage.source, UsageSource.statistics);
    expect(usage.partial, isFalse);
    final q = cloud.requests.last.uri.queryParameters;
    expect(q['code'], 'add_ele');
    expect(q['start_day'], '20261201');
    expect(q['end_day'], '20261231');
  });

  test('year view uses monthly statistics', () async {
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/devices/D1/statistics/months': (_) => ok({
        'months': {'202603': '12.5', '202611': '30'},
      }),
    });
    final usage = await _source(cloud).usage(
      _meter,
      EnergyPeriod.containing(EnergyPeriodKind.year, DateTime(2026, 5, 1)),
    );
    expect(usage.buckets, hasLength(12));
    expect(usage.buckets[2].kwh, 12.5);
    expect(usage.buckets[10].kwh, 30);
    final q = cloud.requests.last.uri.queryParameters;
    expect(q['start_month'], '202601');
    expect(q['end_month'], '202612');
  });

  test('permission error falls back to paged logs, once per device', () async {
    var statsCalls = 0;
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/devices/D1/statistics/days': (o) {
        statsCalls++;
        return _denied(o);
      },
      'GET /v1.0/devices/D1/logs': (o) {
        final first = o.uri.queryParameters['start_row_key'] == null;
        return ok({
          'logs': [
            {
              'code': 'add_ele',
              'value': first ? '120' : 80,
              'event_time': DateTime(2026, 12, first ? 7 : 8, 10)
                  .millisecondsSinceEpoch,
            },
          ],
          'has_next': first,
          'current_row_key': first ? 'k1' : null,
        });
      },
    });
    final source = _source(cloud);
    final week = EnergyPeriod.containing(EnergyPeriodKind.week, _now);
    final usage = await source.usage(_meter, week);

    expect(usage.source, UsageSource.logs);
    expect(usage.totalKwh, closeTo(0.2, 1e-9));
    expect(usage.buckets[1].kwh, closeTo(0.12, 1e-9)); // Monday 7th
    expect(usage.buckets[2].kwh, closeTo(0.08, 1e-9)); // Tuesday 8th
    expect(usage.partial, isFalse);
    final logCalls = cloud.requests.where((r) => r.uri.path.endsWith('/logs'));
    expect(logCalls.last.uri.queryParameters['start_row_key'], 'k1');
    expect(logCalls.first.uri.queryParameters['codes'], 'add_ele');
    expect(logCalls.first.uri.queryParameters['type'], '7');

    await source.usage(_meter, week);
    expect(statsCalls, 1);
  });

  test('logs for a month older than 7 days are partial', () async {
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/devices/D1/statistics/days': _denied,
      'GET /v1.0/devices/D1/logs': (_) => ok({'logs': [], 'has_next': false}),
    });
    final usage = await _source(cloud).usage(
      _meter,
      EnergyPeriod.containing(EnergyPeriodKind.month, DateTime(2026, 11, 1)),
    );
    expect(usage.source, UsageSource.logs);
    expect(usage.partial, isTrue);
  });

  test('both sources refused → none, partial, zero', () async {
    final cloud = FakeTuyaCloud({'GET /v1.0/token': token});
    final usage = await _source(cloud).usage(
      _meter,
      EnergyPeriod.containing(EnergyPeriodKind.week, _now),
    );
    expect(usage.source, UsageSource.none);
    expect(usage.partial, isTrue);
    expect(usage.totalKwh, 0);
    expect(usage.buckets, hasLength(7));
  });

  test('a network failure is an error, not a fallback', () async {
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/devices/D1/statistics/days': (o) => throw DioException(
        requestOptions: o,
        type: DioExceptionType.connectionError,
      ),
    });
    await expectLater(
      _source(cloud).usage(
        _meter,
        EnergyPeriod.containing(EnergyPeriodKind.week, _now),
      ),
      throwsA(
        isA<AppException>().having(
          (e) => e.type,
          'type',
          AppErrorType.unreachable,
        ),
      ),
    );
  });

  test('logs page with the next page in next_row_key, not current_row_key', () async {
    var calls = 0;
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/devices/D1/statistics/hours': _denied,
      'GET /v1.0/devices/D1/logs': (o) {
        calls++;
        final key = o.uri.queryParameters['start_row_key'];
        final second = key == 'page2';
        return ok({
          'logs': [
            {
              'code': 'add_ele',
              'value': 100,
              'event_time': DateTime(2026, 12, 9, second ? 9 : 8).millisecondsSinceEpoch,
            },
          ],
          'has_next': !second,
          // Tuya echoes the key of the page it answered here.
          'current_row_key': key ?? 'page1',
          'next_row_key': second ? null : 'page2',
        });
      },
    });
    final usage = await _source(cloud).usage(
      _meter,
      EnergyPeriod.containing(EnergyPeriodKind.day, _now),
    );
    expect(calls, 2);
    expect(usage.totalKwh, closeTo(0.2, 1e-9));
  });

  test('a page key that repeats stops the paging', () async {
    var calls = 0;
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/devices/D1/statistics/hours': _denied,
      'GET /v1.0/devices/D1/logs': (o) {
        calls++;
        return ok({
          'logs': [
            {
              'code': 'add_ele',
              'value': 100,
              'event_time': DateTime(2026, 12, 9, 8).millisecondsSinceEpoch,
            },
          ],
          'has_next': true,
          'current_row_key': 'same',
        });
      },
    });
    final usage = await _source(cloud).usage(
      _meter,
      EnergyPeriod.containing(EnergyPeriodKind.day, _now),
    );
    expect(calls, 2);
    expect(usage.totalKwh, closeTo(0.1, 1e-9));
  });

  test('hourly statistics refused does not block daily ones', () async {
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/devices/D1/statistics/hours': _denied,
      'GET /v1.0/devices/D1/logs': (_) => ok({'logs': [], 'has_next': false}),
      'GET /v1.0/devices/D1/statistics/days': (_) => ok({
        'days': {'20261201': '2'},
      }),
    });
    final source = _source(cloud);
    await source.usage(_meter, EnergyPeriod.containing(EnergyPeriodKind.day, _now));
    final month = await source.usage(
      _meter,
      EnergyPeriod.containing(EnergyPeriodKind.month, _now),
    );
    expect(month.source, UsageSource.statistics);
    expect(month.totalKwh, 2);
  });

  test('empty statistics fall back to logs', () async {
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/devices/D1/statistics/days': (_) => ok({'days': {}}),
      'GET /v1.0/devices/D1/logs': (_) => ok({
        'logs': [
          {
            'code': 'add_ele',
            'value': 500,
            'event_time': DateTime(2026, 12, 8, 8).millisecondsSinceEpoch,
          },
        ],
        'has_next': false,
      }),
    });
    final usage = await _source(cloud).usage(
      _meter,
      EnergyPeriod.containing(EnergyPeriodKind.week, _now),
    );
    expect(usage.source, UsageSource.logs);
    expect(usage.totalKwh, closeTo(0.5, 1e-9));
  });
}
