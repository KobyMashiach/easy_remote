import '../../domain/entities/energy_period.dart';
import '../../domain/entities/usage.dart';

/// Where a metered device's consumption history comes from.
abstract class EnergyRemoteDataSource {
  Future<DeviceUsage> usage(EnergyMeter meter, EnergyPeriod period);
}
