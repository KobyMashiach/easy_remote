// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_config_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServerConfigModel {

@HiveField(0)@JsonKey(name: 'local_url') String get localUrl;@HiveField(1)@JsonKey(name: 'remote_url') String? get remoteUrl;@HiveField(2)@JsonKey(name: 'token') String get token;/// Set for Smart Life through Tuya's cloud instead of Home Assistant;
/// then [localUrl] is the Tuya data center and [token] the Access Secret.
@HiveField(3)@JsonKey(name: 'tuya_access_id') String? get tuyaAccessId;
/// Create a copy of ServerConfigModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<ServerConfigModel> get copyWith => _$ServerConfigModelCopyWithImpl<ServerConfigModel>(this as ServerConfigModel, _$identity);

  /// Serializes this ServerConfigModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerConfigModel&&(identical(other.localUrl, localUrl) || other.localUrl == localUrl)&&(identical(other.remoteUrl, remoteUrl) || other.remoteUrl == remoteUrl)&&(identical(other.token, token) || other.token == token)&&(identical(other.tuyaAccessId, tuyaAccessId) || other.tuyaAccessId == tuyaAccessId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,localUrl,remoteUrl,token,tuyaAccessId);

@override
String toString() {
  return 'ServerConfigModel(localUrl: $localUrl, remoteUrl: $remoteUrl, token: $token, tuyaAccessId: $tuyaAccessId)';
}


}

