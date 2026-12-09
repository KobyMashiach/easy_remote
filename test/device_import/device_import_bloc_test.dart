import 'package:bloc_test/bloc_test.dart';
import 'package:easy_remote/features/device_import/domain/entities/config_flow_step.dart';
import 'package:easy_remote/features/device_import/domain/entities/import_source.dart';
import 'package:easy_remote/features/device_import/domain/repositories/device_import_repository.dart';
import 'package:easy_remote/features/device_import/domain/usecases/abort_import_flow_usecase.dart';
import 'package:easy_remote/features/device_import/domain/usecases/detect_new_devices_usecase.dart';
import 'package:easy_remote/features/device_import/domain/usecases/share_matter_device_usecase.dart';
import 'package:easy_remote/features/device_import/domain/usecases/start_import_flow_usecase.dart';
import 'package:easy_remote/features/device_import/domain/usecases/submit_import_step_usecase.dart';
import 'package:easy_remote/features/device_import/presentation/bloc/device_import_bloc.dart';
import 'package:easy_remote/features/devices/domain/entities/ha_entity.dart';
import 'package:easy_remote/features/devices/domain/repositories/devices_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockImports extends Mock implements DeviceImportRepository {}

class _MockDevices extends Mock implements DevicesRepository {}

/// Detection without the real polling delays.
class _InstantDetect extends DetectNewDevicesUseCase {
  _InstantDetect(super.repository);

  @override
  Future<List<HaEntity>> call(
    Set<String> snapshot, {
    Duration timeout = Duration.zero,
    Duration interval = Duration.zero,
  }) async =>
      (await repository.getStates()).where((e) => !snapshot.contains(e.entityId)).toList();
}

void main() {
  late _MockImports imports;
  late _MockDevices devices;
  var states = <HaEntity>[];

  DeviceImportBloc build(ImportSource source) => DeviceImportBloc(
    source: source,
    startImportFlowUseCase: StartImportFlowUseCase(imports),
    submitImportStepUseCase: SubmitImportStepUseCase(imports),
    abortImportFlowUseCase: AbortImportFlowUseCase(imports),
    shareMatterDeviceUseCase: ShareMatterDeviceUseCase(devices),
    detectNewDevicesUseCase: _InstantDetect(devices),
  );

  setUp(() {
    imports = _MockImports();
    devices = _MockDevices();
    states = [const HaEntity(entityId: 'switch.old', state: 'off')];
    when(() => devices.getStates()).thenAnswer((_) async => states);
  });

  blocTest<DeviceImportBloc, DeviceImportState>(
    'Tuya: user code → QR → entry created → new devices found',
    build: () {
      when(() => imports.startFlow('tuya')).thenAnswer(
        (_) async => const ConfigFlowStep(flowId: 'f', handler: 'tuya', type: FlowStepType.form, stepId: 'user'),
      );
      when(() => imports.submitStep('f', {'user_code': 'ABC'})).thenAnswer(
        (_) async => const ConfigFlowStep(flowId: 'f', handler: 'tuya', type: FlowStepType.form, stepId: 'scan'),
      );
      when(() => imports.submitStep('f', {})).thenAnswer((_) async {
        states = [...states, const HaEntity(entityId: 'light.tuya_bulb', state: 'off')];
        return const ConfigFlowStep(flowId: 'f', handler: 'tuya', type: FlowStepType.createEntry);
      });
      return build(ImportSource.tuya);
    },
    act: (bloc) async {
      bloc.add(const DeviceImportEvent.init());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const DeviceImportEvent.submit({'user_code': 'ABC'}));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const DeviceImportEvent.submit({}));
    },
    wait: const Duration(milliseconds: 50),
    expect: () => [
      isA<Loading>(),
      isA<StepShown>().having((s) => s.step?.stepId, 'step', 'user'),
      isA<Loading>(),
      isA<StepShown>().having((s) => s.step?.stepId, 'step', 'scan'),
      isA<Loading>(),
      isA<Detecting>(),
      isA<Done>().having((s) => s.newDevices.map((e) => e.entityId), 'new', ['light.tuya_bulb']),
    ],
  );

  blocTest<DeviceImportBloc, DeviceImportState>(
    'Google Home: Matter share code is commissioned without dashes',
    build: () {
      when(() => devices.commissionMatter(any())).thenAnswer((_) async {
        states = [...states, const HaEntity(entityId: 'switch.nest_plug', state: 'on')];
      });
      return build(ImportSource.googleHome);
    },
    act: (bloc) async {
      bloc.add(const DeviceImportEvent.init());
      await Future<void>.delayed(Duration.zero);
      bloc.add(const DeviceImportEvent.shareMatterCode('3497-011-2332'));
    },
    wait: const Duration(milliseconds: 50),
    verify: (_) => verify(() => devices.commissionMatter('34970112332')).called(1),
    expect: () => [
      isA<Loading>(),
      isA<StepShown>().having((s) => s.step, 'no flow', isNull),
      isA<Loading>(),
      isA<Detecting>(),
      isA<Done>().having((s) => s.newDevices.single.entityId, 'new', 'switch.nest_plug'),
    ],
  );

  blocTest<DeviceImportBloc, DeviceImportState>(
    'already configured aborts',
    build: () {
      when(() => imports.startFlow('tuya')).thenAnswer(
        (_) async => const ConfigFlowStep(
          flowId: 'f',
          handler: 'tuya',
          type: FlowStepType.abort,
          reason: 'already_configured',
        ),
      );
      return build(ImportSource.tuya);
    },
    act: (bloc) => bloc.add(const DeviceImportEvent.init()),
    expect: () => [isA<Loading>(), isA<Aborted>().having((s) => s.reason, 'reason', 'already_configured')],
  );
}
