import '../../data/models/dashboard_card_model.dart';
import '../../data/models/room_model.dart';

abstract class DashboardRepository {
  /// Rooms in order, the Favorites tab always first.
  Future<List<RoomModel>> getRooms();
  Future<void> saveRoom(RoomModel room);
  Future<void> deleteRoom(String id);
  Future<List<DashboardCardModel>> getCards();
  Future<void> saveCards(List<DashboardCardModel> cards);
  Future<void> deleteCard(String id);
}
