import 'dart:convert';
import 'dart:io';

import '../../../connection/data/models/server_config_model.dart';
import '../../../dashboard/data/models/dashboard_card_model.dart';
import '../../../dashboard/data/models/room_model.dart';
import '../../../devices/data/models/device_settings_model.dart';
import '../../../home_widgets/data/models/widget_config_model.dart';
import '../../domain/entities/home_snapshot.dart';

/// A home as one line of text (`ER1:` + gzip + base64url), to send in any
/// messaging app. The text around it doesn't matter: the code is found in
/// a whole pasted message.
abstract class HomeShareCodec {
  static const prefix = 'ER1:';
  static final _pattern = RegExp(r'ER1:([A-Za-z0-9_-]+)');

  static String encode(HomeSnapshot home) {
    final json = jsonEncode({
      'config': home.config.toJson(),
      'rooms': [for (final r in home.rooms) r.toJson()],
      'cards': [for (final c in home.cards) c.toJson()],
      'settings': [for (final s in home.settings) s.toJson()],
      'widgets': ?home.widgets?.toJson(),
    });
    return prefix +
        base64Url.encode(gzip.encode(utf8.encode(json))).replaceAll('=', '');
  }

  /// Whether [text] holds a home code.
  static bool contains(String? text) => text != null && _pattern.hasMatch(text);

  /// Throws [FormatException] when there is no valid code in [text].
  static HomeSnapshot decode(String text) {
    final match = _pattern.firstMatch(text);
    if (match == null) throw const FormatException('no code');
    final raw = match.group(1)!;
    final padded = raw.padRight((raw.length + 3) ~/ 4 * 4, '=');
    final Map<String, dynamic> json;
    try {
      json =
          jsonDecode(utf8.decode(gzip.decode(base64Url.decode(padded))))
              as Map<String, dynamic>;
    } catch (e) {
      throw FormatException('bad code: $e');
    }
    List<Map<String, dynamic>> list(String key) =>
        (json[key] as List? ?? const [])
            .whereType<Map>()
            .map(Map<String, dynamic>.from)
            .toList();
    return HomeSnapshot(
      config: ServerConfigModel.fromJson(
        Map<String, dynamic>.from(json['config'] as Map),
      ),
      rooms: list('rooms').map(RoomModel.fromJson).toList(),
      cards: list('cards').map(DashboardCardModel.fromJson).toList(),
      settings: list('settings').map(DeviceSettingsModel.fromJson).toList(),
      widgets: json['widgets'] is Map
          ? WidgetConfigModel.fromJson(
              Map<String, dynamic>.from(json['widgets'] as Map),
            )
          : null,
    );
  }
}
