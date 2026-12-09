import '../../data/models/server_config_model.dart';
import '../repositories/connection_repository.dart';

class GetServerConfigUseCase {
  final ConnectionRepository repository;
  GetServerConfigUseCase(this.repository);

  Future<ServerConfigModel?> call() => repository.getConfig();
}
