import '../../data/models/dashboard_card_model.dart';
import '../../data/models/room_model.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardUseCase {
  final DashboardRepository repository;
  GetDashboardUseCase(this.repository);

  Future<(List<RoomModel>, List<DashboardCardModel>)> call() async =>
      (await repository.getRooms(), await repository.getCards());
}
