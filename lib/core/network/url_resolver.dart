import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../errors/app_exception.dart';
import 'ha_credentials.dart';

/// Picks the first reachable Home Assistant URL: the LAN address when the
/// phone is home, the remote one otherwise. The probe hits `GET /api/`,
/// which also proves the token is valid.
class UrlResolver {
  final Dio _probe;

  UrlResolver({Dio? dio})
    : _probe =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 4),
              receiveTimeout: const Duration(seconds: 4),
              validateStatus: (_) => true,
            ),
          );

  String? _active;
  String? get active => _active;

  void invalidate() => _active = null;

  Future<String> resolve(HaCredentials credentials) async {
    if (!credentials.isValid) {
      throw const AppException(AppErrorType.notConfigured);
    }
    if (_active case final url? when credentials.baseUrls.contains(url)) {
      return url;
    }
    var sawUnauthorized = false;
    for (final url in credentials.baseUrls) {
      try {
        final response = await _probe.get(
          '$url/api/',
          options: Options(
            headers: {'Authorization': 'Bearer ${credentials.token}'},
          ),
        );
        if (response.statusCode == 200) {
          return _active = url;
        }
        if (response.statusCode == 401 || response.statusCode == 403) {
          sawUnauthorized = true;
        }
      } catch (e) {
        debugPrint('UrlResolver: $url unreachable: $e');
      }
    }
    throw AppException(
      sawUnauthorized ? AppErrorType.unauthorized : AppErrorType.unreachable,
      message: credentials.baseUrls.join(', '),
    );
  }
}
