import 'dart:convert';

/// One data point (DP) of a device's standard instruction set, with its
/// value range.
class TuyaDp {
  final String code;
  final String type;
  final Map<String, Object?> values;

  const TuyaDp({
    required this.code,
    required this.type,
    this.values = const {},
  });

  factory TuyaDp.fromJson(Map<String, dynamic> json) {
    final raw = json['values'];
    Map<String, Object?> values = const {};
    if (raw is String && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map) values = Map<String, Object?>.from(decoded);
      } catch (_) {}
    } else if (raw is Map) {
      values = Map<String, Object?>.from(raw);
    }
    return TuyaDp(
      code: '${json['code']}',
      type: '${json['type']}',
      values: values,
    );
  }

  Map<String, Object?> toJson() => {
    'code': code,
    'type': type,
    'values': jsonEncode(values),
  };

  int get scale => (values['scale'] as num?)?.toInt() ?? 0;
  int? get min => (values['min'] as num?)?.toInt();
  int? get max => (values['max'] as num?)?.toInt();
  int get step => (values['step'] as num?)?.toInt() ?? 1;
  List<String> get range =>
      (values['range'] as List?)?.map((e) => '$e').toList() ?? const [];
}

/// What a device reports (status) and accepts (functions).
class TuyaSpec {
  final Map<String, TuyaDp> functions;
  final Map<String, TuyaDp> status;

  const TuyaSpec({this.functions = const {}, this.status = const {}});

  static const empty = TuyaSpec();

  factory TuyaSpec.fromJson(Map<String, dynamic> json) {
    Map<String, TuyaDp> parse(Object? list) => {
      for (final item in (list as List? ?? const []).whereType<Map>())
        '${item['code']}': TuyaDp.fromJson(Map<String, dynamic>.from(item)),
    };
    return TuyaSpec(
      functions: parse(json['functions']),
      status: parse(json['status']),
    );
  }

  Map<String, Object?> toJson() => {
    'functions': [for (final dp in functions.values) dp.toJson()],
    'status': [for (final dp in status.values) dp.toJson()],
  };

  TuyaDp? dp(String code) => functions[code] ?? status[code];
}

class TuyaDevice {
  final String id;
  final String name;
  final String category;
  final bool online;
  final String productName;

  /// The Smart Life home ("space") the device belongs to.
  final String? ownerId;

  /// The Smart Life user the device belongs to.
  final String? uid;
  final Map<String, Object?> status;

  /// When [status] was read: a countdown in it counts from this moment.
  final DateTime? readAt;

  const TuyaDevice({
    this.readAt,
    this.ownerId,
    this.uid,
    required this.id,
    required this.name,
    required this.category,
    required this.online,
    this.productName = '',
    this.status = const {},
  });

  /// An IR air conditioner learned on a hub (Tuya calls the product 空调).
  bool get isIrAirConditioner => category == 'infrared_ac';

  factory TuyaDevice.fromJson(Map<String, dynamic> json) => TuyaDevice(
    id: '${json['id']}',
    name: '${json['name'] ?? json['product_name'] ?? json['id']}',
    category: '${json['category'] ?? ''}',
    online: json['online'] != false,
    productName: '${json['product_name'] ?? ''}',
    ownerId: json['owner_id'] == null ? null : '${json['owner_id']}',
    uid: json['uid'] == null ? null : '${json['uid']}',
    status: statusMap(json['status']),
    readAt: DateTime.now(),
  );

  static Map<String, Object?> statusMap(Object? list) => {
    for (final item in (list as List? ?? const []).whereType<Map>())
      '${item['code']}': item['value'],
  };

  TuyaDevice copyWith({
    Map<String, Object?>? status,
    bool? online,
    DateTime? readAt,
  }) => TuyaDevice(
    id: id,
    name: name,
    category: category,
    online: online ?? this.online,
    productName: productName,
    ownerId: ownerId,
    uid: uid,
    status: status ?? this.status,
    readAt: readAt ?? this.readAt,
  );
}

/// An air conditioner learned on an IR hub: controlled through the hub,
/// one way, so its state is what the cloud last sent.
class TuyaIrAc {
  final String remoteId;
  final String hubId;
  final String name;

  /// `power` ("0"/"1"), `mode` (0 cool, 1 heat, 2 auto, 3 fan, 4 dry),
  /// `temp`, `wind` (0 auto, 1 low, 2 medium, 3 high).
  final Map<String, int> state;

  const TuyaIrAc({
    required this.remoteId,
    required this.hubId,
    required this.name,
    required this.state,
  });

  TuyaIrAc copyWith(Map<String, int> state) =>
      TuyaIrAc(remoteId: remoteId, hubId: hubId, name: name, state: state);

  static Map<String, int> parseState(Object? json) {
    final map = json is Map ? json : const {};
    int read(String key, int fallback) =>
        int.tryParse('${map[key] ?? ''}') ?? fallback;
    return {
      'power': read('power', 0),
      'mode': read('mode', 0),
      'temp': read('temp', 24),
      'wind': read('wind', 0),
    };
  }
}
