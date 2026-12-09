import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nested/nested.dart';

import '../../features/connection/data/datasources/connection_local_data_source.dart';
import '../../features/connection/data/datasources/ha_auth_remote_data_source.dart';
import '../../features/connection/data/datasources/server_discovery_data_source.dart';
import '../../features/connection/data/repositories_impl/connection_repository_impl.dart';
import '../../features/connection/domain/repositories/connection_repository.dart';
import '../../features/dashboard/data/datasources/dashboard_local_data_source.dart';
import '../../features/device_import/data/datasources/config_flow_remote_data_source.dart';
import '../../features/device_import/data/repositories_impl/device_import_repository_impl.dart';
import '../../features/device_import/domain/repositories/device_import_repository.dart';
import '../../features/dashboard/data/repositories_impl/dashboard_repository_impl.dart';
import '../../features/dashboard/domain/repositories/dashboard_repository.dart';
import '../../features/devices/data/datasources/device_settings_local_data_source.dart';
import '../../features/devices/data/datasources/backend_devices_remote_data_source.dart';
import '../../features/devices/data/datasources/devices_remote_data_source.dart';
import '../../features/devices/data/datasources/tuya_devices_remote_data_source.dart';
import '../../features/devices/data/repositories_impl/devices_repository_impl.dart';
import '../../features/devices/domain/repositories/devices_repository.dart';
import '../../features/energy/data/datasources/backend_energy_remote_data_source.dart';
import '../../features/energy/data/datasources/energy_prefs_local_data_source.dart';
import '../../features/energy/data/datasources/ha_energy_remote_data_source.dart';
import '../../features/energy/data/datasources/tuya_energy_remote_data_source.dart';
import '../../features/energy/data/repositories_impl/energy_repository_impl.dart';
import '../../features/energy/domain/repositories/energy_repository.dart';
import '../../features/home_share/data/datasources/home_share_local_data_source.dart';
import '../../features/home_share/data/repositories_impl/home_share_repository_impl.dart';
import '../../features/home_share/domain/repositories/home_share_repository.dart';
import '../../features/home_widgets/data/datasources/widget_config_local_data_source.dart';
import '../../features/home_widgets/data/repositories_impl/home_widgets_repository_impl.dart';
import '../../features/home_widgets/domain/repositories/home_widgets_repository.dart';
import '../../features/smart_scenes/data/datasources/backend_scenes_remote_data_source.dart';
import '../../features/smart_scenes/data/datasources/scenes_remote_data_source.dart';
import '../../features/smart_scenes/data/datasources/tuya_scenes_remote_data_source.dart';
import '../../features/smart_scenes/data/repositories_impl/scenes_repository_impl.dart';
import '../../features/smart_scenes/domain/repositories/scenes_repository.dart';
import '../../features/timers/data/datasources/backend_timers_remote_data_source.dart';
import '../../features/timers/data/datasources/timers_remote_data_source.dart';
import '../../features/timer_programs/data/datasources/timer_programs_local_data_source.dart';
import '../../features/timer_programs/data/repositories_impl/timer_programs_repository_impl.dart';
import '../../features/timer_programs/domain/repositories/timer_programs_repository.dart';
import '../../features/timers/data/datasources/ir_timer_local_store.dart';
import '../../features/timers/data/datasources/tuya_timers_remote_data_source.dart';
import '../../features/timers/data/repositories_impl/timers_repository_impl.dart';
import '../../features/timers/domain/repositories/timers_repository.dart';
import '../di/injector.dart';

List<SingleChildWidget> buildRepositoryProviders(Injector deps) {
  // One view of the Smart Life devices, shared by devices, timers and scenes.
  final tuyaDevices = TuyaDevicesRemoteDataSource(
    deps.tuya,
    countdownStore: HiveTuyaCountdownStore(),
  );
  return [
    RepositoryProvider<HomeShareRepository>(
      create: (_) => HomeShareRepositoryImpl(
        localDataSource: HomeShareLocalDataSourceImpl(),
      ),
    ),
    RepositoryProvider<ConnectionRepository>(
      create: (_) => ConnectionRepositoryImpl(
        localDataSource: ConnectionLocalDataSourceImpl(),
        resolver: deps.urlResolver,
        webSocket: deps.webSocket,
        http: deps.http,
        discovery: ServerDiscoveryDataSourceImpl(),
        auth: HaAuthRemoteDataSourceImpl(),
        tuya: deps.tuya,
      ),
    ),
    RepositoryProvider<DevicesRepository>(
      create: (_) => DevicesRepositoryImpl(
        remoteDataSource: BackendDevicesRemoteDataSource(
          homeAssistant: DevicesRemoteDataSourceImpl(
            webSocket: deps.webSocket,
            http: deps.http,
            automations: deps.automations,
          ),
          tuya: tuyaDevices,
        ),
        localDataSource: DeviceSettingsLocalDataSourceImpl(),
      ),
    ),
    RepositoryProvider<EnergyRepository>(
      create: (_) => EnergyRepositoryImpl(
        remote: BackendEnergyRemoteDataSource(
          tuya: TuyaEnergyRemoteDataSource(deps.tuya),
          homeAssistant: HaEnergyRemoteDataSource(deps.webSocket.send),
        ),
        prefs: HiveEnergyPrefsLocalDataSource(),
      ),
    ),
    RepositoryProvider<DashboardRepository>(
      create: (_) => DashboardRepositoryImpl(
        localDataSource: DashboardLocalDataSourceImpl(),
      ),
    ),
    RepositoryProvider<TimersRepository>(
      create: (_) => TimersRepositoryImpl(
        remoteDataSource: BackendTimersRemoteDataSource(
          homeAssistant: TimersRemoteDataSourceImpl(deps.automations),
          tuya: TuyaTimersRemoteDataSource(
            home: deps.tuya,
            devices: tuyaDevices,
            irStore: HiveIrTimerStore(),
          ),
        ),
      ),
    ),
    RepositoryProvider<TimerProgramsRepository>(
      create: (context) => TimerProgramsRepositoryImpl(
        local: HiveTimerProgramsLocalDataSource(),
        timers: context.read<TimersRepository>(),
      ),
    ),
    RepositoryProvider<ScenesRepository>(
      create: (_) => ScenesRepositoryImpl(
        remoteDataSource: BackendScenesRemoteDataSource(
          homeAssistant: ScenesRemoteDataSourceImpl(deps.automations),
          tuya: TuyaScenesRemoteDataSource(
            home: deps.tuya,
            devices: tuyaDevices,
          ),
        ),
      ),
    ),
    RepositoryProvider<DeviceImportRepository>(
      create: (_) => DeviceImportRepositoryImpl(
        remoteDataSource: ConfigFlowRemoteDataSourceImpl(deps.http),
      ),
    ),
    RepositoryProvider<HomeWidgetsRepository>(
      create: (context) => HomeWidgetsRepositoryImpl(
        localDataSource: WidgetConfigLocalDataSourceImpl(),
        devicesRepository: context.read<DevicesRepository>(),
      ),
    ),
  ];
}
