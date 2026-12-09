import '../../domain/entities/config_flow_step.dart';
import '../../domain/repositories/device_import_repository.dart';
import '../datasources/config_flow_remote_data_source.dart';

class DeviceImportRepositoryImpl implements DeviceImportRepository {
  final ConfigFlowRemoteDataSource remoteDataSource;

  DeviceImportRepositoryImpl({required this.remoteDataSource});

  @override
  Future<ConfigFlowStep> startFlow(String handler) =>
      remoteDataSource.start(handler);

  @override
  Future<ConfigFlowStep> submitStep(String flowId, Map<String, dynamic> data) =>
      remoteDataSource.submit(flowId, data);

  @override
  Future<ConfigFlowStep> refreshStep(String flowId) =>
      remoteDataSource.get(flowId);

  @override
  Future<void> abortFlow(String flowId) => remoteDataSource.abort(flowId);
}
