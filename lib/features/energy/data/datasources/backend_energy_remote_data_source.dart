import '../../../../core/backend/active_backend.dart';
import '../../domain/entities/energy_period.dart';
import '../../domain/entities/usage.dart';
import 'energy_remote_data_source.dart';

/// Asks whichever backend the app is connected to.
class BackendEnergyRemoteDataSource implements EnergyRemoteDataSource {
  final EnergyRemoteDataSource tuya;
  final EnergyRemoteDataSource? homeAssistant;

  BackendEnergyRemoteDataSource({required this.tuya, this.homeAssistant});

  @override
  Future<DeviceUsage> usage(EnergyMeter meter, EnergyPeriod period) {
    final ha = homeAssistant;
    if (ActiveBackend.isTuya || meter.tuyaDeviceId != null || ha == null) {
      return tuya.usage(meter, period);
    }
    return ha.usage(meter, period);
  }
}
