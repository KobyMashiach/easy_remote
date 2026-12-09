/// Where existing devices are brought in from, and how Home Assistant
/// takes them over.
enum ImportSource {
  /// Tuya / Smart Life cloud, via HA's official Tuya integration
  /// (user code + QR scan in the Smart Life app).
  tuya,

  /// Google Home, via Matter multi-admin sharing (a pairing code from the
  /// Google Home app; the device stays in Google Home too).
  googleHome,

  /// Apple Home, Matter accessories (a pairing code from the Home app).
  appleHomeMatter,

  /// Apple Home, classic HomeKit accessories, via HA's HomeKit Controller
  /// (the accessory must be removed from the Home app first).
  appleHomeKit
  ;

  /// The HA integration whose config flow runs this import, or null for
  /// Matter sharing, which is a websocket command rather than a flow.
  String? get flowHandler => switch (this) {
    tuya => 'tuya',
    appleHomeKit => 'homekit_controller',
    googleHome || appleHomeMatter => null,
  };

  bool get usesMatterCode => flowHandler == null;
}
