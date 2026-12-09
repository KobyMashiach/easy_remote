import '../repositories/connection_repository.dart';

class ConnectStoredUseCase {
  final ConnectionRepository repository;
  ConnectStoredUseCase(this.repository);

  Future<bool> call() => repository.connectStored();
}
