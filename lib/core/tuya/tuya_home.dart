import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:hive_ce/hive.dart';

import '../errors/app_exception.dart';
import '../network/connection_status.dart';
import 'tuya_api.dart';
import 'tuya_models.dart';

/// Where device specifications are kept between launches: they never
/// change, and fetching them costs one API call per device.
abstract class TuyaSpecStore {
  Future<String?> read(String deviceId);
  Future<void> write(String deviceId, String json);
}

class HiveTuyaSpecStore implements TuyaSpecStore {
  static const boxName = 'tuyaSpecBox';

  Future<Box<String>> _box() async => Hive.isBoxOpen(boxName)
      ? Hive.box<String>(boxName)
      : Hive.openBox<String>(boxName);

  @override
  Future<String?> read(String deviceId) async => (await _box()).get(deviceId);

  @override
  Future<void> write(String deviceId, String json) async =>
      (await _box()).put(deviceId, json);
}

class MemoryTuyaSpecStore implements TuyaSpecStore {
  final map = <String, String>{};

  @override
  Future<String?> read(String deviceId) async => map[deviceId];

  @override
  Future<void> write(String deviceId, String json) async =>
      map[deviceId] = json;
}

/// The Smart Life home as seen through Tuya's cloud: the devices of the
/// linked app account, their state, and the air conditioners learned on IR
/// hubs. Tuya's cloud does not push to apps, so the state is polled while
/// the app is in the foreground, and refreshed right after each command.
class TuyaHome {
  final TuyaApi api;
  final TuyaSpecStore specStore;
  final Duration pollEvery;

  TuyaHome({
    required this.api,
    TuyaSpecStore? specStore,
    this.pollEvery = const Duration(seconds: 10),
  }) : specStore = specStore ?? HiveTuyaSpecStore();

  static const irHubCategories = {'wnykq', 'hwktwkq'};
  static const _acCategoryId = 5;

  final Map<String, TuyaDevice> devices = {};
  final Map<String, TuyaSpec> specs = {};
  final Map<String, TuyaIrAc> airConditioners = {};

  /// Why IR air conditioners can't be controlled, when Tuya refuses the IR
  /// API (the project lacks "IR Control Hub Open Service"); null when fine.
  String? irProblem;

  /// IR hubs: by category, or by product name ("universal remote").
  static bool isIrHub(TuyaDevice d) =>
      irHubCategories.contains(d.category) ||
      d.productName.contains('遥控') ||
      d.productName.toLowerCase().contains('ir remote');
  final Set<String> _irHubsScanned = {};
  final Map<String, DateTime> _irRetryAt = {};
  DateTime? _acSearchAt;

  final _updates = StreamController<void>.broadcast();
  final _ready = StreamController<void>.broadcast();

  /// Fires whenever any device's state may have changed.
  Stream<void> get updates => _updates.stream;

  /// Fires after (re)starting: the moment to read all states again.
  Stream<void> get onReady => _ready.stream;

  Timer? _poll;
  AppLifecycleListener? _lifecycle;
  bool _running = false;
  bool get isRunning => _running;

  void _status(HaConnectionState state) {
    ConnectionStatusService().status.value = HaConnectionStatus(
      state: state,
      activeBaseUrl: api.credentials?.baseUrl,
      isRemote: true,
    );
  }

