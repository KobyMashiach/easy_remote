import 'package:hive_ce/hive.dart';

import '../models/dashboard_card_model.dart';
import '../models/room_model.dart';

abstract class DashboardLocalDataSource {
  Future<List<RoomModel>> getRooms();
  Future<void> saveRoom(RoomModel room);
  Future<void> deleteRoom(String id);
  Future<List<DashboardCardModel>> getCards();
  Future<void> saveCards(List<DashboardCardModel> cards);
  Future<void> deleteCard(String id);
}

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  Future<Box<RoomModel>> get _rooms =>
      Hive.openBox<RoomModel>(RoomModel.hiveKey);
  Future<Box<DashboardCardModel>> get _cards =>
      Hive.openBox<DashboardCardModel>(DashboardCardModel.hiveKey);

  @override
  Future<List<RoomModel>> getRooms() async =>
      (await _rooms).values.toList()
        ..sort((a, b) => a.order.compareTo(b.order));

  @override
  Future<void> saveRoom(RoomModel room) async =>
      (await _rooms).put(room.id, room);

  @override
  Future<void> deleteRoom(String id) async {
    await (await _rooms).delete(id);
    final cards = await _cards;
    await cards.deleteAll(
      cards.values.where((c) => c.roomId == id).map((c) => c.id).toList(),
    );
  }

  @override
  Future<List<DashboardCardModel>> getCards() async =>
      (await _cards).values.toList()
        ..sort((a, b) => a.order.compareTo(b.order));

  @override
  Future<void> saveCards(List<DashboardCardModel> cards) async =>
      (await _cards).putAll({for (final c in cards) c.id: c});

  @override
  Future<void> deleteCard(String id) async => (await _cards).delete(id);
}
