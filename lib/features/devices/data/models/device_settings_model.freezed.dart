// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceSettingsModel {

@HiveField(0)@JsonKey(name: 'entity_id') String get entityId;@HiveField(1)@JsonKey(name: 'kind') String? get kind;@HiveField(2)@JsonKey(name: 'current_sensor_id') String? get currentSensorId;@HiveField(3)@JsonKey(name: 'power_sensor_id') String? get powerSensorId;@HiveField(4)@JsonKey(name: 'energy_sensor_id') String? get energySensorId;
/// Create a copy of DeviceSettingsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceSettingsModelCopyWith<DeviceSettingsModel> get copyWith => _$DeviceSettingsModelCopyWithImpl<DeviceSettingsModel>(this as DeviceSettingsModel, _$identity);

  /// Serializes this DeviceSettingsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceSettingsModel&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.currentSensorId, currentSensorId) || other.currentSensorId == currentSensorId)&&(identical(other.powerSensorId, powerSensorId) || other.powerSensorId == powerSensorId)&&(identical(other.energySensorId, energySensorId) || other.energySensorId == energySensorId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityId,kind,currentSensorId,powerSensorId,energySensorId);

@override
String toString() {
  return 'DeviceSettingsModel(entityId: $entityId, kind: $kind, currentSensorId: $currentSensorId, powerSensorId: $powerSensorId, energySensorId: $energySensorId)';
}


}

