import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:home_widget/home_widget.dart';

import '../utils/routing/routing.dart';

/// Opens the device a home-screen widget's tap pointed at:
/// `easyremote://device?entity=<entity_id>`.
class HomeWidgetLaunch {
  static StreamSubscription<Uri?>? _clicks;

  static Future<void> listen(GoRouter router) async {
    if (kIsWeb ||
        !(defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS)) {
      return;
    }
    try {
      _open(router, await HomeWidget.initiallyLaunchedFromHomeWidget());
      _clicks ??= HomeWidget.widgetClicked.listen((uri) => _open(router, uri));
    } catch (e) {
      debugPrint('HomeWidgetLaunch: $e');
    }
  }

  static void _open(GoRouter router, Uri? uri) {
    if (uri == null || uri.host != 'device') return;
    final entity = uri.queryParameters['entity'];
    if (entity == null || entity.isEmpty) return;
    router.go(Routing.home);
    router.pushNamed(Routing.device, queryParameters: {'entity': entity});
  }
}
