import '../repositories/dashboard_repository.dart';

class DeleteCardUseCase {
  final DashboardRepository repository;
  DeleteCardUseCase(this.repository);

  Future<void> call(String id) => repository.deleteCard(id);
}
