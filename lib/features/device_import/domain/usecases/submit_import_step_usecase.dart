import '../entities/config_flow_step.dart';
import '../repositories/device_import_repository.dart';

class SubmitImportStepUseCase {
  final DeviceImportRepository repository;
  SubmitImportStepUseCase(this.repository);

  /// Submits [data]; while the flow reports progress (a background job on
  /// the server), polls until it moves on.
  Future<ConfigFlowStep> call(String flowId, Map<String, dynamic> data) async {
    var step = await repository.submitStep(flowId, data);
    for (var i = 0; i < 30 && step.type == FlowStepType.progress; i++) {
      await Future<void>.delayed(const Duration(seconds: 2));
      step = await repository.refreshStep(flowId);
    }
    return step;
  }
}
