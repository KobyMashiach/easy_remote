import '../entities/energy_period.dart';
import '../entities/usage.dart';
import '../repositories/energy_repository.dart';

class GetUsageReportUseCase {
  final EnergyRepository repository;
  GetUsageReportUseCase(this.repository);

  Future<UsageReport> call(List<EnergyMeter> meters, EnergyPeriod period) =>
      repository.report(meters, period);
}
