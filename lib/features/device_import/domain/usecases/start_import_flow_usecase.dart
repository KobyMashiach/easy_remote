import '../entities/config_flow_step.dart';
import '../repositories/device_import_repository.dart';

class StartImportFlowUseCase {
  final DeviceImportRepository repository;
  StartImportFlowUseCase(this.repository);

  Future<ConfigFlowStep> call(String handler) => repository.startFlow(handler);
}
