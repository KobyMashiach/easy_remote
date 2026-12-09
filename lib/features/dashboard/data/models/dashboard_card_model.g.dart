// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_card_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DashboardCardModelAdapter extends TypeAdapter<DashboardCardModel> {
  @override
  final typeId = 3;

  @override
  DashboardCardModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DashboardCardModel(
      id: fields[0] as String,
      roomId: fields[1] as String,
      entityId: fields[2] as String,
      order: (fields[3] as num).toInt(),
      isHub: fields[4] == null ? false : fields[4] as bool,
      title: fields[5] as String?,
      childEntityIds: fields[6] == null
          ? []
          : (fields[6] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, DashboardCardModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.roomId)
      ..writeByte(2)
      ..write(obj.entityId)
      ..writeByte(3)
      ..write(obj.order)
      ..writeByte(4)
      ..write(obj.isHub)
      ..writeByte(5)
      ..write(obj.title)
      ..writeByte(6)
      ..write(obj.childEntityIds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DashboardCardModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardCardModel _$DashboardCardModelFromJson(Map<String, dynamic> json) =>
    _DashboardCardModel(
      id: json['id'] as String,
      roomId: json['room_id'] as String,
      entityId: json['entity_id'] as String,
      order: (json['order'] as num).toInt(),
      isHub: json['is_hub'] as bool? ?? false,
      title: json['title'] as String?,
      childEntityIds:
          (json['child_entity_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$DashboardCardModelToJson(_DashboardCardModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'room_id': instance.roomId,
      'entity_id': instance.entityId,
      'order': instance.order,
      'is_hub': instance.isHub,
      'title': instance.title,
      'child_entity_ids': instance.childEntityIds,
    };
