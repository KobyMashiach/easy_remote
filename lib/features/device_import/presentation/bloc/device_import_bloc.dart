import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../devices/domain/entities/ha_entity.dart';
import '../../../devices/domain/repositories/devices_repository.dart';
import '../../domain/entities/config_flow_step.dart';
import '../../domain/entities/import_source.dart';
import '../../domain/repositories/device_import_repository.dart';
import '../../domain/usecases/abort_import_flow_usecase.dart';
import '../../domain/usecases/detect_new_devices_usecase.dart';
import '../../domain/usecases/share_matter_device_usecase.dart';
import '../../domain/usecases/start_import_flow_usecase.dart';
import '../../domain/usecases/submit_import_step_usecase.dart';

part 'device_import_bloc.freezed.dart';

@freezed
sealed class DeviceImportEvent with _$DeviceImportEvent {
  const factory DeviceImportEvent.init() = _Init;
  const factory DeviceImportEvent.submit(Map<String, dynamic> data) = _Submit;
  const factory DeviceImportEvent.shareMatterCode(String code) =
      _ShareMatterCode;
  const factory DeviceImportEvent.cancel() = _Cancel;
}

@freezed
sealed class DeviceImportState with _$DeviceImportState {
  const factory DeviceImportState.initial(ConfigFlowStep? step) = Initial;
  const factory DeviceImportState.loading(ConfigFlowStep? step) = Loading;
  const factory DeviceImportState.step(ConfigFlowStep? step) = StepShown;

  /// Setup finished on the server; waiting for its entities to appear.
  const factory DeviceImportState.detecting(ConfigFlowStep? step) = Detecting;
  const factory DeviceImportState.done(
    ConfigFlowStep? step,
    List<HaEntity> newDevices,
  ) = Done;
  const factory DeviceImportState.aborted(ConfigFlowStep? step, String reason) =
      Aborted;
  const factory DeviceImportState.errorMessage(
    ConfigFlowStep? step,
    String error,
  ) = ErrorMessage;
}

/// Runs one import: a Home Assistant integration's config flow (Tuya,
/// HomeKit) step by step, or a Matter share code; then finds the devices
/// it brought in.
class DeviceImportBloc extends Bloc<DeviceImportEvent, DeviceImportState> {
  final ImportSource source;
  ConfigFlowStep? step;
  Set<String> _before = {};

  final StartImportFlowUseCase startImportFlowUseCase;
  final SubmitImportStepUseCase submitImportStepUseCase;
  final AbortImportFlowUseCase abortImportFlowUseCase;
  final ShareMatterDeviceUseCase shareMatterDeviceUseCase;
  final DetectNewDevicesUseCase detectNewDevicesUseCase;

  DeviceImportBloc({
    required this.source,
    required this.startImportFlowUseCase,
    required this.submitImportStepUseCase,
    required this.abortImportFlowUseCase,
    required this.shareMatterDeviceUseCase,
    required this.detectNewDevicesUseCase,
  }) : super(const DeviceImportState.initial(null)) {
    on<_Init>(_init);
    on<_Submit>(_submit);
    on<_ShareMatterCode>(_shareMatterCode);
    on<_Cancel>(_cancel);
  }

  factory DeviceImportBloc.fromContext(
    BuildContext context,
    ImportSource source,
  ) {
    final imports = context.read<DeviceImportRepository>();
    final devices = context.read<DevicesRepository>();
    return DeviceImportBloc(
      source: source,
      startImportFlowUseCase: StartImportFlowUseCase(imports),
      submitImportStepUseCase: SubmitImportStepUseCase(imports),
      abortImportFlowUseCase: AbortImportFlowUseCase(imports),
      shareMatterDeviceUseCase: ShareMatterDeviceUseCase(devices),
      detectNewDevicesUseCase: DetectNewDevicesUseCase(devices),
    );
  }

  FutureOr<void> _init(_Init event, Emitter<DeviceImportState> emit) async {
    emit(.loading(step));
    try {
      _before = await detectNewDevicesUseCase.snapshot();
      final handler = source.flowHandler;
      if (handler == null) {
        emit(.step(step));
        return;
      }
      step = await startImportFlowUseCase(handler);
      await _show(emit);
    } catch (e) {
      debugPrint('DeviceImportBloc init: $e');
      emit(.errorMessage(step, '$e'));
    }
  }

  FutureOr<void> _submit(_Submit event, Emitter<DeviceImportState> emit) async {
    final current = step;
    if (current == null) return;
    emit(.loading(step));
    try {
      step = await submitImportStepUseCase(current.flowId, event.data);
      await _show(emit);
    } catch (e) {
      debugPrint('DeviceImportBloc submit: $e');
      emit(.errorMessage(step, '$e'));
    }
  }

  FutureOr<void> _shareMatterCode(
    _ShareMatterCode event,
    Emitter<DeviceImportState> emit,
  ) async {
    emit(.loading(step));
    try {
      await shareMatterDeviceUseCase(event.code);
      await _detect(emit);
    } catch (e) {
      debugPrint('DeviceImportBloc matter: $e');
      emit(.errorMessage(step, '$e'));
    }
  }

  Future<void> _show(Emitter<DeviceImportState> emit) async {
    final current = step!;
    switch (current.type) {
      case FlowStepType.createEntry:
        await _detect(emit);
      case FlowStepType.abort:
        emit(.aborted(step, current.reason ?? ''));
      default:
        emit(.step(step));
    }
  }

  Future<void> _detect(Emitter<DeviceImportState> emit) async {
    emit(.detecting(step));
    final found = await detectNewDevicesUseCase(_before);
    emit(.done(step, found));
  }

  FutureOr<void> _cancel(_Cancel event, Emitter<DeviceImportState> emit) async {
    final current = step;
    if (current != null && !current.isFinished && current.flowId.isNotEmpty) {
      try {
        await abortImportFlowUseCase(current.flowId);
      } catch (e) {
        debugPrint('DeviceImportBloc cancel: $e');
      }
    }
  }
}
