/// How the app renders an entity: which control screen opens and which
/// icon it wears. Derived from the domain and device class, overridable per
/// device in the dashboard (a `switch` wired to a boiler is a [boiler]).
enum DeviceKind {
  boiler,
  climate,
  light,
  cover,
  fan,
  plug,
  switcher,
  irHub,
  sensor,
  generic
  ;

  String get widgetIcon => switch (this) {
    boiler => 'boiler',
    climate => 'climate',
    light => 'light',
    cover => 'cover',
    fan => 'fan',
    plug => 'plug',
    switcher => 'switch',
    _ => 'generic',
  };
}

/// The kind an entity is shown as: the user's choice if they made one,
/// otherwise read from its domain and device class.
DeviceKind deviceKindOf(
  String entityId, {
  String? deviceClass,
  String? override,
}) {
  if (override != null) {
    final chosen = DeviceKind.values.asNameMap()[override];
    if (chosen != null) return chosen;
  }
  final domain = entityId.split('.').first;
  final objectId = entityId.toLowerCase();
  return switch (domain) {
    'water_heater' => DeviceKind.boiler,
    'climate' => DeviceKind.climate,
    'light' => DeviceKind.light,
    'cover' => DeviceKind.cover,
    'fan' => DeviceKind.fan,
    'remote' => DeviceKind.irHub,
    'sensor' || 'binary_sensor' => DeviceKind.sensor,
    'switch'
        when objectId.contains('boiler') ||
            objectId.contains('dud') ||
            deviceClass == 'boiler' =>
      DeviceKind.boiler,
    'switch' when deviceClass == 'outlet' => DeviceKind.plug,
    'switch' || 'input_boolean' => DeviceKind.switcher,
    _ => DeviceKind.generic,
  };
}
