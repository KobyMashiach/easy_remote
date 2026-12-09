import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'widget_config_model.freezed.dart';
part 'widget_config_model.g.dart';

@freezed
@HiveType(typeId: 5)
sealed class WidgetConfigModel with _$WidgetConfigModel {
  static const hiveKey = 'widgetConfigBox';
  static const singletonKey = 'widgets';
  static const listMax = 8;
  static const gridMax = 6;

  const factory WidgetConfigModel({
    @HiveField(0)
    @JsonKey(name: 'list_entity_ids')
    @Default(<String>[])
    List<String> listEntityIds,
    @HiveField(1)
    @JsonKey(name: 'grid_entity_ids')
    @Default(<String>[])
    List<String> gridEntityIds,
    @HiveField(2) @JsonKey(name: 'single_entity_id') String? singleEntityId,
  }) = _WidgetConfigModel;

  factory WidgetConfigModel.fromJson(Map<String, dynamic> json) =>
      _$WidgetConfigModelFromJson(json);
}
