/// A Home Assistant entity as last reported by the server.
class HaEntity {
  final String entityId;
  final String state;
  final Map<String, Object?> attributes;
  final DateTime? lastChanged;

  const HaEntity({
    required this.entityId,
    required this.state,
    this.attributes = const {},
    this.lastChanged,
  });

  factory HaEntity.fromJson(Map<String, dynamic> json) => HaEntity(
    entityId: json['entity_id'] as String,
    state: '${json['state']}',
    attributes: Map<String, Object?>.from(
      (json['attributes'] as Map?) ?? const {},
    ),
    lastChanged: DateTime.tryParse('${json['last_changed']}'),
  );

  String get domain => entityId.split('.').first;
  String get objectId => entityId.split('.').skip(1).join('.');

  String get friendlyName =>
      (attributes['friendly_name'] as String?)?.trim().isNotEmpty == true
      ? attributes['friendly_name'] as String
      : objectId.replaceAll('_', ' ');

  int get supportedFeatures =>
      (attributes['supported_features'] as num?)?.toInt() ?? 0;

  bool supports(int feature) => supportedFeatures & feature != 0;

  bool get isAvailable => state != 'unavailable' && state != 'unknown';

  static const _inactiveStates = {
    'off',
    'closed',
    'unavailable',
    'unknown',
    'idle',
    'standby',
    'locked',
  };

  bool get isActive => !_inactiveStates.contains(state);

  /// Whether a plain on/off toggle means something for this entity.
  bool get isToggleable => const {
    'switch',
    'light',
    'fan',
    'input_boolean',
    'climate',
    'water_heater',
    'cover',
    'media_player',
    'humidifier',
    'automation',
    'remote',
  }.contains(domain);

  double? numberAttribute(String key) => (attributes[key] as num?)?.toDouble();

  List<String> listAttribute(String key) =>
      (attributes[key] as List?)?.map((e) => '$e').toList() ?? const [];

  HaEntity copyWith({String? state, Map<String, Object?>? attributes}) =>
      HaEntity(
        entityId: entityId,
        state: state ?? this.state,
        attributes: attributes ?? this.attributes,
        lastChanged: lastChanged,
      );
}
