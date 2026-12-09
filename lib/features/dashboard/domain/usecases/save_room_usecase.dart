import '../../data/models/room_model.dart';
import '../repositories/dashboard_repository.dart';

class SaveRoomUseCase {
  final DashboardRepository repository;
  SaveRoomUseCase(this.repository);

  Future<void> call(RoomModel room) => repository.saveRoom(room);
}