/// @nodoc
abstract mixin class $ServerConfigModelCopyWith<$Res>  {
  factory $ServerConfigModelCopyWith(ServerConfigModel value, $Res Function(ServerConfigModel) _then) = _$ServerConfigModelCopyWithImpl;
@useResult
$Res call({
@HiveField(0)@JsonKey(name: 'local_url') String localUrl,@HiveField(1)@JsonKey(name: 'remote_url') String? remoteUrl,@HiveField(2)@JsonKey(name: 'token') String token,@HiveField(3)@JsonKey(name: 'tuya_access_id') String? tuyaAccessId
});




}
/// @nodoc
class _$ServerConfigModelCopyWithImpl<$Res>
    implements $ServerConfigModelCopyWith<$Res> {
  _$ServerConfigModelCopyWithImpl(this._self, this._then);

  final ServerConfigModel _self;
  final $Res Function(ServerConfigModel) _then;

/// Create a copy of ServerConfigModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localUrl = null,Object? remoteUrl = freezed,Object? token = null,Object? tuyaAccessId = freezed,}) {
  return _then(_self.copyWith(
localUrl: null == localUrl ? _self.localUrl : localUrl // ignore: cast_nullable_to_non_nullable
as String,remoteUrl: freezed == remoteUrl ? _self.remoteUrl : remoteUrl // ignore: cast_nullable_to_non_nullable
as String?,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,tuyaAccessId: freezed == tuyaAccessId ? _self.tuyaAccessId : tuyaAccessId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerConfigModel].
extension ServerConfigModelPatterns on ServerConfigModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerConfigModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerConfigModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerConfigModel value)  $default,){
final _that = this;
switch (_that) {
case _ServerConfigModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerConfigModel value)?  $default,){
final _that = this;
switch (_that) {
case _ServerConfigModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'local_url')  String localUrl, @HiveField(1)@JsonKey(name: 'remote_url')  String? remoteUrl, @HiveField(2)@JsonKey(name: 'token')  String token, @HiveField(3)@JsonKey(name: 'tuya_access_id')  String? tuyaAccessId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerConfigModel() when $default != null:
return $default(_that.localUrl,_that.remoteUrl,_that.token,_that.tuyaAccessId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'local_url')  String localUrl, @HiveField(1)@JsonKey(name: 'remote_url')  String? remoteUrl, @HiveField(2)@JsonKey(name: 'token')  String token, @HiveField(3)@JsonKey(name: 'tuya_access_id')  String? tuyaAccessId)  $default,) {final _that = this;
switch (_that) {
case _ServerConfigModel():
return $default(_that.localUrl,_that.remoteUrl,_that.token,_that.tuyaAccessId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@HiveField(0)@JsonKey(name: 'local_url')  String localUrl, @HiveField(1)@JsonKey(name: 'remote_url')  String? remoteUrl, @HiveField(2)@JsonKey(name: 'token')  String token, @HiveField(3)@JsonKey(name: 'tuya_access_id')  String? tuyaAccessId)?  $default,) {final _that = this;
switch (_that) {
case _ServerConfigModel() when $default != null:
return $default(_that.localUrl,_that.remoteUrl,_that.token,_that.tuyaAccessId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerConfigModel extends ServerConfigModel {
  const _ServerConfigModel({@HiveField(0)@JsonKey(name: 'local_url') required this.localUrl, @HiveField(1)@JsonKey(name: 'remote_url') this.remoteUrl, @HiveField(2)@JsonKey(name: 'token') required this.token, @HiveField(3)@JsonKey(name: 'tuya_access_id') this.tuyaAccessId}): super._();
  factory _ServerConfigModel.fromJson(Map<String, dynamic> json) => _$ServerConfigModelFromJson(json);

@override@HiveField(0)@JsonKey(name: 'local_url') final  String localUrl;
@override@HiveField(1)@JsonKey(name: 'remote_url') final  String? remoteUrl;
@override@HiveField(2)@JsonKey(name: 'token') final  String token;
/// Set for Smart Life through Tuya's cloud instead of Home Assistant;
/// then [localUrl] is the Tuya data center and [token] the Access Secret.
@override@HiveField(3)@JsonKey(name: 'tuya_access_id') final  String? tuyaAccessId;

/// Create a copy of ServerConfigModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerConfigModelCopyWith<_ServerConfigModel> get copyWith => __$ServerConfigModelCopyWithImpl<_ServerConfigModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerConfigModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerConfigModel&&(identical(other.localUrl, localUrl) || other.localUrl == localUrl)&&(identical(other.remoteUrl, remoteUrl) || other.remoteUrl == remoteUrl)&&(identical(other.token, token) || other.token == token)&&(identical(other.tuyaAccessId, tuyaAccessId) || other.tuyaAccessId == tuyaAccessId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,localUrl,remoteUrl,token,tuyaAccessId);

@override
String toString() {
  return 'ServerConfigModel(localUrl: $localUrl, remoteUrl: $remoteUrl, token: $token, tuyaAccessId: $tuyaAccessId)';
}


}

/// @nodoc
abstract mixin class _$ServerConfigModelCopyWith<$Res> implements $ServerConfigModelCopyWith<$Res> {
  factory _$ServerConfigModelCopyWith(_ServerConfigModel value, $Res Function(_ServerConfigModel) _then) = __$ServerConfigModelCopyWithImpl;
@override @useResult
$Res call({
@HiveField(0)@JsonKey(name: 'local_url') String localUrl,@HiveField(1)@JsonKey(name: 'remote_url') String? remoteUrl,@HiveField(2)@JsonKey(name: 'token') String token,@HiveField(3)@JsonKey(name: 'tuya_access_id') String? tuyaAccessId
});




}
/// @nodoc
class __$ServerConfigModelCopyWithImpl<$Res>
    implements _$ServerConfigModelCopyWith<$Res> {
  __$ServerConfigModelCopyWithImpl(this._self, this._then);

  final _ServerConfigModel _self;
  final $Res Function(_ServerConfigModel) _then;

/// Create a copy of ServerConfigModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localUrl = null,Object? remoteUrl = freezed,Object? token = null,Object? tuyaAccessId = freezed,}) {
  return _then(_ServerConfigModel(
localUrl: null == localUrl ? _self.localUrl : localUrl // ignore: cast_nullable_to_non_nullable
as String,remoteUrl: freezed == remoteUrl ? _self.remoteUrl : remoteUrl // ignore: cast_nullable_to_non_nullable
as String?,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,tuyaAccessId: freezed == tuyaAccessId ? _self.tuyaAccessId : tuyaAccessId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