/// @nodoc
abstract mixin class $DeviceSettingsModelCopyWith<$Res>  {
  factory $DeviceSettingsModelCopyWith(DeviceSettingsModel value, $Res Function(DeviceSettingsModel) _then) = _$DeviceSettingsModelCopyWithImpl;
@useResult
$Res call({
@HiveField(0)@JsonKey(name: 'entity_id') String entityId,@HiveField(1)@JsonKey(name: 'kind') String? kind,@HiveField(2)@JsonKey(name: 'current_sensor_id') String? currentSensorId,@HiveField(3)@JsonKey(name: 'power_sensor_id') String? powerSensorId,@HiveField(4)@JsonKey(name: 'energy_sensor_id') String? energySensorId
});




}
/// @nodoc
class _$DeviceSettingsModelCopyWithImpl<$Res>
    implements $DeviceSettingsModelCopyWith<$Res> {
  _$DeviceSettingsModelCopyWithImpl(this._self, this._then);

  final DeviceSettingsModel _self;
  final $Res Function(DeviceSettingsModel) _then;

/// Create a copy of DeviceSettingsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entityId = null,Object? kind = freezed,Object? currentSensorId = freezed,Object? powerSensorId = freezed,Object? energySensorId = freezed,}) {
  return _then(_self.copyWith(
entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,currentSensorId: freezed == currentSensorId ? _self.currentSensorId : currentSensorId // ignore: cast_nullable_to_non_nullable
as String?,powerSensorId: freezed == powerSensorId ? _self.powerSensorId : powerSensorId // ignore: cast_nullable_to_non_nullable
as String?,energySensorId: freezed == energySensorId ? _self.energySensorId : energySensorId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceSettingsModel].
extension DeviceSettingsModelPatterns on DeviceSettingsModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceSettingsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceSettingsModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceSettingsModel value)  $default,){
final _that = this;
switch (_that) {
case _DeviceSettingsModel():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceSettingsModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceSettingsModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'entity_id')  String entityId, @HiveField(1)@JsonKey(name: 'kind')  String? kind, @HiveField(2)@JsonKey(name: 'current_sensor_id')  String? currentSensorId, @HiveField(3)@JsonKey(name: 'power_sensor_id')  String? powerSensorId, @HiveField(4)@JsonKey(name: 'energy_sensor_id')  String? energySensorId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceSettingsModel() when $default != null:
return $default(_that.entityId,_that.kind,_that.currentSensorId,_that.powerSensorId,_that.energySensorId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'entity_id')  String entityId, @HiveField(1)@JsonKey(name: 'kind')  String? kind, @HiveField(2)@JsonKey(name: 'current_sensor_id')  String? currentSensorId, @HiveField(3)@JsonKey(name: 'power_sensor_id')  String? powerSensorId, @HiveField(4)@JsonKey(name: 'energy_sensor_id')  String? energySensorId)  $default,) {final _that = this;
switch (_that) {
case _DeviceSettingsModel():
return $default(_that.entityId,_that.kind,_that.currentSensorId,_that.powerSensorId,_that.energySensorId);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@HiveField(0)@JsonKey(name: 'entity_id')  String entityId, @HiveField(1)@JsonKey(name: 'kind')  String? kind, @HiveField(2)@JsonKey(name: 'current_sensor_id')  String? currentSensorId, @HiveField(3)@JsonKey(name: 'power_sensor_id')  String? powerSensorId, @HiveField(4)@JsonKey(name: 'energy_sensor_id')  String? energySensorId)?  $default,) {final _that = this;
switch (_that) {
case _DeviceSettingsModel() when $default != null:
return $default(_that.entityId,_that.kind,_that.currentSensorId,_that.powerSensorId,_that.energySensorId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceSettingsModel implements DeviceSettingsModel {
  const _DeviceSettingsModel({@HiveField(0)@JsonKey(name: 'entity_id') required this.entityId, @HiveField(1)@JsonKey(name: 'kind') this.kind, @HiveField(2)@JsonKey(name: 'current_sensor_id') this.currentSensorId, @HiveField(3)@JsonKey(name: 'power_sensor_id') this.powerSensorId, @HiveField(4)@JsonKey(name: 'energy_sensor_id') this.energySensorId});
  factory _DeviceSettingsModel.fromJson(Map<String, dynamic> json) => _$DeviceSettingsModelFromJson(json);

@override@HiveField(0)@JsonKey(name: 'entity_id') final  String entityId;
@override@HiveField(1)@JsonKey(name: 'kind') final  String? kind;
@override@HiveField(2)@JsonKey(name: 'current_sensor_id') final  String? currentSensorId;
@override@HiveField(3)@JsonKey(name: 'power_sensor_id') final  String? powerSensorId;
@override@HiveField(4)@JsonKey(name: 'energy_sensor_id') final  String? energySensorId;

/// Create a copy of DeviceSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceSettingsModelCopyWith<_DeviceSettingsModel> get copyWith => __$DeviceSettingsModelCopyWithImpl<_DeviceSettingsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceSettingsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceSettingsModel&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.currentSensorId, currentSensorId) || other.currentSensorId == currentSensorId)&&(identical(other.powerSensorId, powerSensorId) || other.powerSensorId == powerSensorId)&&(identical(other.energySensorId, energySensorId) || other.energySensorId == energySensorId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityId,kind,currentSensorId,powerSensorId,energySensorId);

@override
String toString() {
  return 'DeviceSettingsModel(entityId: $entityId, kind: $kind, currentSensorId: $currentSensorId, powerSensorId: $powerSensorId, energySensorId: $energySensorId)';
}


}

/// @nodoc
abstract mixin class _$DeviceSettingsModelCopyWith<$Res> implements $DeviceSettingsModelCopyWith<$Res> {
  factory _$DeviceSettingsModelCopyWith(_DeviceSettingsModel value, $Res Function(_DeviceSettingsModel) _then) = __$DeviceSettingsModelCopyWithImpl;
@override @useResult
$Res call({
@HiveField(0)@JsonKey(name: 'entity_id') String entityId,@HiveField(1)@JsonKey(name: 'kind') String? kind,@HiveField(2)@JsonKey(name: 'current_sensor_id') String? currentSensorId,@HiveField(3)@JsonKey(name: 'power_sensor_id') String? powerSensorId,@HiveField(4)@JsonKey(name: 'energy_sensor_id') String? energySensorId
});




}
/// @nodoc
class __$DeviceSettingsModelCopyWithImpl<$Res>
    implements _$DeviceSettingsModelCopyWith<$Res> {
  __$DeviceSettingsModelCopyWithImpl(this._self, this._then);

  final _DeviceSettingsModel _self;
  final $Res Function(_DeviceSettingsModel) _then;

/// Create a copy of DeviceSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entityId = null,Object? kind = freezed,Object? currentSensorId = freezed,Object? powerSensorId = freezed,Object? energySensorId = freezed,}) {
  return _then(_DeviceSettingsModel(
entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,currentSensorId: freezed == currentSensorId ? _self.currentSensorId : currentSensorId // ignore: cast_nullable_to_non_nullable
as String?,powerSensorId: freezed == powerSensorId ? _self.powerSensorId : powerSensorId // ignore: cast_nullable_to_non_nullable
as String?,energySensorId: freezed == energySensorId ? _self.energySensorId : energySensorId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
