import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/ha_credentials.dart';

/// The result of one login-flow step: an authorization code, or a request
/// for the two-factor code.
sealed class LoginStep {
  const LoginStep();
}

class LoginCode extends LoginStep {
  final String code;
  const LoginCode(this.code);
}

class LoginNeedsMfa extends LoginStep {
  final String flowId;
  const LoginNeedsMfa(this.flowId);
}

abstract class HaAuthRemoteDataSource {
  Future<LoginStep> login(String baseUrl, String username, String password);
  Future<LoginStep> submitMfa(String baseUrl, String flowId, String code);

  /// Turns an authorization code into a long-lived access token named
  /// "easyRemote" — the one the user would otherwise create by hand — and
  /// signs the short-lived session out again.
  Future<String> createLongLivedToken(String baseUrl, String authCode);

  /// The server's own external URL (Nabu Casa / a configured domain), if
  /// it has one, to use as the remote address.
  Future<String?> externalUrl(String baseUrl, String token);
}

/// Home Assistant's login flow, the same one its web UI signs in with:
/// the client id is the server's own origin, so no redirect page is needed.
class HaAuthRemoteDataSourceImpl implements HaAuthRemoteDataSource {
  final Dio _dio;
  final WebSocketChannel Function(Uri) _connect;

  HaAuthRemoteDataSourceImpl({
    Dio? dio,
    WebSocketChannel Function(Uri)? connector,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               connectTimeout: const Duration(seconds: 6),
               receiveTimeout: const Duration(seconds: 15),
               validateStatus: (_) => true,
             ),
           ),
       _connect = connector ?? WebSocketChannel.connect;

  static const tokenName = 'easyRemote';
  static const tokenLifespanDays = 3650;

  String _clientId(String base) => '$base/';

  Future<Map<String, dynamic>> _json(Future<Response<dynamic>> request) async {
    final Response<dynamic> response;
    try {
      response = await request;
    } on DioException catch (e) {
      throw AppException(AppErrorType.unreachable, message: '$e');
    }
    final data = response.data is String
        ? jsonDecode(response.data as String)
        : response.data;
    if (data is! Map) {
      throw AppException(
        AppErrorType.invalidResponse,
        message: '${response.statusCode} $data',
      );
    }
    return Map<String, dynamic>.from(data);
  }

  LoginStep _step(Map<String, dynamic> json) {
    switch (json['type']) {
      case 'create_entry':
        return LoginCode('${json['result']}');
      case 'form' when (json['errors'] as Map?)?.isNotEmpty ?? false:
        throw AppException(
          AppErrorType.unauthorized,
          message: '${(json['errors'] as Map).values.first}',
        );
      case 'form' when json['step_id'] == 'mfa':
        return LoginNeedsMfa('${json['flow_id']}');
      case 'abort':
        throw AppException(
          AppErrorType.unauthorized,
          message: '${json['reason']}',
        );
      default:
        throw AppException(AppErrorType.invalidResponse, message: '$json');
    }
  }

  @override
  Future<LoginStep> login(
    String baseUrl,
    String username,
    String password,
  ) async {
    final providers = await _json(_dio.get('$baseUrl/auth/providers'));
    final list = providers['providers'] ?? providers;
    final provider = (list is List ? list : const [])
        .whereType<Map>()
        .firstWhere(
          (p) => p['type'] == 'homeassistant',
          orElse: () => const {'type': 'homeassistant', 'id': null},
        );
    final flow = await _json(
      _dio.post(
        '$baseUrl/auth/login_flow',
        data: {
          'client_id': _clientId(baseUrl),
          'handler': [provider['type'], provider['id']],
          'redirect_uri': '$baseUrl/?auth_callback=1',
        },
      ),
    );
    final flowId = flow['flow_id'];
    if (flowId == null) {
      throw AppException(AppErrorType.invalidResponse, message: '$flow');
    }
    return _step(
      await _json(
        _dio.post(
          '$baseUrl/auth/login_flow/$flowId',
          data: {
            'username': username.trim(),
            'password': password,
            'client_id': _clientId(baseUrl),
          },
        ),
      ),
    );
  }

  @override
  Future<LoginStep> submitMfa(
    String baseUrl,
    String flowId,
    String code,
  ) async => _step(
    await _json(
      _dio.post(
        '$baseUrl/auth/login_flow/$flowId',
        data: {
          'code': code.trim(),
          'client_id': _clientId(baseUrl),
        },
      ),
    ),
  );

  @override
  Future<String> createLongLivedToken(String baseUrl, String authCode) async {
    final tokens = await _json(
      _dio.post(
        '$baseUrl/auth/token',
        data: {
          'grant_type': 'authorization_code',
          'code': authCode,
          'client_id': _clientId(baseUrl),
        },
        options: Options(contentType: Headers.formUrlEncodedContentType),
      ),
    );
    final access = tokens['access_token'];
    if (access is! String) {
      throw AppException(AppErrorType.unauthorized, message: '$tokens');
    }
    final longLived = await _requestLongLived(baseUrl, access);
    if (tokens['refresh_token'] case final String refresh) {
      unawaited(
        _dio
            .post(
              '$baseUrl/auth/revoke',
              data: {'token': refresh},
              options: Options(contentType: Headers.formUrlEncodedContentType),
            )
            .then((_) {}, onError: (Object e) => debugPrint('revoke: $e')),
      );
    }
    return longLived;
  }

  /// Long-lived tokens are only minted over the websocket.
  Future<String> _requestLongLived(String baseUrl, String accessToken) async {
    final channel = _connect(Uri.parse(HaCredentials.websocketUrl(baseUrl)));
    final result = Completer<String>();
    final sub = channel.stream.listen(
      (raw) {
        final msg = jsonDecode(raw as String) as Map<String, dynamic>;
        switch (msg['type']) {
          case 'auth_required':
            channel.sink.add(
              jsonEncode({'type': 'auth', 'access_token': accessToken}),
            );
          case 'auth_ok':
            channel.sink.add(
              jsonEncode({
                'id': 1,
                'type': 'auth/long_lived_access_token',
                'client_name': tokenName,
                'lifespan': tokenLifespanDays,
              }),
            );
          case 'auth_invalid':
            result.completeError(const AppException(AppErrorType.unauthorized));
          case 'result' when msg['id'] == 1:
            if (msg['success'] == true && msg['result'] is String) {
              result.complete(msg['result'] as String);
            } else {
              result.completeError(
                AppException(
                  AppErrorType.serverError,
                  message: '${msg['error']}',
                ),
              );
            }
        }
      },
      onError: (Object e) {
        if (!result.isCompleted) {
          result.completeError(
            AppException(AppErrorType.unreachable, message: '$e'),
          );
        }
      },
    );
    try {
      return await result.future.timeout(const Duration(seconds: 15));
    } finally {
      await sub.cancel();
      await channel.sink.close();
    }
  }

  @override
  Future<String?> externalUrl(String baseUrl, String token) async {
    try {
      final config = await _json(
        _dio.get(
          '$baseUrl/api/config',
          options: Options(headers: {'Authorization': 'Bearer $token'}),
        ),
      );
      final url = config['external_url'];
      return url is String && url.startsWith('http') ? url : null;
    } catch (e) {
      debugPrint('externalUrl: $e');
      return null;
    }
  }
}
