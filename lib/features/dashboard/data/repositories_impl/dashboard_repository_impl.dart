import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_local_data_source.dart';
import '../models/dashboard_card_model.dart';
import '../models/room_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardLocalDataSource localDataSource;

  DashboardRepositoryImpl({required this.localDataSource});

  @override
  Future<List<RoomModel>> getRooms() async {
    final rooms = await localDataSource.getRooms();
    if (rooms.any((r) => r.id == RoomModel.favoritesId)) return rooms;
    const favorites = RoomModel(id: RoomModel.favoritesId, name: '', order: -1);
    await localDataSource.saveRoom(favorites);
    return [favorites, ...rooms];
  }

  @override
  Future<void> saveRoom(RoomModel room) => localDataSource.saveRoom(room);

  @override
  Future<void> deleteRoom(String id) => localDataSource.deleteRoom(id);

  @override
  Future<List<DashboardCardModel>> getCards() => localDataSource.getCards();

  @override
  Future<void> saveCards(List<DashboardCardModel> cards) =>
      localDataSource.saveCards(cards);

  @override
  Future<void> deleteCard(String id) => localDataSource.deleteCard(id);
}