  Future<void> start(TuyaCredentials credentials) async {
    await stop();
    api.credentials = credentials;
    _running = true;
    _status(HaConnectionState.connecting);
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (_running) unawaited(_refreshQuietly().then((_) => _schedule()));
      },
      onHide: () => _poll?.cancel(),
    );
    await _refreshQuietly();
    _schedule();
  }

  Future<void> stop() async {
    _running = false;
    _poll?.cancel();
    _poll = null;
    _lifecycle?.dispose();
    _lifecycle = null;
    devices.clear();
    airConditioners.clear();
    _irHubsScanned.clear();
    _irRetryAt.clear();
    _acSearchAt = null;
    irProblem = null;
    _spaceId = null;
    api.credentials = null;
    _status(HaConnectionState.disconnected);
  }

  void _schedule() {
    _poll?.cancel();
    _poll = Timer.periodic(pollEvery, (_) => _refreshQuietly());
  }

  /// Reads everything again now (the settings' refresh button).
  Future<void> refreshNow() => _refreshQuietly();

  Future<void> _refreshQuietly() async {
    try {
      await refresh();
      _status(HaConnectionState.connected);
      _ready.add(null);
    } on AppException catch (e) {
      debugPrint('TuyaHome refresh: $e');
      _status(
        e.type == AppErrorType.unauthorized
            ? HaConnectionState.authFailed
            : HaConnectionState.disconnected,
      );
    } catch (e) {
      debugPrint('TuyaHome refresh: $e');
      _status(HaConnectionState.disconnected);
    }
  }

  /// Reads every device of the linked Smart Life account, once, to check a
  /// new set of keys before they are saved.
  Future<int> verify(TuyaCredentials credentials) async {
    final previous = api.credentials;
    api.credentials = credentials;
    try {
      return (await _fetchDevices()).length;
    } finally {
      api.credentials = previous;
    }
  }

  Future<List<TuyaDevice>> _fetchDevices() async {
    final list = <TuyaDevice>[];
    String? lastRowKey;
    for (var page = 0; page < 20; page++) {
      final result = await api.get(
        '/v1.0/iot-01/associated-users/devices',
        query: {'size': '100', 'last_row_key': ?lastRowKey},
      );
      if (result is! Map) break;
      list.addAll(
        (result['devices'] as List? ?? const []).whereType<Map>().map(
          (d) => TuyaDevice.fromJson(Map<String, dynamic>.from(d)),
        ),
      );
      lastRowKey = result['last_row_key'] as String?;
      if (result['has_more'] != true || lastRowKey == null) break;
    }
    return list;
  }

  /// Everything, once: devices and their state, specifications not seen
  /// before, and the IR air conditioners.
  Future<void> refresh() async {
    final fetched = await _fetchDevices();
    devices
      ..clear()
      ..addEntries(fetched.map((d) => MapEntry(d.id, d)));
    for (final device in fetched) {
      if (!specs.containsKey(device.id) &&
          !device.category.startsWith('infrared')) {
        specs[device.id] = await _spec(device.id);
      }
    }
    await _refreshAirConditioners();
    _updates.add(null);
  }

  Future<TuyaSpec> _spec(String deviceId) async {
    final cached = await specStore.read(deviceId);
    if (cached != null) {
      try {
        return TuyaSpec.fromJson(jsonDecode(cached) as Map<String, dynamic>);
      } catch (_) {}
    }
    try {
      final result = await api.get(
        '/v1.0/iot-03/devices/$deviceId/specification',
      );
      if (result is Map) {
        final spec = TuyaSpec.fromJson(Map<String, dynamic>.from(result));
        await specStore.write(deviceId, jsonEncode(spec.toJson()));
        return spec;
      }
    } catch (e) {
      debugPrint('TuyaHome spec $deviceId: $e');
    }
    return TuyaSpec.empty;
  }

  Future<void> _refreshAirConditioners() async {
    final hubs = devices.values.where(isIrHub).toList();
    for (final hub in hubs) {
      final retryAt = _irRetryAt[hub.id];
      if (!_irHubsScanned.contains(hub.id) &&
          (retryAt == null || DateTime.now().isAfter(retryAt))) {
        try {
          final remotes = await api.get('/v2.0/infrareds/${hub.id}/remotes');
          // Only once it answered: a refusal (the IR service not yet
          // authorized) is tried again on the next refresh.
          _irHubsScanned.add(hub.id);
          debugPrint('TuyaHome IR remotes ${hub.id}: $remotes');
          for (final r in (remotes as List? ?? const []).whereType<Map>()) {
            if ((r['category_id'] as num?)?.toInt() != _acCategoryId) continue;
            final id = '${r['remote_id']}';
            airConditioners[id] = TuyaIrAc(
              remoteId: id,
              hubId: hub.id,
              name:
                  devices[id]?.name ??
                  '${r['remote_name'] ?? r['brand_name'] ?? 'AC'}',
              state: TuyaIrAc.parseState(null),
            );
          }
        } catch (e) {
          debugPrint('TuyaHome IR remotes ${hub.id}: $e');
          irProblem = '$e';
          _irRetryAt[hub.id] = DateTime.now().add(const Duration(minutes: 1));
        }
      }
    }
    // Air conditioners no hub listed: find the hub that answers for them
    // (at most once a minute while Tuya refuses).
    final searchAt = _acSearchAt;
    if (searchAt == null || DateTime.now().isAfter(searchAt)) {
      _acSearchAt = DateTime.now().add(const Duration(minutes: 1));
      for (final ac in devices.values.where(
        (d) => d.isIrAirConditioner && !airConditioners.containsKey(d.id),
      )) {
        for (final hub in hubs) {
          try {
            final status = await api.get(
              '/v2.0/infrareds/${hub.id}/remotes/${ac.id}/ac/status',
            );
            airConditioners[ac.id] = TuyaIrAc(
              remoteId: ac.id,
              hubId: hub.id,
              name: ac.name,
              state: TuyaIrAc.parseState(status),
            );
            break;
          } catch (e) {
            irProblem ??= '$e';
          }
        }
      }
    }
    if (devices.values
        .where((d) => d.isIrAirConditioner)
        .every((d) => airConditioners.containsKey(d.id))) {
      irProblem = null;
    }
    for (final ac in airConditioners.values.toList()) {
      try {
        final status = await api.get(
          '/v2.0/infrareds/${ac.hubId}/remotes/${ac.remoteId}/ac/status',
        );
        airConditioners[ac.remoteId] = ac.copyWith(TuyaIrAc.parseState(status));
      } catch (e) {
        debugPrint('TuyaHome AC status ${ac.remoteId}: $e');
      }
    }
  }

  String? _spaceId;

  /// The Smart Life home the devices are in: Tuya's scenes and automations
  /// ("linkage rules") live there.
  Future<String> spaceId() async {
    if (_spaceId case final known?) return known;
    if (devices.isEmpty) await refresh();
    final counts = <String, int>{};
    for (final d in devices.values) {
      if (d.ownerId case final owner? when owner.isNotEmpty) {
        counts[owner] = (counts[owner] ?? 0) + 1;
      }
    }
    if (counts.isNotEmpty) {
      return _spaceId =
          (counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value)))
              .first
              .key;
    }
    final uid = devices.values.map((d) => d.uid).nonNulls.firstOrNull;
    if (uid != null) {
      final homes = await api.get('/v1.0/users/$uid/homes');
      final first = (homes as List? ?? const []).whereType<Map>().firstOrNull;
      if (first?['home_id'] case final Object id) return _spaceId = '$id';
    }
    throw const AppException(
      AppErrorType.invalidResponse,
      message: 'tuya:nohome:no Smart Life home',
    );
  }

  // ── Linkage rules: tap-to-run scenes and automations, run by Tuya's cloud.

  static const _rules = '/v2.0/cloud/scene/rule';

  /// Every rule of the home, each with its conditions and actions.
  Future<List<Map<String, dynamic>>> listRules() async {
    final space = await spaceId();
    final summaries = <Map<String, dynamic>>[];
    for (final type in const ['scene', 'automation']) {
      for (var page = 1; page <= 10; page++) {
        final result = await api.get(
          _rules,
          query: {
            'space_id': space,
            'type': type,
            'page_no': '$page',
            'page_size': '100',
          },
        );
        final items = result is List
            ? result
            : (result is Map ? result['list'] ?? result['data'] : null);
        final list = (items as List? ?? const [])
            .whereType<Map>()
            .map(Map<String, dynamic>.from)
            .toList();
        summaries.addAll(list.map((r) => {'type': type, ...r}));
        if (list.length < 100) break;
      }
    }
    return [
      for (final summary in summaries)
        if (summary['actions'] != null)
          summary
        else
          await _ruleDetails(summary),
    ];
  }

  Future<Map<String, dynamic>> _ruleDetails(
    Map<String, dynamic> summary,
  ) async {
    try {
      final detail = await api.get('$_rules/${summary['id']}');
      if (detail is Map) {
        return {...summary, ...Map<String, dynamic>.from(detail)};
      }
    } catch (e) {
      debugPrint('TuyaHome rule ${summary['id']}: $e');
    }
    return summary;
  }

  /// Tuya documents the timer condition two ways (`entity_type` "timer" or
  /// 6, `time_zone_id` or `timezone_id`, `expr` or `display`): the forms
  /// are tried in turn and the first Tuya accepts is kept.
  static int _timerForm = 0;

  static Map<String, Object?> _withTimerForm(
    Map<String, Object?> rule,
    int form,
  ) {
    final conditions = rule['conditions'];
    if (conditions is! List) return rule;
    return {
      ...rule,
      'conditions': [
        for (final c in conditions)
          if (c is Map && c['entity_id'] == 'timer' && c['expr'] is Map)
            _timerConditionForm(Map<String, Object?>.from(c), form)
          else
            c,
      ],
    };
  }

  /// Form 0: as built; 1: `timezone_id`; 2: `entity_type` 6; 3: both;
  /// 4: both, the time under `display`.
  static Map<String, Object?> _timerConditionForm(
    Map<String, Object?> c,
    int form,
  ) {
    final expr = Map<String, Object?>.from(c['expr']! as Map);
    final zone = expr.remove('time_zone_id') ?? expr.remove('timezone_id');
    expr[form == 0 || form == 2 ? 'time_zone_id' : 'timezone_id'] = zone;
    final out = {...c, 'entity_type': form >= 2 ? 6 : 'timer'}..remove('expr');
    out[form == 4 ? 'display' : 'expr'] = expr;
    return out;
  }

  static bool _hasTimer(Map<String, Object?> rule) =>
      (rule['conditions'] as List? ?? const []).any(
        (c) => c is Map && c['entity_id'] == 'timer',
      );

  /// Sends [rule] in the timer form Tuya last accepted, then the others.
  Future<Object?> _sendRule(
    Map<String, Object?> rule,
    Future<Object?> Function(Map<String, Object?> body) send,
  ) async {
    if (!_hasTimer(rule)) return send(rule);
    Object? firstError;
    for (var i = 0; i < 5; i++) {
      final form = (_timerForm + i) % 5;
      final body = _withTimerForm(rule, form);
      try {
        final result = await send(body);
        _timerForm = form;
        return result;
      } catch (e) {
        debugPrint(
          'TuyaHome rule refused (form $form): ${jsonEncode(body)} → $e',
        );
        firstError ??= e;
        if (!'$e'.contains('tuya:501') && !'$e'.contains('tuya:1109')) break;
      }
    }
    throw firstError!;
  }

  /// Creates a rule; returns its id.
  Future<String> createRule(Map<String, Object?> rule) async {
    final space = await spaceId();
    final result = await _sendRule(
      {'space_id': space, ...rule},
      (body) => api.post(_rules, body),
    );
    final id = result is Map ? result['id'] : result;
    if (id == null) {
      throw const AppException(
        AppErrorType.invalidResponse,
        message: 'tuya:rule:no id',
      );
    }
    return '$id';
  }

  Future<void> updateRule(String id, Map<String, Object?> rule) async {
    final space = await spaceId();
    await _sendRule(
      {'space_id': space, ...rule},
      (body) => api.put('$_rules/$id', body),
    );
  }

  Future<void> deleteRules(List<String> ids) async {
    if (ids.isEmpty) return;
    await api.delete(
      _rules,
      query: {'ids': ids.join(','), 'space_id': await spaceId()},
    );
  }

  Future<void> setRulesEnabled(List<String> ids, bool enabled) async {
    if (ids.isEmpty) return;
    await api.putQuery(
      '$_rules/state',
      query: {'space_id': await spaceId()},
      body: {
        'ids': ids.join(','),
        'is_enable': enabled,
      },
    );
  }

  Future<void> triggerRule(String id) async =>
      api.post('$_rules/$id/actions/trigger', const {});

  Future<void> refreshDevice(String deviceId) async {
    final device = devices[deviceId];
    if (device == null) return;
    final result = await api.get('/v1.0/iot-03/devices/$deviceId/status');
    devices[deviceId] = device.copyWith(
      status: {...device.status, ...TuyaDevice.statusMap(result)},
      readAt: DateTime.now(),
    );
    _updates.add(null);
  }

  /// Sends standard-instruction commands; the new values show at once, and
  /// the device's real state is read back shortly after.
  Future<void> send(String deviceId, Map<String, Object?> commands) async {
    if (commands.isEmpty) return;
    await api.post('/v1.0/iot-03/devices/$deviceId/commands', {
      'commands': [
        for (final e in commands.entries) {'code': e.key, 'value': e.value},
      ],
    });
    final device = devices[deviceId];
    if (device != null) {
      devices[deviceId] = device.copyWith(
        status: {...device.status, ...commands},
        readAt: DateTime.now(),
      );
      _updates.add(null);
    }
    Timer(const Duration(milliseconds: 1500), () {
      if (_running) {
        unawaited(
          refreshDevice(deviceId).catchError((Object e) => debugPrint('$e')),
        );
      }
    });
  }

  /// Sends an IR air conditioner its whole state at once.
  Future<void> sendAirConditioner(
    String remoteId,
    Map<String, int> state,
  ) async {
    final ac = airConditioners[remoteId];
    if (ac == null) {
      throw const AppException(
        AppErrorType.invalidResponse,
        message: 'unknown AC',
      );
    }
    await api.post(
      '/v2.0/infrareds/${ac.hubId}/air-conditioners/${ac.remoteId}/scenes/command',
      {
        'power': state['power'],
        'mode': state['mode'],
        'temp': state['temp'],
        'wind': state['wind'],
      },
    );
    airConditioners[remoteId] = ac.copyWith(state);
    _updates.add(null);
  }
}
