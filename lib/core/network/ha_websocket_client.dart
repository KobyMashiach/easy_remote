import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../errors/app_exception.dart';
import 'connection_status.dart';
import 'ha_credentials.dart';
import 'url_resolver.dart';

typedef WebSocketConnector = WebSocketChannel Function(Uri uri);

/// A single long-lived connection to the Home Assistant WebSocket API.
///
/// It authenticates, subscribes to `state_changed`, correlates every
/// command with its result by id, keeps the line alive with pings, and
/// reconnects with exponential backoff — re-resolving the base URL each
/// time, so leaving the house moves it from the LAN address to the remote
/// one on its own.
class HaWebSocketClient {
  final UrlResolver resolver;
  final WebSocketConnector _connect;
  final ConnectionStatusService _status;

  HaWebSocketClient({
    required this.resolver,
    WebSocketConnector? connector,
    ConnectionStatusService? status,
  }) : _connect = connector ?? WebSocketChannel.connect,
       _status = status ?? ConnectionStatusService();

  static const _pingInterval = Duration(seconds: 25);
  static const _commandTimeout = Duration(seconds: 15);
  static const _maxBackoff = Duration(seconds: 30);

  HaCredentials? _credentials;
  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _subscription;
  Timer? _pingTimer;
  Timer? _reconnectTimer;
  int _attempt = 0;
  int _nextId = 1;
  bool _stopped = true;
  bool _authenticated = false;
  Completer<void>? _authCompleter;

  final Map<int, Completer<dynamic>> _pending = {};
  final _stateChanges = StreamController<Map<String, dynamic>>.broadcast();
  final _ready = StreamController<void>.broadcast();

  /// `{entity_id, old_state, new_state}` for every state change.
  Stream<Map<String, dynamic>> get stateChanges => _stateChanges.stream;

  /// Fires after every successful (re)connection, once subscribed.
  Stream<void> get onReady => _ready.stream;

  bool get isConnected => _authenticated;

  Future<void> start(HaCredentials credentials) async {
    _credentials = credentials;
    _stopped = false;
    _attempt = 0;
    resolver.invalidate();
    await _open();
  }

  Future<void> stop() async {
    _stopped = true;
    _reconnectTimer?.cancel();
    await _teardown();
    _status.status.value = HaConnectionStatus.disconnected;
  }

  Future<void> reconnectNow() async {
    if (_stopped || _credentials == null) return;
    _reconnectTimer?.cancel();
    _attempt = 0;
    resolver.invalidate();
    await _teardown();
    await _open();
  }

  Future<void> _open() async {
    final credentials = _credentials;
    if (credentials == null || _stopped) return;
    _status.status.value = const HaConnectionStatus(
      state: HaConnectionState.connecting,
    );
    try {
      final baseUrl = await resolver.resolve(credentials);
      final channel = _connect(Uri.parse(HaCredentials.websocketUrl(baseUrl)));
      await channel.ready;
      _channel = channel;
      _authCompleter = Completer<void>();
      _subscription = channel.stream.listen(
        _onMessage,
        onDone: _onClosed,
        onError: (Object e) {
          debugPrint('HA websocket error: $e');
          _onClosed();
        },
        cancelOnError: true,
      );
      await _authCompleter!.future.timeout(_commandTimeout);
      await send({'type': 'subscribe_events', 'event_type': 'state_changed'});
      _attempt = 0;
      _startPing();
      _status.status.value = HaConnectionStatus(
        state: HaConnectionState.connected,
        activeBaseUrl: baseUrl,
        isRemote: credentials.baseUrls.indexOf(baseUrl) > 0,
      );
      _ready.add(null);
    } on AppException catch (e) {
      debugPrint('HA websocket connect failed: $e');
      await _teardown();
      if (e.type == AppErrorType.unauthorized) {
        _status.status.value = const HaConnectionStatus(
          state: HaConnectionState.authFailed,
        );
        return;
      }
      _scheduleReconnect();
    } catch (e) {
      debugPrint('HA websocket connect failed: $e');
      await _teardown();
      _scheduleReconnect();
    }
  }

