/// What the 1x1 quick-button widgets are set up with.
class WidgetShortcutsEntity {
  /// Whether a Tami4 Edge refresh token is stored. The token itself is never
  /// read back into the app.
  final bool tami4Configured;

  /// The TV's MAC address as `AA:BB:CC:DD:EE:FF`, or null.
  final String? tvMac;

  const WidgetShortcutsEntity({this.tami4Configured = false, this.tvMac});
}
