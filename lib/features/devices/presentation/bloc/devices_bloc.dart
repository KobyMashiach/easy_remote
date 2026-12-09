import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/device_settings_model.dart';
import '../../domain/entities/device_kind.dart';
import '../../domain/entities/ha_entity.dart';
import '../../domain/repositories/devices_repository.dart';
import '../../domain/usecases/call_service_usecase.dart';
import '../../domain/usecases/get_device_settings_usecase.dart';
import '../../domain/usecases/get_states_usecase.dart';
import '../../domain/usecases/save_device_settings_usecase.dart';

part 'devices_bloc.freezed.dart';

@freezed
sealed class DevicesEvent with _$DevicesEvent {
  const factory DevicesEvent.init() = _Init;
  const factory DevicesEvent.refresh() = _Refresh;
  const factory DevicesEvent.entityChanged(HaEntity entity) = _EntityChanged;
  const factory DevicesEvent.toggle(String entityId) = _Toggle;
  const factory DevicesEvent.callService({
    required String domain,
    required String service,
    required String entityId,
    Map<String, dynamic>? data,
  }) = _CallService;
  const factory DevicesEvent.saveSettings(DeviceSettingsModel settings) =
      _SaveSettings;
}

@freezed
sealed class DevicesState with _$DevicesState {
  const factory DevicesState.initial(
    Map<String, HaEntity> entities,
    Map<String, DeviceSettingsModel> settings,
  ) = Initial;
  const factory DevicesState.loading(
    Map<String, HaEntity> entities,
    Map<String, DeviceSettingsModel> settings,
  ) = Loading;
  const factory DevicesState.loaded(
    Map<String, HaEntity> entities,
    Map<String, DeviceSettingsModel> settings,
  ) = Loaded;
  const factory DevicesState.errorMessage(
    Map<String, HaEntity> entities,
    Map<String, DeviceSettingsModel> settings,
    String error,
  ) = ErrorMessage;
}

extension DevicesStateX on DevicesState {
  HaEntity? entity(String entityId) => entities[entityId];

  DeviceKind kindOf(String entityId) => deviceKindOf(
    entityId,
    deviceClass: entities[entityId]?.attributes['device_class'] as String?,
    override: settings[entityId]?.kind,
  );

  /// Controllable devices, sorted by name — what pickers list.
  List<HaEntity> get devices {
    final list =
        entities.values
            .where((e) => e.isToggleable || e.domain == 'remote')
            .toList()
          ..sort((a, b) => a.friendlyName.compareTo(b.friendlyName));
    return list;
  }

  List<HaEntity> sensorsWithUnit(Set<String> units) =>
      entities.values
          .where(
            (e) =>
                e.domain == 'sensor' &&
                units.contains(e.attributes['unit_of_measurement']),
          )
          .toList()
        ..sort((a, b) => a.friendlyName.compareTo(b.friendlyName));
}

class DevicesBloc extends Bloc<DevicesEvent, DevicesState> {
  Map<String, HaEntity> entities = {};
  Map<String, DeviceSettingsModel> settings = {};

  final DevicesRepository repository;
  final GetStatesUseCase getStatesUseCase;
  final CallServiceUseCase callServiceUseCase;
  final GetDeviceSettingsUseCase getDeviceSettingsUseCase;
  final SaveDeviceSettingsUseCase saveDeviceSettingsUseCase;

  StreamSubscription<HaEntity>? _changes;
  StreamSubscription<void>? _ready;

  DevicesBloc({
    required this.repository,
    required this.getStatesUseCase,
    required this.callServiceUseCase,
    required this.getDeviceSettingsUseCase,
    required this.saveDeviceSettingsUseCase,
  }) : super(const DevicesState.initial({}, {})) {
    on<_Init>(_init);
    on<_Refresh>(_refresh);
    on<_EntityChanged>(_entityChanged);
    on<_Toggle>(_toggle);
    on<_CallService>(_callService);
    on<_SaveSettings>(_saveSettings);
  }

  factory DevicesBloc.fromContext(BuildContext context) {
    final repository = context.read<DevicesRepository>();
    return DevicesBloc(
      repository: repository,
      getStatesUseCase: GetStatesUseCase(repository),
      callServiceUseCase: CallServiceUseCase(repository),
      getDeviceSettingsUseCase: GetDeviceSettingsUseCase(repository),
      saveDeviceSettingsUseCase: SaveDeviceSettingsUseCase(repository),
    );
  }

  FutureOr<void> _init(_Init event, Emitter<DevicesState> emit) async {
    settings = await getDeviceSettingsUseCase();
    emit(.loading(entities, settings));
    _changes ??= repository.changes.listen((e) => add(.entityChanged(e)));
    _ready ??= repository.onReady.listen((_) => add(const .refresh()));
    await _refresh(const _Refresh(), emit);
  }

  FutureOr<void> _refresh(_Refresh event, Emitter<DevicesState> emit) async {
    try {
      final states = await getStatesUseCase();
      entities = {for (final e in states) e.entityId: e};
      emit(.loaded(Map.unmodifiable(entities), settings));
    } catch (e) {
      debugPrint('DevicesBloc refresh: $e');
      emit(.errorMessage(Map.unmodifiable(entities), settings, '$e'));
    }
  }

  void _entityChanged(_EntityChanged event, Emitter<DevicesState> emit) {
    entities = {...entities, event.entity.entityId: event.entity};
    emit(.loaded(Map.unmodifiable(entities), settings));
  }

  FutureOr<void> _toggle(_Toggle event, Emitter<DevicesState> emit) async {
    final entity = entities[event.entityId];
    if (entity == null) return;
    final previous = entity;
    final turningOn = !entity.isActive;
    // Show the new state at once; the server's state_changed confirms it.
    entities = {
      ...entities,
      entity.entityId: entity.copyWith(
        state: switch (entity.domain) {
          'cover' => turningOn ? 'open' : 'closed',
          'climate' =>
            turningOn
                ? entity
                      .listAttribute('hvac_modes')
                      .firstWhere((m) => m != 'off', orElse: () => 'on')
                : 'off',
          _ => turningOn ? 'on' : 'off',
        },
      ),
    };
    emit(.loaded(Map.unmodifiable(entities), settings));
    try {
      await callServiceUseCase(
        'homeassistant',
        turningOn ? 'turn_on' : 'turn_off',
        entityId: entity.entityId,
      );
    } catch (e) {
      debugPrint('DevicesBloc toggle: $e');
      entities = {...entities, entity.entityId: previous};
      emit(.errorMessage(Map.unmodifiable(entities), settings, '$e'));
    }
  }

  FutureOr<void> _callService(
    _CallService event,
    Emitter<DevicesState> emit,
  ) async {
    try {
      await callServiceUseCase(
        event.domain,
        event.service,
        entityId: event.entityId,
        data: event.data,
      );
    } catch (e) {
      debugPrint('DevicesBloc callService: $e');
      emit(.errorMessage(Map.unmodifiable(entities), settings, '$e'));
    }
  }

  FutureOr<void> _saveSettings(
    _SaveSettings event,
    Emitter<DevicesState> emit,
  ) async {
    await saveDeviceSettingsUseCase(event.settings);
    settings = {...settings, event.settings.entityId: event.settings};
    emit(.loaded(Map.unmodifiable(entities), settings));
  }

  @override
  Future<void> close() async {
    await _changes?.cancel();
    await _ready?.cancel();
    return super.close();
  }
}
