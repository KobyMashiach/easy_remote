import '../repositories/home_share_repository.dart';

class CreateShareCodeUseCase {
  final HomeShareRepository repository;
  CreateShareCodeUseCase(this.repository);

  Future<String> call() => repository.createCode();
}
