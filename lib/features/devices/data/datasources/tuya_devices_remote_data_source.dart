import 'dart:async';
import 'dart:convert';

import 'package:hive_ce/hive.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/home_assistant/auto_off_automation.dart';
import '../../../../core/tuya/tuya_home.dart';
import '../../../../core/tuya/tuya_models.dart';
import '../../domain/entities/ha_entity.dart';
import '../../domain/entities/state_period.dart';
import '../tuya/tuya_entity_mapper.dart';
import '../tuya/tuya_rule_codec.dart';
import 'devices_remote_data_source.dart';

/// Smart Life devices, through Tuya's cloud, as the entities the app shows.
class TuyaDevicesRemoteDataSource
    implements DevicesRemoteDataSource, TuyaEntityLookup {
  final TuyaHome home;

  final TuyaCountdownStore countdownStore;

  TuyaDevicesRemoteDataSource(this.home, {TuyaCountdownStore? countdownStore})
    : countdownStore = countdownStore ?? MemoryTuyaCountdownStore() {
    _loaded = this.countdownStore.load().then((saved) {
      for (final MapEntry(:key, :value) in saved.entries) {
        final run = _Countdown.parse(value);
        if (run != null) _countdowns[key] = run;
      }
    }, onError: (_) {});
    home.updates.listen((_) async {
      await _loaded;
      _remap(emit: true);
    });
  }

  late final Future<void> _loaded;

  final _changes = StreamController<HaEntity>.broadcast();
  Map<String, TuyaMapped> _mapped = const {};
  final Map<String, String> _signatures = {};

  /// Each running countdown: the raw value last read, when it ends and how
  /// long it was set for (the device reports only what is left). Kept on
  /// the phone, because Tuya's cloud often keeps returning the value the
  /// countdown was *set* to until the device reports again: reading the
  /// same value later must not restart the countdown.
  final Map<String, _Countdown> _countdowns = {};

  void _keepCountdown(String id, _Countdown? run) {
    if (run == null) {
      if (_countdowns.remove(id) != null) countdownStore.remove(id);
    } else if (_countdowns[id]?.encode() != run.encode()) {
      _countdowns[id] = run;
      countdownStore.put(id, run.encode());
    }
  }

  @override
  Stream<HaEntity> get changes => _changes.stream;

  @override
  Stream<void> get onReady => home.onReady;

  void _remap({required bool emit}) {
    final next = <String, TuyaMapped>{};
    for (final device in home.devices.values) {
      if (home.airConditioners.containsKey(device.id)) continue;
      if (device.isIrAirConditioner) {
        // Listed, but the IR API refused it: shown, not controllable.
        final m = TuyaEntityMapper.mapAirConditioner(
          TuyaIrAc(
            remoteId: device.id,
            hubId: '',
            name: device.name,
            state: TuyaIrAc.parseState(null),
          ),
          online: false,
        );
        next[m.entity.entityId] = m;
        continue;
      }
      if (device.category.startsWith('infrared')) continue;
      if (TuyaHome.isIrHub(device)) {
        final hub = TuyaEntityMapper.mapIrHub(device);
        next[hub.entity.entityId] = hub;
      }
      for (final m in TuyaEntityMapper.mapDevice(
        device,
        home.specs[device.id] ?? const TuyaSpec(),
      )) {
        next[m.entity.entityId] = _withCountdown(m, device);
      }
    }
    for (final ac in home.airConditioners.values) {
      final hub = home.devices[ac.hubId];
      final m = TuyaEntityMapper.mapAirConditioner(
        ac,
        online: hub?.online ?? true,
      );
      next[m.entity.entityId] = m;
    }
    _mapped = next;
    for (final m in next.values) {
      final signature = '${m.entity.state}|${jsonEncode(m.entity.attributes)}';
      if (_signatures[m.entity.entityId] != signature) {
        _signatures[m.entity.entityId] = signature;
        if (emit) _changes.add(m.entity);
      }
    }
  }

  /// The current entities, read from the home if not mapped yet.
  Future<void> ensureMapped() async {
    await _loaded;
    if (home.devices.isEmpty) await home.refresh();
    if (_mapped.isEmpty) _remap(emit: false);
  }

  @override
  TuyaMapped? byEntity(String entityId) => _mapped[entityId];

  @override
  TuyaMapped? byDeviceCode(String deviceId, String code) {
    for (final m in _mapped.values) {
      final b = m.binding;
      if (b.deviceId != deviceId) continue;
      if (b.kind == TuyaKind.irAc) return code == 'keyId' ? m : null;
      if ([
        b.power,
        b.countdown,
        b.brightness,
        b.colorTemp,
        b.workMode,
        b.control,
        b.position,
        b.targetTemp,
        b.mode,
        b.fanSpeed,
      ].contains(code)) {
        return m;
      }
    }
    return null;
  }

  @override
  TuyaSpec specOf(String deviceId) => home.specs[deviceId] ?? TuyaSpec.empty;

  /// Publishes a running device countdown as an end time on the entity, so
  /// a timer started in the Smart Life app shows here too.
  TuyaMapped _withCountdown(TuyaMapped m, TuyaDevice device) {
    final code = m.binding.countdown;
    final left = code == null ? 0 : (device.status[code] as num?)?.toInt() ?? 0;
    final on =
        m.binding.power != null && device.status[m.binding.power] == true;
    final id = m.entity.entityId;
    if (left <= 0 || !on) {
      _keepCountdown(id, null);
      return m;
    }
    final now = DateTime.now().millisecondsSinceEpoch;
    final previous = _countdowns[id];
    final int endsAt;
    final Duration length;
    if (previous != null && previous.raw == left && previous.endsAtMs > now) {
      // The same reading again: the countdown has not restarted.
      endsAt = previous.endsAtMs;
      length = previous.length;
    } else {
      // Rounded to 5 s so each poll doesn't count as a change.
      final readAt = device.readAt?.millisecondsSinceEpoch ?? now;
      endsAt = (readAt + left * 1000) ~/ 5000 * 5000;
      // The full length: known when set here; otherwise the remaining time
      // when first seen, rounded up to whole minutes.
      final known = previous?.length;
      length = known != null && known.inSeconds >= left
          ? known
          : Duration(minutes: (left / 60).ceil());
    }
    _keepCountdown(id, _Countdown(raw: left, endsAtMs: endsAt, length: length));
    return (
      entity: m.entity.copyWith(
        attributes: {
          ...m.entity.attributes,
          'auto_off_ends_at_ms': endsAt,
          'auto_off_duration_ms': length.inMilliseconds,
        },
      ),
      binding: m.binding,
    );
  }

  @override
  Future<List<HaEntity>> getStates() async {
    await _loaded;
    if (home.devices.isEmpty && home.isRunning) await home.refresh();
    _remap(emit: false);
    return [for (final m in _mapped.values) m.entity];
  }

  TuyaMapped _find(String? entityId) {
    final m = entityId == null ? null : _mapped[entityId];
    if (m == null) {
      throw AppException(AppErrorType.notSupported, message: '$entityId');
    }
    return m;
  }

  @override
  Future<void> callService(
    String domain,
    String service, {
    required String? entityId,
    Map<String, dynamic>? data,
  }) async {
    final m = _find(entityId);
    final b = m.binding;
    if (b.kind == TuyaKind.irAc) {
      final ac = home.airConditioners[b.deviceId];
      if (ac == null) {
        throw const AppException(AppErrorType.notSupported, message: 'ir');
      }
      await home.sendAirConditioner(
        b.deviceId,
        TuyaEntityMapper.airConditionerState(
          ac.state,
          domain,
          service,
          data ?? const {},
        ),
      );
      return;
    }
    await home.send(
      b.deviceId,
      TuyaEntityMapper.commands(
        b,
        home.specs[b.deviceId] ?? const TuyaSpec(),
        m.entity,
        service,
        data ?? const {},
      ),
    );
  }

  @override
  Future<List<StatePeriod>> getHistory(String entityId, DateTime since) async =>
      const [];

  @override
  Future<dynamic> sendCommand(Map<String, dynamic> command) async =>
      throw const AppException(AppErrorType.notSupported);

  @override
  Future<AutoOffState?> getAutoOff(String entityId) async {
    final b = _find(entityId).binding;
    if (b.countdown == null) return null;
    try {
      await home.refreshDevice(b.deviceId);
    } catch (_) {}
    _remap(emit: true);
    final state = AutoOffState.fromAttributes(
      _mapped[entityId]?.entity.attributes ?? const {},
    );
    return state != null && state.endsAt.isAfter(DateTime.now()) ? state : null;
  }

  @override
  Future<AutoOffState> startAutoOff(String entityId, Duration duration) async {
    final b = _find(entityId).binding;
    final countdown = b.countdown;
    if (countdown == null || b.power == null) {
      throw const AppException(AppErrorType.notSupported, message: 'countdown');
    }
    // A fresh run: forget the last reading, keep the length for the ring.
    _keepCountdown(
      entityId,
      _Countdown(raw: -1, endsAtMs: 0, length: duration),
    );
    await home.send(b.deviceId, {
      b.power!: true,
      countdown: duration.inSeconds,
    });
    return AutoOffState(
      endsAt: DateTime.now().add(duration),
      duration: duration,
    );
  }

  @override
  Future<void> cancelAutoOff(String entityId, {required bool turnOff}) async {
    final b = _find(entityId).binding;
    _keepCountdown(entityId, null);
    await home.send(b.deviceId, {
      if (b.countdown != null) b.countdown!: 0,
      if (turnOff && b.power != null) b.power!: false,
    });
  }
}

