import '../entities/discovered_server.dart';
import '../repositories/connection_repository.dart';

class DiscoverServersUseCase {
  final ConnectionRepository repository;
  DiscoverServersUseCase(this.repository);

  Future<List<DiscoveredServer>> call() => repository.discoverServers();
}
