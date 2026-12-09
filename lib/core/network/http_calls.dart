import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../errors/app_exception.dart';
import 'ha_credentials.dart';
import 'url_resolver.dart';

/// The Home Assistant REST API, on whichever base URL is reachable now.
/// Used for automation/schedule management and as the fallback when the
/// websocket is down.
class HttpCalls {
  final UrlResolver resolver;
  final Dio _dio;
  HaCredentials? credentials;

  HttpCalls({required this.resolver, Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 6),
              receiveTimeout: const Duration(seconds: 20),
              headers: {'Content-Type': 'application/json'},
            ),
          );

  Future<Response<dynamic>?> get(String path) => _request('GET', path);

  Future<Response<dynamic>?> post(String path, {Object? data}) =>
      _request('POST', path, data: data);

  Future<Response<dynamic>?> delete(String path) => _request('DELETE', path);

  Future<Response<dynamic>?> _request(
    String method,
    String path, {
    Object? data,
    bool retried = false,
  }) async {
    final creds = credentials;
    if (creds == null || !creds.isValid) {
      throw const AppException(AppErrorType.notConfigured);
    }
    final baseUrl = await resolver.resolve(creds);
    try {
      return await _dio.request<dynamic>(
        '$baseUrl$path',
        data: data,
        options: Options(
          method: method,
          headers: {'Authorization': 'Bearer ${creds.token}'},
        ),
      );
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) {
        throw AppException(AppErrorType.unauthorized, message: path);
      }
      if (status == 404) return e.response;
      if (status != null) {
        throw AppException(
          AppErrorType.serverError,
          message: '$status ${e.response?.data}',
        );
      }
      // The connection itself failed: the phone may have left the LAN.
      // Re-resolve once, which falls through to the remote URL.
      debugPrint('HttpCalls $method $path failed on $baseUrl: $e');
      resolver.invalidate();
      if (!retried) {
        return _request(method, path, data: data, retried: true);
      }
      throw AppException(AppErrorType.unreachable, message: '$e');
    }
  }
}
