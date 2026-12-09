import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'dashboard_card_model.freezed.dart';
part 'dashboard_card_model.g.dart';

/// A card pinned to a room tab.
///
/// A direct card ([isHub] false) opens its device's controls on tap. A hub
/// card stands for an IR blaster (`remote.*`) and opens a screen of the
/// devices it drives ([childEntityIds]) — the SmartIR `climate` entities
/// and the like, which Home Assistant does not link to the blaster itself.
@freezed
@HiveType(typeId: 3)
sealed class DashboardCardModel with _$DashboardCardModel {
  static const hiveKey = 'dashboardCardsBox';

  const factory DashboardCardModel({
    @HiveField(0) @JsonKey(name: 'id') required String id,
    @HiveField(1) @JsonKey(name: 'room_id') required String roomId,
    @HiveField(2) @JsonKey(name: 'entity_id') required String entityId,
    @HiveField(3) @JsonKey(name: 'order') required int order,
    @HiveField(4) @JsonKey(name: 'is_hub') @Default(false) bool isHub,
    @HiveField(5) @JsonKey(name: 'title') String? title,
    @HiveField(6)
    @JsonKey(name: 'child_entity_ids')
    @Default(<String>[])
    List<String> childEntityIds,
  }) = _DashboardCardModel;

  factory DashboardCardModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardCardModelFromJson(json);
}
