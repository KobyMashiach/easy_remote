import '../repositories/device_import_repository.dart';

class AbortImportFlowUseCase {
  final DeviceImportRepository repository;
  AbortImportFlowUseCase(this.repository);

  Future<void> call(String flowId) => repository.abortFlow(flowId);
}
