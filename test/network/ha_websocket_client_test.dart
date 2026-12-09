import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:easy_remote/core/network/connection_status.dart';
import 'package:easy_remote/core/network/ha_credentials.dart';
import 'package:easy_remote/core/network/ha_websocket_client.dart';
import 'package:easy_remote/core/network/url_resolver.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_channel/stream_channel.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class _FakeResolver extends UrlResolver {
  _FakeResolver() : super(dio: Dio());
  @override
  Future<String> resolve(HaCredentials credentials) async =>
      credentials.baseUrls.first;
}

/// A fake Home Assistant: answers auth, results and pings like the server.
class _FakeServer {
  final toClient = StreamController<String>();
  final fromClient = StreamController<String>();
  final sent = <Map<String, dynamic>>[];

  _FakeServer() {
    fromClient.stream.listen((raw) {
      final msg = jsonDecode(raw) as Map<String, dynamic>;
      sent.add(msg);
      switch (msg['type']) {
        case 'auth':
          toClient.add(jsonEncode({'type': 'auth_ok'}));
        case 'get_states':
          toClient.add(jsonEncode({
            'id': msg['id'],
            'type': 'result',
            'success': true,
            'result': [
              {'entity_id': 'switch.boiler', 'state': 'off', 'attributes': {}},
            ],
          }));
        default:
          toClient.add(jsonEncode({
            'id': msg['id'],
            'type': 'result',
            'success': true,
            'result': null,
          }));
      }
    });
  }

  WebSocketChannel channel() {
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

void main() {
  test('authenticates, subscribes and correlates results by id', () async {
    final server = _FakeServer();
    final client = HaWebSocketClient(
      resolver: _FakeResolver(),
      connector: (_) => server.channel(),
      status: ConnectionStatusService(),
    );
    await client.start(
      const HaCredentials(baseUrls: ['http://ha.local:8123'], token: 'abc'),
    );
    expect(client.isConnected, isTrue);
    expect(server.sent.first, {'type': 'auth', 'access_token': 'abc'});
    expect(server.sent[1]['type'], 'subscribe_events');

    final states = await client.getStates();
    expect(states.single['entity_id'], 'switch.boiler');

    await client.callService('switch', 'turn_on', target: {'entity_id': 'switch.boiler'});
    final call = server.sent.last;
    expect(call['type'], 'call_service');
    expect(call.containsKey('service_data'), isFalse);
    expect(
      ConnectionStatusService().status.value.state,
      HaConnectionState.connected,
    );
    await client.stop();
  });
}