class _Countdown {
  final int raw;
  final int endsAtMs;
  final Duration length;

  const _Countdown({
    required this.raw,
    required this.endsAtMs,
    required this.length,
  });

  String encode() => '$raw|$endsAtMs|${length.inSeconds}';

  static _Countdown? parse(String text) {
    final parts = text.split('|').map(int.tryParse).toList();
    if (parts.length != 3 || parts.contains(null)) return null;
    return _Countdown(
      raw: parts[0]!,
      endsAtMs: parts[1]!,
      length: Duration(seconds: parts[2]!),
    );
  }
}

/// Where running countdowns are kept between launches.
abstract interface class TuyaCountdownStore {
  Future<Map<String, String>> load();
  Future<void> put(String id, String value);
  Future<void> remove(String id);
}

class HiveTuyaCountdownStore implements TuyaCountdownStore {
  static const boxName = 'tuyaCountdownBox';

  Future<Box<String>> _box() async => Hive.isBoxOpen(boxName)
      ? Hive.box<String>(boxName)
      : Hive.openBox<String>(boxName);

  @override
  Future<Map<String, String>> load() async =>
      Map.of((await _box()).toMap().cast<String, String>());

  @override
  Future<void> put(String id, String value) async =>
      (await _box()).put(id, value);

  @override
  Future<void> remove(String id) async => (await _box()).delete(id);
}

class MemoryTuyaCountdownStore implements TuyaCountdownStore {
  final map = <String, String>{};

  @override
  Future<Map<String, String>> load() async => Map.of(map);

  @override
  Future<void> put(String id, String value) async => map[id] = value;

  @override
  Future<void> remove(String id) async => map.remove(id);
}
