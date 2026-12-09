import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/dashboard_card_model.dart';
import '../../data/models/room_model.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../domain/usecases/delete_card_usecase.dart';
import '../../domain/usecases/delete_room_usecase.dart';
import '../../domain/usecases/get_dashboard_usecase.dart';
import '../../domain/usecases/save_cards_usecase.dart';
import '../../domain/usecases/save_room_usecase.dart';

part 'dashboard_bloc.freezed.dart';

@freezed
sealed class DashboardEvent with _$DashboardEvent {
  const factory DashboardEvent.init() = _Init;
  const factory DashboardEvent.selectRoom(String roomId) = _SelectRoom;
  const factory DashboardEvent.setEditing(bool editing) = _SetEditing;
  const factory DashboardEvent.addRoom(String name) = _AddRoom;
  const factory DashboardEvent.renameRoom(String roomId, String name) =
      _RenameRoom;
  const factory DashboardEvent.deleteRoom(String roomId) = _DeleteRoom;
  const factory DashboardEvent.addCard({
    required String roomId,
    required String entityId,
    @Default(false) bool isHub,
  }) = _AddCard;
  const factory DashboardEvent.removeCard(String cardId) = _RemoveCard;

  /// Moves [cardId] to [toIndex] within its room's order.
  const factory DashboardEvent.moveCard(String cardId, int toIndex) = _MoveCard;
  const factory DashboardEvent.linkHubChild(String cardId, String entityId) =
      _LinkHubChild;
  const factory DashboardEvent.unlinkHubChild(String cardId, String entityId) =
      _UnlinkHubChild;
}

@freezed
sealed class DashboardState with _$DashboardState {
  const factory DashboardState.initial(
    List<RoomModel> rooms,
    List<DashboardCardModel> cards,
    String selectedRoomId,
    bool editing,
  ) = Initial;
  const factory DashboardState.loaded(
    List<RoomModel> rooms,
    List<DashboardCardModel> cards,
    String selectedRoomId,
    bool editing,
  ) = Loaded;
  const factory DashboardState.errorMessage(
    List<RoomModel> rooms,
    List<DashboardCardModel> cards,
    String selectedRoomId,
    bool editing,
    String error,
  ) = ErrorMessage;
}

extension DashboardStateX on DashboardState {
  List<DashboardCardModel> cardsIn(String roomId) =>
      cards.where((c) => c.roomId == roomId).toList()
        ..sort((a, b) => a.order.compareTo(b.order));

