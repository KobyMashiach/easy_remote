import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Answers like Tuya's cloud, per `METHOD /path` route.
class FakeTuyaCloud implements HttpClientAdapter {
  final Map<String, Object? Function(RequestOptions)> routes;
  final requests = <RequestOptions>[];

  FakeTuyaCloud(this.routes);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final handler = routes['${options.method} ${options.uri.path}'];
    final body = handler == null
        ? {'success': false, 'code': 1108, 'msg': 'uri path invalid'}
        : handler(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, Object?> ok(Object? result) => {'success': true, 'result': result};

Map<String, Object?> token(RequestOptions _) =>
    ok({'access_token': 'TOKEN', 'refresh_token': 'REFRESH', 'expire_time': 7200, 'uid': 'u1'});
