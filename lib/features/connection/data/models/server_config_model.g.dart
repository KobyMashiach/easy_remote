// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_config_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ServerConfigModelAdapter extends TypeAdapter<ServerConfigModel> {
  @override
  final typeId = 1;

  @override
  ServerConfigModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ServerConfigModel(
      localUrl: fields[0] as String,
      remoteUrl: fields[1] as String?,
      token: fields[2] as String,
      tuyaAccessId: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, ServerConfigModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.localUrl)
      ..writeByte(1)
      ..write(obj.remoteUrl)
      ..writeByte(2)
      ..write(obj.token)
      ..writeByte(3)
      ..write(obj.tuyaAccessId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ServerConfigModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServerConfigModel _$ServerConfigModelFromJson(Map<String, dynamic> json) =>
    _ServerConfigModel(
      localUrl: json['local_url'] as String,
      remoteUrl: json['remote_url'] as String?,
      token: json['token'] as String,
      tuyaAccessId: json['tuya_access_id'] as String?,
    );

Map<String, dynamic> _$ServerConfigModelToJson(_ServerConfigModel instance) =>
    <String, dynamic>{
      'local_url': instance.localUrl,
      'remote_url': instance.remoteUrl,
      'token': instance.token,
      'tuya_access_id': instance.tuyaAccessId,
    };
