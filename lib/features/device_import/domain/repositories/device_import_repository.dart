import '../entities/config_flow_step.dart';

abstract class DeviceImportRepository {
  Future<ConfigFlowStep> startFlow(String handler);
  Future<ConfigFlowStep> submitStep(String flowId, Map<String, dynamic> data);
  Future<ConfigFlowStep> refreshStep(String flowId);
  Future<void> abortFlow(String flowId);
}