  DashboardCardModel? card(String id) =>
      cards.where((c) => c.id == id).firstOrNull;
}

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  List<RoomModel> rooms = [];
  List<DashboardCardModel> cards = [];
  String selectedRoomId = RoomModel.favoritesId;
  bool editing = false;

  final GetDashboardUseCase getDashboardUseCase;
  final SaveRoomUseCase saveRoomUseCase;
  final DeleteRoomUseCase deleteRoomUseCase;
  final SaveCardsUseCase saveCardsUseCase;
  final DeleteCardUseCase deleteCardUseCase;

  DashboardBloc({
    required this.getDashboardUseCase,
    required this.saveRoomUseCase,
    required this.deleteRoomUseCase,
    required this.saveCardsUseCase,
    required this.deleteCardUseCase,
  }) : super(
         const DashboardState.initial([], [], RoomModel.favoritesId, false),
       ) {
    on<_Init>(_init);
    on<_SelectRoom>(_selectRoom);
    on<_SetEditing>(_setEditing);
    on<_AddRoom>(_addRoom);
    on<_RenameRoom>(_renameRoom);
    on<_DeleteRoom>(_deleteRoom);
    on<_AddCard>(_addCard);
    on<_RemoveCard>(_removeCard);
    on<_MoveCard>(_moveCard);
    on<_LinkHubChild>(_linkHubChild);
    on<_UnlinkHubChild>(_unlinkHubChild);
  }

  factory DashboardBloc.fromContext(BuildContext context) {
    final repository = context.read<DashboardRepository>();
    return DashboardBloc(
      getDashboardUseCase: GetDashboardUseCase(repository),
      saveRoomUseCase: SaveRoomUseCase(repository),
      deleteRoomUseCase: DeleteRoomUseCase(repository),
      saveCardsUseCase: SaveCardsUseCase(repository),
      deleteCardUseCase: DeleteCardUseCase(repository),
    );
  }

  void _emitLoaded(Emitter<DashboardState> emit) =>
      emit(.loaded(rooms, cards, selectedRoomId, editing));

  Future<void> _guard(
    Emitter<DashboardState> emit,
    Future<void> Function() action,
  ) async {
    try {
      await action();
      _emitLoaded(emit);
    } catch (e) {
      debugPrint('DashboardBloc: $e');
      emit(.errorMessage(rooms, cards, selectedRoomId, editing, '$e'));
    }
  }

  String _newId() => DateTime.now().microsecondsSinceEpoch.toRadixString(36);

  FutureOr<void> _init(_Init event, Emitter<DashboardState> emit) =>
      _guard(emit, () async {
        final (loadedRooms, loadedCards) = await getDashboardUseCase();
        rooms = loadedRooms;
        cards = loadedCards;
      });

  void _selectRoom(_SelectRoom event, Emitter<DashboardState> emit) {
    selectedRoomId = event.roomId;
    _emitLoaded(emit);
  }

  void _setEditing(_SetEditing event, Emitter<DashboardState> emit) {
    editing = event.editing;
    _emitLoaded(emit);
  }

  FutureOr<void> _addRoom(_AddRoom event, Emitter<DashboardState> emit) =>
      _guard(emit, () async {
        final room = RoomModel(
          id: _newId(),
          name: event.name.trim(),
          order: rooms.length,
        );
        await saveRoomUseCase(room);
        rooms = [...rooms, room];
        selectedRoomId = room.id;
      });

  FutureOr<void> _renameRoom(_RenameRoom event, Emitter<DashboardState> emit) =>
      _guard(emit, () async {
        rooms = [
          for (final r in rooms)
            r.id == event.roomId ? r.copyWith(name: event.name.trim()) : r,
        ];
        await saveRoomUseCase(rooms.firstWhere((r) => r.id == event.roomId));
      });

  FutureOr<void> _deleteRoom(_DeleteRoom event, Emitter<DashboardState> emit) =>
      _guard(emit, () async {
        if (event.roomId == RoomModel.favoritesId) return;
        await deleteRoomUseCase(event.roomId);
        rooms = rooms.where((r) => r.id != event.roomId).toList();
        cards = cards.where((c) => c.roomId != event.roomId).toList();
        selectedRoomId = RoomModel.favoritesId;
      });

  FutureOr<void> _addCard(_AddCard event, Emitter<DashboardState> emit) =>
      _guard(emit, () async {
        final inRoom = cards.where((c) => c.roomId == event.roomId);
        final card = DashboardCardModel(
          id: _newId(),
          roomId: event.roomId,
          entityId: event.entityId,
          isHub: event.isHub,
          order: inRoom.isEmpty
              ? 0
              : inRoom.map((c) => c.order).reduce((a, b) => a > b ? a : b) + 1,
        );
        await saveCardsUseCase([card]);
        cards = [...cards, card];
      });

  FutureOr<void> _removeCard(_RemoveCard event, Emitter<DashboardState> emit) =>
      _guard(emit, () async {
        await deleteCardUseCase(event.cardId);
        cards = cards.where((c) => c.id != event.cardId).toList();
      });

  FutureOr<void> _moveCard(_MoveCard event, Emitter<DashboardState> emit) =>
      _guard(emit, () async {
        final moving = cards.firstWhere((c) => c.id == event.cardId);
        final room = state.cardsIn(moving.roomId)..remove(moving);
        room.insert(event.toIndex.clamp(0, room.length), moving);
        final renumbered = [
          for (var i = 0; i < room.length; i++) room[i].copyWith(order: i),
        ];
        final byId = {for (final c in renumbered) c.id: c};
        cards = [for (final c in cards) byId[c.id] ?? c];
        _emitLoaded(emit);
        await saveCardsUseCase(renumbered);
      });

  FutureOr<void> _linkHubChild(
    _LinkHubChild event,
    Emitter<DashboardState> emit,
  ) => _updateCard(emit, event.cardId, (c) {
    if (c.childEntityIds.contains(event.entityId)) return c;
    return c.copyWith(childEntityIds: [...c.childEntityIds, event.entityId]);
  });

  FutureOr<void> _unlinkHubChild(
    _UnlinkHubChild event,
    Emitter<DashboardState> emit,
  ) => _updateCard(
    emit,
    event.cardId,
    (c) => c.copyWith(
      childEntityIds: c.childEntityIds
          .where((e) => e != event.entityId)
          .toList(),
    ),
  );

  Future<void> _updateCard(
    Emitter<DashboardState> emit,
    String cardId,
    DashboardCardModel Function(DashboardCardModel) update,
  ) => _guard(emit, () async {
    final updated = update(cards.firstWhere((c) => c.id == cardId));
    cards = [for (final c in cards) c.id == cardId ? updated : c];
    await saveCardsUseCase([updated]);
  });
}
