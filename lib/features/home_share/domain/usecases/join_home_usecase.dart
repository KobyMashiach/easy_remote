import '../entities/home_snapshot.dart';
import '../repositories/home_share_repository.dart';

class JoinHomeUseCase {
  final HomeShareRepository repository;
  JoinHomeUseCase(this.repository);

  Future<HomeSnapshot> call(String text) => repository.join(text);
}
