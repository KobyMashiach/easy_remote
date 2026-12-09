// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'widget_config_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WidgetConfigModelAdapter extends TypeAdapter<WidgetConfigModel> {
  @override
  final typeId = 5;

  @override
  WidgetConfigModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WidgetConfigModel(
      listEntityIds: fields[0] == null
          ? []
          : (fields[0] as List).cast<String>(),
      gridEntityIds: fields[1] == null
          ? []
          : (fields[1] as List).cast<String>(),
      singleEntityId: fields[2] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, WidgetConfigModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.listEntityIds)
      ..writeByte(1)
      ..write(obj.gridEntityIds)
      ..writeByte(2)
      ..write(obj.singleEntityId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WidgetConfigModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WidgetConfigModel _$WidgetConfigModelFromJson(Map<String, dynamic> json) =>
    _WidgetConfigModel(
      listEntityIds:
          (json['list_entity_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      gridEntityIds:
          (json['grid_entity_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      singleEntityId: json['single_entity_id'] as String?,
    );

Map<String, dynamic> _$WidgetConfigModelToJson(_WidgetConfigModel instance) =>
    <String, dynamic>{
      'list_entity_ids': instance.listEntityIds,
      'grid_entity_ids': instance.gridEntityIds,
      'single_entity_id': instance.singleEntityId,
    };
