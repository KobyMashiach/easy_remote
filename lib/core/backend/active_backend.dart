import 'package:flutter/foundation.dart';

/// Where the house is controlled through.
enum HomeBackend {
  /// A Home Assistant server at home: everything the app offers.
  homeAssistant,

  /// Smart Life devices straight through Tuya's cloud, no server: timers and
  /// scenes run as Tuya cloud rules. History and device import need Home
  /// Assistant.
  tuya,
}

/// The backend in use, for the screens that differ between the two.
class ActiveBackend {
  ActiveBackend._();

  static final ValueNotifier<HomeBackend> current = ValueNotifier(
    HomeBackend.homeAssistant,
  );

  static bool get isTuya => current.value == HomeBackend.tuya;

  /// Whether timers can be set on a device. Every device can now, IR air
  /// conditioners included (Tuya's rules press their keys: `ir_issue_vii`).
  static bool canSchedule(Object? tuyaCategory) => true;
}
