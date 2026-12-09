import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:easy_remote/core/errors/app_exception.dart';
import 'package:easy_remote/features/connection/data/datasources/ha_auth_remote_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_channel/stream_channel.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

const _base = 'http://192.168.1.10:8123';

/// Answers HTTP like Home Assistant's auth endpoints, per scripted route.
class _FakeHa implements HttpClientAdapter {
  final Map<String, Object? Function(RequestOptions)> routes;
  final requests = <RequestOptions>[];

  _FakeHa(this.routes);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final key = '${options.method} ${options.uri.path}';
    final handler = routes[key];
    if (handler == null) return ResponseBody.fromString('not found', 404);
    return ResponseBody.fromString(
      jsonEncode(handler(options)),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, Object?> _providers(RequestOptions _) => {
  'providers': [
    {'name': 'Home Assistant Local', 'id': null, 'type': 'homeassistant'},
  ],
};

/// The websocket half: authenticates and mints the long-lived token.
class _FakeWs {
  final toClient = StreamController<String>();
  final fromClient = StreamController<String>();
  final sent = <Map<String, dynamic>>[];

  WebSocketChannel connect(Uri uri) {
    fromClient.stream.listen((raw) {
      final msg = jsonDecode(raw) as Map<String, dynamic>;
      sent.add(msg);
      switch (msg['type']) {
        case 'auth':
          toClient.add(jsonEncode({'type': 'auth_ok'}));
        case 'auth/long_lived_access_token':
          toClient.add(jsonEncode({
            'id': msg['id'],
            'type': 'result',
            'success': true,
            'result': 'LONG.LIVED.TOKEN',
          }));
      }
    });
    toClient.add(jsonEncode({'type': 'auth_required'}));
    return _Channel(StreamChannel(toClient.stream, fromClient.sink));
  }
}

class _Channel extends StreamChannelMixin<dynamic> implements WebSocketChannel {
  final StreamChannel<String> inner;
  _Channel(this.inner);
  @override
  Stream<dynamic> get stream => inner.stream;
  @override
  WebSocketSink get sink => _Sink(inner.sink);
  @override
  Future<void> get ready => Future.value();
  @override
  String? get protocol => null;
  @override
  int? get closeCode => null;
  @override
  String? get closeReason => null;
}

class _Sink implements WebSocketSink {
  final StreamSink<String> inner;
  _Sink(this.inner);
  @override
  void add(dynamic data) => inner.add(data as String);
  @override
  void addError(Object error, [StackTrace? stackTrace]) {}
  @override
  Future<void> addStream(Stream<dynamic> stream) async {}
  @override
  Future<void> close([int? closeCode, String? closeReason]) async {}
  @override
  Future<void> get done => Future.value();
}

HaAuthRemoteDataSourceImpl _source(_FakeHa ha, [_FakeWs? ws]) => HaAuthRemoteDataSourceImpl(
  dio: Dio(BaseOptions(validateStatus: (_) => true))..httpClientAdapter = ha,
  connector: (ws ?? _FakeWs()).connect,
);

void main() {
  test('signs in with username + password and mints a long-lived token', () async {
    final ha = _FakeHa({
      'GET /auth/providers': _providers,
      'POST /auth/login_flow': (_) => {'type': 'form', 'flow_id': 'F1', 'step_id': 'init'},
      'POST /auth/login_flow/F1': (_) => {'type': 'create_entry', 'result': 'AUTHCODE'},
      'POST /auth/token': (_) => {'access_token': 'SHORT', 'refresh_token': 'REFRESH'},
      'POST /auth/revoke': (_) => {},
      'GET /api/config': (_) => {'external_url': 'https://abc.ui.nabu.casa'},
    });
    final ws = _FakeWs();
    final source = _source(ha, ws);

    final step = await source.login(_base, ' koby ', 'secret');
    expect(step, isA<LoginCode>().having((s) => s.code, 'code', 'AUTHCODE'));

    final start = ha.requests.firstWhere((r) => r.uri.path == '/auth/login_flow');
    expect(start.data['client_id'], '$_base/');
    expect(start.data['handler'], ['homeassistant', null]);
    final creds = ha.requests.firstWhere((r) => r.uri.path == '/auth/login_flow/F1');
    expect(creds.data['username'], 'koby');

    final token = await source.createLongLivedToken(_base, 'AUTHCODE');
    expect(token, 'LONG.LIVED.TOKEN');
    expect(ws.sent.first, {'type': 'auth', 'access_token': 'SHORT'});
    expect(ws.sent[1]['client_name'], 'easyRemote');
    final exchange = ha.requests.firstWhere((r) => r.uri.path == '/auth/token');
    expect(exchange.data['grant_type'], 'authorization_code');
    expect(exchange.contentType, Headers.formUrlEncodedContentType);

    await pumpEventQueue();
    expect(ha.requests.any((r) => r.uri.path == '/auth/revoke'), isTrue);

    expect(await source.externalUrl(_base, token), 'https://abc.ui.nabu.casa');
  });

  test('asks for the two-factor code, then finishes with it', () async {
    final ha = _FakeHa({
      'GET /auth/providers': _providers,
      'POST /auth/login_flow': (_) => {'type': 'form', 'flow_id': 'F2', 'step_id': 'init'},
      'POST /auth/login_flow/F2': (o) => o.data['code'] == '123456'
          ? {'type': 'create_entry', 'result': 'AUTHCODE'}
          : {'type': 'form', 'flow_id': 'F2', 'step_id': 'mfa', 'errors': {}},
    });
    final source = _source(ha);

    expect(
      await source.login(_base, 'koby', 'secret'),
      isA<LoginNeedsMfa>().having((s) => s.flowId, 'flowId', 'F2'),
    );
    expect(
      await source.submitMfa(_base, 'F2', ' 123456 '),
      isA<LoginCode>().having((s) => s.code, 'code', 'AUTHCODE'),
    );
  });

  test('a wrong password is an unauthorized error', () async {
    final ha = _FakeHa({
      'GET /auth/providers': _providers,
      'POST /auth/login_flow': (_) => {'type': 'form', 'flow_id': 'F3', 'step_id': 'init'},
      'POST /auth/login_flow/F3': (_) => {
        'type': 'form',
        'flow_id': 'F3',
        'step_id': 'init',
        'errors': {'base': 'invalid_auth'},
      },
    });

    await expectLater(
      _source(ha).login(_base, 'koby', 'wrong'),
      throwsA(
        isA<AppException>()
            .having((e) => e.type, 'type', AppErrorType.unauthorized)
            .having((e) => e.message, 'message', 'invalid_auth'),
      ),
    );
  });
}
