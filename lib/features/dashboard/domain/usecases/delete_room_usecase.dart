import '../repositories/dashboard_repository.dart';

class DeleteRoomUseCase {
  final DashboardRepository repository;
  DeleteRoomUseCase(this.repository);

  Future<void> call(String id) => repository.deleteRoom(id);
}
