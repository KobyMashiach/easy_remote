import 'package:dio/dio.dart';
import 'package:easy_remote/core/errors/app_exception.dart';
import 'package:easy_remote/core/tuya/tuya_api.dart';
import 'package:flutter_test/flutter_test.dart';

import 'tuya_fakes.dart';

const _creds = TuyaCredentials(baseUrl: 'https://openapi.tuyaeu.com', accessId: 'abcd1234', accessSecret: 'secretXYZ');

TuyaApi _api(FakeTuyaCloud cloud) => TuyaApi(
  dio: Dio(BaseOptions(validateStatus: (_) => true))..httpClientAdapter = cloud,
  clock: () => 1765210000000,
)..credentials = _creds;

void main() {
  test('signs like Tuya\'s reference connector', () {
    // Expected values computed with tuya-connector-python's formula.
    expect(
      TuyaApi.sign(
        accessId: 'abcd1234',
        secret: 'secretXYZ',
        accessToken: '',
        t: 1765210000000,
        method: 'GET',
        body: '',
        url: TuyaApi.pathWithQuery('/v1.0/token', {'grant_type': '1'}),
      ),
      'C58498CBE4D412A3FFAC994B81C314E1699F20B5D01E1350B8534D50B9929BEA',
    );
    expect(
      TuyaApi.sign(
        accessId: 'abcd1234',
        secret: 'secretXYZ',
        accessToken: 'tok987',
        t: 1765210000000,
        method: 'POST',
        body: '{"commands":[{"code":"switch_1","value":true}]}',
        url: '/v1.0/iot-03/devices/dev1/commands',
      ),
      '939484603325DB3ABAF7174D4379091B8880414203F82D7A95810F7B3E541E91',
    );
  });

  test('fetches a token first, then sends signed requests with it', () async {
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/iot-03/devices/d1/status': (_) => ok([
        {'code': 'switch_1', 'value': true},
      ]),
    });
    final result = await _api(cloud).get('/v1.0/iot-03/devices/d1/status');

    expect(result, [
      {'code': 'switch_1', 'value': true},
    ]);
    expect(cloud.requests.first.uri.query, 'grant_type=1');
    expect(cloud.requests.first.headers['access_token'], '');
    final call = cloud.requests.last;
    expect(call.headers['access_token'], 'TOKEN');
    expect(call.headers['client_id'], 'abcd1234');
    expect(call.headers['sign_method'], 'HMAC-SHA256');
    expect(call.headers['t'], '1765210000000');
  });

  test('gets a new token when Tuya says it expired, once', () async {
    var calls = 0;
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': token,
      'GET /v1.0/token/REFRESH': token,
      'GET /x': (_) => ++calls == 1 ? {'success': false, 'code': 1010, 'msg': 'token invalid'} : ok('fine'),
    });
    expect(await _api(cloud).get('/x'), 'fine');
    expect(calls, 2);
  });

  test('wrong keys are an unauthorized error carrying Tuya\'s code', () async {
    final cloud = FakeTuyaCloud({
      'GET /v1.0/token': (_) => {'success': false, 'code': 1004, 'msg': 'sign invalid'},
    });
    await expectLater(
      _api(cloud).get('/x'),
      throwsA(
        isA<AppException>()
            .having((e) => e.type, 'type', AppErrorType.unauthorized)
            .having((e) => e.message, 'message', 'tuya:1004:sign invalid'),
      ),
    );
  });
}
