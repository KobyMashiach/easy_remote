import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../errors/app_exception.dart';

class TuyaCredentials {
  final String baseUrl;
  final String accessId;
  final String accessSecret;

  const TuyaCredentials({
    required this.baseUrl,
    required this.accessId,
    required this.accessSecret,
  });
}

/// Tuya's cloud OpenAPI: every request is signed with the project's Access
/// Secret (HMAC-SHA256), and carries a project token fetched on demand.
class TuyaApi {
  final Dio _dio;
  final int Function() _clock;

  TuyaApi({Dio? dio, int Function()? clock})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 8),
              receiveTimeout: const Duration(seconds: 15),
              validateStatus: (_) => true,
            ),
          ),
      _clock = clock ?? (() => DateTime.now().millisecondsSinceEpoch);

  TuyaCredentials? _credentials;
  String? _accessToken;
  String? _refreshToken;
  int _expiresAt = 0;

  TuyaCredentials? get credentials => _credentials;

  set credentials(TuyaCredentials? value) {
    _credentials = value;
    _accessToken = null;
    _refreshToken = null;
    _expiresAt = 0;
  }

  static const _tokenExpired = {1010, 1011};
  static const _badKeys = {1004, 1005, 2009};

  Future<dynamic> get(String path, {Map<String, String>? query}) =>
      _request('GET', path, query: query);

  Future<dynamic> post(String path, Map<String, Object?> body) =>
      _request('POST', path, body: body);

  Future<dynamic> delete(String path, {Map<String, String>? query}) =>
      _request('DELETE', path, query: query);

  Future<dynamic> put(String path, Map<String, Object?> body) =>
      _request('PUT', path, body: body);

  Future<dynamic> putQuery(
    String path, {
    required Map<String, String> query,
    required Map<String, Object?> body,
  }) => _request('PUT', path, query: query, body: body);

  Future<dynamic> _request(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, Object?>? body,
    bool retry = true,
  }) async {
    final token = await _token();
    try {
      return await _send(
        method,
        path,
        query: query,
        body: body,
        accessToken: token,
      );
    } on _TuyaError catch (e) {
      if (retry && _tokenExpired.contains(e.code)) {
        _accessToken = null;
        _expiresAt = 0;
        return _request(method, path, query: query, body: body, retry: false);
      }
      throw e.toAppException();
    }
  }

  Future<String> _token() async {
    final token = _accessToken;
    if (token != null && _clock() < _expiresAt - 60000) return token;
    final refresh = _refreshToken;
    Map<String, dynamic>? result;
    if (refresh != null) {
      try {
        result =
            await _send('GET', '/v1.0/token/$refresh') as Map<String, dynamic>?;
      } catch (e) {
        debugPrint('TuyaApi refresh: $e');
      }
    }
    try {
      result ??=
          await _send('GET', '/v1.0/token', query: const {'grant_type': '1'})
              as Map<String, dynamic>?;
    } on _TuyaError catch (e) {
      throw e.toAppException();
    }
    final access = result?['access_token'];
    if (access is! String) {
      throw const AppException(AppErrorType.invalidResponse, message: 'token');
    }
    _accessToken = access;
    _refreshToken = result?['refresh_token'] as String?;
    _expiresAt =
        _clock() + ((result?['expire_time'] as num?)?.toInt() ?? 7200) * 1000;
    return access;
  }

  Future<dynamic> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, Object?>? body,
    String accessToken = '',
  }) async {
    final creds = _credentials;
    if (creds == null) throw const AppException(AppErrorType.notConfigured);
    final url = pathWithQuery(path, query);
    final payload = body == null || body.isEmpty ? '' : jsonEncode(body);
    final t = _clock();
    final headers = {
      'client_id': creds.accessId,
      'sign': sign(
        accessId: creds.accessId,
        secret: creds.accessSecret,
        accessToken: accessToken,
        t: t,
        method: method,
        body: payload,
        url: url,
      ),
      'sign_method': 'HMAC-SHA256',
      't': '$t',
      'access_token': accessToken,
      'lang': 'en',
    };
    final Response<dynamic> response;
    try {
      response = await _dio.request<dynamic>(
        '${creds.baseUrl}$url',
        data: payload.isEmpty ? null : payload,
        options: Options(
          method: method,
          headers: headers,
          contentType: Headers.jsonContentType,
        ),
      );
    } on DioException catch (e) {
      throw AppException(
        e.type == DioExceptionType.connectionTimeout ||
                e.type == DioExceptionType.receiveTimeout
            ? AppErrorType.timeout
            : AppErrorType.unreachable,
        message: 'tuya:net:$e',
      );
    }
    final data = response.data is String
        ? jsonDecode(response.data as String)
        : response.data;
    if (data is! Map) {
      throw AppException(
        AppErrorType.invalidResponse,
        message: '${response.statusCode}',
      );
    }
    if (data['success'] != true) {
      throw _TuyaError((data['code'] as num?)?.toInt() ?? -1, '${data['msg']}');
    }
    return data['result'];
  }

  /// The path and its query, keys sorted: the form both sent and signed.
  static String pathWithQuery(String path, Map<String, String>? query) {
    if (query == null || query.isEmpty) return path;
    final keys = query.keys.toList()..sort();
    return '$path?${keys.map((k) => '$k=${query[k]}').join('&')}';
  }

  /// Tuya's request signature: HMAC-SHA256, upper-case hex, over the client
  /// id, the token (empty when fetching one), the time and the request.
  static String sign({
    required String accessId,
    required String secret,
    required String accessToken,
    required int t,
    required String method,
    required String body,
    required String url,
  }) {
    final bodyHash = sha256.convert(utf8.encode(body)).toString();
    final stringToSign = '$method\n$bodyHash\n\n$url';
    final message = '$accessId$accessToken$t$stringToSign';
    return Hmac(
      sha256,
      utf8.encode(secret),
    ).convert(utf8.encode(message)).toString().toUpperCase();
  }
}

class _TuyaError implements Exception {
  final int code;
  final String msg;

  _TuyaError(this.code, this.msg);

  AppException toAppException() => AppException(
    TuyaApi._badKeys.contains(code)
        ? AppErrorType.unauthorized
        : AppErrorType.serverError,
    message: 'tuya:$code:$msg',
  );
}
