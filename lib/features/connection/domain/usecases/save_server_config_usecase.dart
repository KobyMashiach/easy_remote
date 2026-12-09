import '../../data/models/server_config_model.dart';
import '../repositories/connection_repository.dart';

class SaveServerConfigUseCase {
  final ConnectionRepository repository;
  SaveServerConfigUseCase(this.repository);

  Future<void> call(ServerConfigModel config) =>
      repository.saveAndConnect(config);
}
