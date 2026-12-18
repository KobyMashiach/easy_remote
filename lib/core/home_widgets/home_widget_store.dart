import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

import '../network/ha_credentials.dart';
import '../tuya/tuya_api.dart';

/// The app's side of docs/home_widgets_contract.md: everything the native
/// widgets read is written here, and nowhere else.
class HomeWidgetStore {
  static final HomeWidgetStore _instance = HomeWidgetStore._();
  factory HomeWidgetStore() => _instance;
  HomeWidgetStore._();

  static const appGroupId = 'group.com.KHEasyDev.easy_remote';
  static const _androidPackage = 'com.example.easy_remote.widgets';

  static const listWidget = (
    'ListWidget',
    '$_androidPackage.ListWidgetReceiver',
  );
  static const gridWidget = (
    'GridWidget',
    '$_androidPackage.GridWidgetReceiver',
  );
  static const boilerWidget = (
    'BoilerWidget',
    '$_androidPackage.BoilerWidgetReceiver',
  );

  static const compactWidget = (
    'CompactWidget',
    '$_androidPackage.CompactWidgetReceiver',
  );
  static const tami4Widget = (
    'Tami4Widget',
    '$_androidPackage.Tami4WidgetReceiver',
  );
  static const tvWidget = ('TvWidget', '$_androidPackage.TvWidgetReceiver');

  static bool get _supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  Future<void> init() async {
    if (!_supported) return;
    await HomeWidget.setAppGroupId(appGroupId);
  }

  /// Home Assistant: the widgets call its REST API.
  Future<void> saveCredentials(HaCredentials? credentials) async {
    await _save('er_backend', 'ha');
    await _save('er_base_urls', jsonEncode(credentials?.baseUrls ?? const []));
    await _save('er_token', credentials?.token ?? '');
    await _save('er_tuya', null);
    await refreshAll();
  }

  /// Smart Life without Home Assistant: the widgets call Tuya's cloud.
  Future<void> saveTuya(TuyaCredentials credentials) async {
    await _save('er_backend', 'tuya');
    await _save('er_base_urls', '[]');
    await _save('er_token', '');
    await _save(
      'er_tuya',
      jsonEncode({
        'base_url': credentials.baseUrl,
        'access_id': credentials.accessId,
        'access_secret': credentials.accessSecret,
      }),
    );
    await _save('er_tuya_token', null);
    await refreshAll();
  }

  Future<void> saveList(List<Map<String, Object?>> devices) =>
      _save('er_list_devices', jsonEncode(devices));

  Future<void> saveGrid(List<Map<String, Object?>> devices) =>
      _save('er_grid_devices', jsonEncode(devices));

  Future<void> saveBoiler(Map<String, Object?>? boiler) =>
      _save('er_boiler', boiler == null ? null : jsonEncode(boiler));

  /// Tami4 Edge quick button. The native side rewrites `er_tami4` when
  /// Strauss rotates the token, and caches its session in `er_tami4_session`.
  Future<void> saveTami4(String? refreshToken) async {
    await _save(
      'er_tami4',
      refreshToken == null ? null : jsonEncode({'refresh_token': refreshToken}),
    );
    await _save('er_tami4_session', null);
    await refresh(tami4Widget);
  }

  Future<bool> hasTami4() async => await _read('er_tami4') != null;

  /// TV quick button: the MAC address the native side sends Wake-on-LAN to.
  Future<void> saveTv(String? mac) async {
    await _save('er_tv', mac == null ? null : jsonEncode({'mac': mac}));
    await refresh(tvWidget);
  }

  Future<String?> tvMac() async {
    final raw = await _read('er_tv');
    if (raw == null) return null;
    try {
      final decoded = jsonDecode(raw);
      final mac = decoded is Map ? decoded['mac'] : null;
      return mac is String && mac.isNotEmpty ? mac : null;
    } on FormatException {
      return null;
    }
  }

  Future<void> refreshAll() async {
    for (final widget in [
      listWidget,
      gridWidget,
      boilerWidget,
      compactWidget,
    ]) {
      await refresh(widget);
    }
  }

  Future<void> refresh((String, String) widget) async {
    if (!_supported) return;
    try {
      await HomeWidget.updateWidget(
        iOSName: widget.$1,
        qualifiedAndroidName: widget.$2,
      );
    } catch (e) {
      debugPrint('HomeWidgetStore: refresh ${widget.$1} failed: $e');
    }
  }

  Future<String?> _read(String key) async {
    if (!_supported) return null;
    try {
      final value = await HomeWidget.getWidgetData<String>(key);
      return value == null || value.isEmpty ? null : value;
    } catch (e) {
      debugPrint('HomeWidgetStore: read $key failed: $e');
      return null;
    }
  }

  Future<void> _save(String key, String? value) async {
    if (!_supported) return;
    try {
      await HomeWidget.saveWidgetData<String>(key, value);
    } catch (e) {
      debugPrint('HomeWidgetStore: save $key failed: $e');
    }
  }
}
