import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'room_model.freezed.dart';
part 'room_model.g.dart';

@freezed
@HiveType(typeId: 2)
sealed class RoomModel with _$RoomModel {
  static const hiveKey = 'roomsBox';

  /// The built-in first tab; it cannot be renamed or deleted.
  static const favoritesId = 'favorites';

  const factory RoomModel({
    @HiveField(0) @JsonKey(name: 'id') required String id,
    @HiveField(1) @JsonKey(name: 'name') required String name,
    @HiveField(2) @JsonKey(name: 'order') required int order,
  }) = _RoomModel;

  factory RoomModel.fromJson(Map<String, dynamic> json) =>
      _$RoomModelFromJson(json);
}
