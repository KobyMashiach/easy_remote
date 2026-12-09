// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'widget_config_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WidgetConfigModel {

@HiveField(0)@JsonKey(name: 'list_entity_ids') List<String> get listEntityIds;@HiveField(1)@JsonKey(name: 'grid_entity_ids') List<String> get gridEntityIds;@HiveField(2)@JsonKey(name: 'single_entity_id') String? get singleEntityId;
/// Create a copy of WidgetConfigModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetConfigModelCopyWith<WidgetConfigModel> get copyWith => _$WidgetConfigModelCopyWithImpl<WidgetConfigModel>(this as WidgetConfigModel, _$identity);

  /// Serializes this WidgetConfigModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetConfigModel&&const DeepCollectionEquality().equals(other.listEntityIds, listEntityIds)&&const DeepCollectionEquality().equals(other.gridEntityIds, gridEntityIds)&&(identical(other.singleEntityId, singleEntityId) || other.singleEntityId == singleEntityId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(listEntityIds),const DeepCollectionEquality().hash(gridEntityIds),singleEntityId);

@override
String toString() {
  return 'WidgetConfigModel(listEntityIds: $listEntityIds, gridEntityIds: $gridEntityIds, singleEntityId: $singleEntityId)';
}


}

/// @nodoc
abstract mixin class $WidgetConfigModelCopyWith<$Res>  {
  factory $WidgetConfigModelCopyWith(WidgetConfigModel value, $Res Function(WidgetConfigModel) _then) = _$WidgetConfigModelCopyWithImpl;
@useResult
$Res call({
@HiveField(0)@JsonKey(name: 'list_entity_ids') List<String> listEntityIds,@HiveField(1)@JsonKey(name: 'grid_entity_ids') List<String> gridEntityIds,@HiveField(2)@JsonKey(name: 'single_entity_id') String? singleEntityId
});




}
/// @nodoc
class _$WidgetConfigModelCopyWithImpl<$Res>
    implements $WidgetConfigModelCopyWith<$Res> {
  _$WidgetConfigModelCopyWithImpl(this._self, this._then);

  final WidgetConfigModel _self;
  final $Res Function(WidgetConfigModel) _then;

/// Create a copy of WidgetConfigModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listEntityIds = null,Object? gridEntityIds = null,Object? singleEntityId = freezed,}) {
  return _then(_self.copyWith(
listEntityIds: null == listEntityIds ? _self.listEntityIds : listEntityIds // ignore: cast_nullable_to_non_nullable
as List<String>,gridEntityIds: null == gridEntityIds ? _self.gridEntityIds : gridEntityIds // ignore: cast_nullable_to_non_nullable
as List<String>,singleEntityId: freezed == singleEntityId ? _self.singleEntityId : singleEntityId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WidgetConfigModel].
extension WidgetConfigModelPatterns on WidgetConfigModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WidgetConfigModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WidgetConfigModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WidgetConfigModel value)  $default,){
final _that = this;
switch (_that) {
case _WidgetConfigModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WidgetConfigModel value)?  $default,){
final _that = this;
switch (_that) {
case _WidgetConfigModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'list_entity_ids')  List<String> listEntityIds, @HiveField(1)@JsonKey(name: 'grid_entity_ids')  List<String> gridEntityIds, @HiveField(2)@JsonKey(name: 'single_entity_id')  String? singleEntityId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WidgetConfigModel() when $default != null:
return $default(_that.listEntityIds,_that.gridEntityIds,_that.singleEntityId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'list_entity_ids')  List<String> listEntityIds, @HiveField(1)@JsonKey(name: 'grid_entity_ids')  List<String> gridEntityIds, @HiveField(2)@JsonKey(name: 'single_entity_id')  String? singleEntityId)  $default,) {final _that = this;
switch (_that) {
case _WidgetConfigModel():
return $default(_that.listEntityIds,_that.gridEntityIds,_that.singleEntityId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@HiveField(0)@JsonKey(name: 'list_entity_ids')  List<String> listEntityIds, @HiveField(1)@JsonKey(name: 'grid_entity_ids')  List<String> gridEntityIds, @HiveField(2)@JsonKey(name: 'single_entity_id')  String? singleEntityId)?  $default,) {final _that = this;
switch (_that) {
case _WidgetConfigModel() when $default != null:
return $default(_that.listEntityIds,_that.gridEntityIds,_that.singleEntityId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WidgetConfigModel implements WidgetConfigModel {
  const _WidgetConfigModel({@HiveField(0)@JsonKey(name: 'list_entity_ids') final  List<String> listEntityIds = const <String>[], @HiveField(1)@JsonKey(name: 'grid_entity_ids') final  List<String> gridEntityIds = const <String>[], @HiveField(2)@JsonKey(name: 'single_entity_id') this.singleEntityId}): _listEntityIds = listEntityIds,_gridEntityIds = gridEntityIds;
  factory _WidgetConfigModel.fromJson(Map<String, dynamic> json) => _$WidgetConfigModelFromJson(json);

 final  List<String> _listEntityIds;
@override@HiveField(0)@JsonKey(name: 'list_entity_ids') List<String> get listEntityIds {
  if (_listEntityIds is EqualUnmodifiableListView) return _listEntityIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listEntityIds);
}

 final  List<String> _gridEntityIds;
@override@HiveField(1)@JsonKey(name: 'grid_entity_ids') List<String> get gridEntityIds {
  if (_gridEntityIds is EqualUnmodifiableListView) return _gridEntityIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gridEntityIds);
}

@override@HiveField(2)@JsonKey(name: 'single_entity_id') final  String? singleEntityId;

/// Create a copy of WidgetConfigModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WidgetConfigModelCopyWith<_WidgetConfigModel> get copyWith => __$WidgetConfigModelCopyWithImpl<_WidgetConfigModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WidgetConfigModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WidgetConfigModel&&const DeepCollectionEquality().equals(other._listEntityIds, _listEntityIds)&&const DeepCollectionEquality().equals(other._gridEntityIds, _gridEntityIds)&&(identical(other.singleEntityId, singleEntityId) || other.singleEntityId == singleEntityId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_listEntityIds),const DeepCollectionEquality().hash(_gridEntityIds),singleEntityId);

@override
String toString() {
  return 'WidgetConfigModel(listEntityIds: $listEntityIds, gridEntityIds: $gridEntityIds, singleEntityId: $singleEntityId)';
}


}

/// @nodoc
abstract mixin class _$WidgetConfigModelCopyWith<$Res> implements $WidgetConfigModelCopyWith<$Res> {
  factory _$WidgetConfigModelCopyWith(_WidgetConfigModel value, $Res Function(_WidgetConfigModel) _then) = __$WidgetConfigModelCopyWithImpl;
@override @useResult
$Res call({
@HiveField(0)@JsonKey(name: 'list_entity_ids') List<String> listEntityIds,@HiveField(1)@JsonKey(name: 'grid_entity_ids') List<String> gridEntityIds,@HiveField(2)@JsonKey(name: 'single_entity_id') String? singleEntityId
});




}
/// @nodoc
class __$WidgetConfigModelCopyWithImpl<$Res>
    implements _$WidgetConfigModelCopyWith<$Res> {
  __$WidgetConfigModelCopyWithImpl(this._self, this._then);

  final _WidgetConfigModel _self;
  final $Res Function(_WidgetConfigModel) _then;

/// Create a copy of WidgetConfigModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listEntityIds = null,Object? gridEntityIds = null,Object? singleEntityId = freezed,}) {
  return _then(_WidgetConfigModel(
listEntityIds: null == listEntityIds ? _self._listEntityIds : listEntityIds // ignore: cast_nullable_to_non_nullable
as List<String>,gridEntityIds: null == gridEntityIds ? _self._gridEntityIds : gridEntityIds // ignore: cast_nullable_to_non_nullable
as List<String>,singleEntityId: freezed == singleEntityId ? _self.singleEntityId : singleEntityId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