  void _onMessage(dynamic raw) {
    final Object? decoded;
    try {
      decoded = jsonDecode(raw as String);
    } catch (e) {
      debugPrint('HA websocket: undecodable frame: $e');
      return;
    }
    // HA may coalesce several messages into one JSON array frame.
    final messages = decoded is List ? decoded : [decoded];
    for (final message in messages.whereType<Map<String, dynamic>>()) {
      _handle(message);
    }
  }

  void _handle(Map<String, dynamic> message) {
    switch (message['type']) {
      case 'auth_required':
        _channel?.sink.add(
          jsonEncode({'type': 'auth', 'access_token': _credentials?.token}),
        );
      case 'auth_ok':
        _authenticated = true;
        _authCompleter?.complete();
      case 'auth_invalid':
        _authCompleter?.completeError(
          AppException(
            AppErrorType.unauthorized,
            message: '${message['message']}',
          ),
        );
      case 'event':
        final event = message['event'];
        if (event is Map<String, dynamic> &&
            event['event_type'] == 'state_changed' &&
            event['data'] is Map<String, dynamic>) {
          _stateChanges.add(event['data'] as Map<String, dynamic>);
        }
      case 'result' || 'pong':
        final completer = _pending.remove(message['id']);
        if (completer == null) return;
        if (message['type'] == 'pong' || message['success'] == true) {
          completer.complete(message['result']);
        } else {
          final error = message['error'];
          completer.completeError(
            AppException(
              AppErrorType.serverError,
              message: error is Map
                  ? '${error['code']}: ${error['message']}'
                  : '$error',
            ),
          );
        }
    }
  }

  /// Sends a command and completes with its `result`.
  Future<dynamic> send(Map<String, dynamic> command) {
    final channel = _channel;
    if (channel == null || !_authenticated) {
      return Future.error(const AppException(AppErrorType.unreachable));
    }
    final id = _nextId++;
    final completer = Completer<dynamic>();
    _pending[id] = completer;
    channel.sink.add(jsonEncode({...command, 'id': id}));
    return completer.future.timeout(
      _commandTimeout,
      onTimeout: () {
        _pending.remove(id);
        throw const AppException(AppErrorType.timeout);
      },
    );
  }

  Future<List<Map<String, dynamic>>> getStates() async {
    final result = await send({'type': 'get_states'});
    return (result as List).cast<Map<String, dynamic>>();
  }

  Future<void> callService(
    String domain,
    String service, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? target,
  }) async {
    await send({
      'type': 'call_service',
      'domain': domain,
      'service': service,
      'service_data': ?data,
      'target': ?target,
    });
  }

  void _startPing() {
    _pingTimer?.cancel();
    _pingTimer = Timer.periodic(_pingInterval, (_) async {
      try {
        await send({'type': 'ping'});
      } catch (e) {
        debugPrint('HA websocket ping failed: $e');
        _onClosed();
      }
    });
  }

  void _onClosed() {
    if (_channel == null) return;
    unawaited(_teardown().then((_) => _scheduleReconnect()));
  }

  void _scheduleReconnect() {
    if (_stopped) return;
    _status.status.value = const HaConnectionStatus(
      state: HaConnectionState.disconnected,
    );
    resolver.invalidate();
    final seconds = min(_maxBackoff.inSeconds, pow(2, _attempt).toInt());
    _attempt++;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(seconds: seconds), _open);
  }

  Future<void> _teardown() async {
    _pingTimer?.cancel();
    _authenticated = false;
    final channel = _channel;
    _channel = null;
    await _subscription?.cancel();
    _subscription = null;
    for (final completer in _pending.values) {
      if (!completer.isCompleted) {
        completer.completeError(const AppException(AppErrorType.unreachable));
      }
    }
    _pending.clear();
    if (_authCompleter case final c? when !c.isCompleted) {
      c.completeError(const AppException(AppErrorType.unreachable));
    }
    await channel?.sink.close();
  }

  Future<void> dispose() async {
    await stop();
    await _stateChanges.close();
    await _ready.close();
  }
}
