// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_card_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DashboardCardModel {

@HiveField(0)@JsonKey(name: 'id') String get id;@HiveField(1)@JsonKey(name: 'room_id') String get roomId;@HiveField(2)@JsonKey(name: 'entity_id') String get entityId;@HiveField(3)@JsonKey(name: 'order') int get order;@HiveField(4)@JsonKey(name: 'is_hub') bool get isHub;@HiveField(5)@JsonKey(name: 'title') String? get title;@HiveField(6)@JsonKey(name: 'child_entity_ids') List<String> get childEntityIds;
/// Create a copy of DashboardCardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardCardModelCopyWith<DashboardCardModel> get copyWith => _$DashboardCardModelCopyWithImpl<DashboardCardModel>(this as DashboardCardModel, _$identity);

  /// Serializes this DashboardCardModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardCardModel&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.order, order) || other.order == order)&&(identical(other.isHub, isHub) || other.isHub == isHub)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.childEntityIds, childEntityIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,roomId,entityId,order,isHub,title,const DeepCollectionEquality().hash(childEntityIds));

@override
String toString() {
  return 'DashboardCardModel(id: $id, roomId: $roomId, entityId: $entityId, order: $order, isHub: $isHub, title: $title, childEntityIds: $childEntityIds)';
}


}

/// @nodoc
abstract mixin class $DashboardCardModelCopyWith<$Res>  {
  factory $DashboardCardModelCopyWith(DashboardCardModel value, $Res Function(DashboardCardModel) _then) = _$DashboardCardModelCopyWithImpl;
@useResult
$Res call({
@HiveField(0)@JsonKey(name: 'id') String id,@HiveField(1)@JsonKey(name: 'room_id') String roomId,@HiveField(2)@JsonKey(name: 'entity_id') String entityId,@HiveField(3)@JsonKey(name: 'order') int order,@HiveField(4)@JsonKey(name: 'is_hub') bool isHub,@HiveField(5)@JsonKey(name: 'title') String? title,@HiveField(6)@JsonKey(name: 'child_entity_ids') List<String> childEntityIds
});




}
/// @nodoc
class _$DashboardCardModelCopyWithImpl<$Res>
    implements $DashboardCardModelCopyWith<$Res> {
  _$DashboardCardModelCopyWithImpl(this._self, this._then);

  final DashboardCardModel _self;
  final $Res Function(DashboardCardModel) _then;

/// Create a copy of DashboardCardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roomId = null,Object? entityId = null,Object? order = null,Object? isHub = null,Object? title = freezed,Object? childEntityIds = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,isHub: null == isHub ? _self.isHub : isHub // ignore: cast_nullable_to_non_nullable
as bool,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,childEntityIds: null == childEntityIds ? _self.childEntityIds : childEntityIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardCardModel].
extension DashboardCardModelPatterns on DashboardCardModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardCardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardCardModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardCardModel value)  $default,){
final _that = this;
switch (_that) {
case _DashboardCardModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardCardModel value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardCardModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'id')  String id, @HiveField(1)@JsonKey(name: 'room_id')  String roomId, @HiveField(2)@JsonKey(name: 'entity_id')  String entityId, @HiveField(3)@JsonKey(name: 'order')  int order, @HiveField(4)@JsonKey(name: 'is_hub')  bool isHub, @HiveField(5)@JsonKey(name: 'title')  String? title, @HiveField(6)@JsonKey(name: 'child_entity_ids')  List<String> childEntityIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardCardModel() when $default != null:
return $default(_that.id,_that.roomId,_that.entityId,_that.order,_that.isHub,_that.title,_that.childEntityIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@HiveField(0)@JsonKey(name: 'id')  String id, @HiveField(1)@JsonKey(name: 'room_id')  String roomId, @HiveField(2)@JsonKey(name: 'entity_id')  String entityId, @HiveField(3)@JsonKey(name: 'order')  int order, @HiveField(4)@JsonKey(name: 'is_hub')  bool isHub, @HiveField(5)@JsonKey(name: 'title')  String? title, @HiveField(6)@JsonKey(name: 'child_entity_ids')  List<String> childEntityIds)  $default,) {final _that = this;
switch (_that) {
case _DashboardCardModel():
return $default(_that.id,_that.roomId,_that.entityId,_that.order,_that.isHub,_that.title,_that.childEntityIds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@HiveField(0)@JsonKey(name: 'id')  String id, @HiveField(1)@JsonKey(name: 'room_id')  String roomId, @HiveField(2)@JsonKey(name: 'entity_id')  String entityId, @HiveField(3)@JsonKey(name: 'order')  int order, @HiveField(4)@JsonKey(name: 'is_hub')  bool isHub, @HiveField(5)@JsonKey(name: 'title')  String? title, @HiveField(6)@JsonKey(name: 'child_entity_ids')  List<String> childEntityIds)?  $default,) {final _that = this;
switch (_that) {
case _DashboardCardModel() when $default != null:
return $default(_that.id,_that.roomId,_that.entityId,_that.order,_that.isHub,_that.title,_that.childEntityIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DashboardCardModel implements DashboardCardModel {
  const _DashboardCardModel({@HiveField(0)@JsonKey(name: 'id') required this.id, @HiveField(1)@JsonKey(name: 'room_id') required this.roomId, @HiveField(2)@JsonKey(name: 'entity_id') required this.entityId, @HiveField(3)@JsonKey(name: 'order') required this.order, @HiveField(4)@JsonKey(name: 'is_hub') this.isHub = false, @HiveField(5)@JsonKey(name: 'title') this.title, @HiveField(6)@JsonKey(name: 'child_entity_ids') final  List<String> childEntityIds = const <String>[]}): _childEntityIds = childEntityIds;
  factory _DashboardCardModel.fromJson(Map<String, dynamic> json) => _$DashboardCardModelFromJson(json);

@override@HiveField(0)@JsonKey(name: 'id') final  String id;
@override@HiveField(1)@JsonKey(name: 'room_id') final  String roomId;
@override@HiveField(2)@JsonKey(name: 'entity_id') final  String entityId;
@override@HiveField(3)@JsonKey(name: 'order') final  int order;
@override@HiveField(4)@JsonKey(name: 'is_hub') final  bool isHub;
@override@HiveField(5)@JsonKey(name: 'title') final  String? title;
 final  List<String> _childEntityIds;
@override@HiveField(6)@JsonKey(name: 'child_entity_ids') List<String> get childEntityIds {
  if (_childEntityIds is EqualUnmodifiableListView) return _childEntityIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_childEntityIds);
}


/// Create a copy of DashboardCardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardCardModelCopyWith<_DashboardCardModel> get copyWith => __$DashboardCardModelCopyWithImpl<_DashboardCardModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DashboardCardModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardCardModel&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.order, order) || other.order == order)&&(identical(other.isHub, isHub) || other.isHub == isHub)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._childEntityIds, _childEntityIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,roomId,entityId,order,isHub,title,const DeepCollectionEquality().hash(_childEntityIds));

@override
String toString() {
  return 'DashboardCardModel(id: $id, roomId: $roomId, entityId: $entityId, order: $order, isHub: $isHub, title: $title, childEntityIds: $childEntityIds)';
}


}

/// @nodoc
abstract mixin class _$DashboardCardModelCopyWith<$Res> implements $DashboardCardModelCopyWith<$Res> {
  factory _$DashboardCardModelCopyWith(_DashboardCardModel value, $Res Function(_DashboardCardModel) _then) = __$DashboardCardModelCopyWithImpl;
@override @useResult
$Res call({
@HiveField(0)@JsonKey(name: 'id') String id,@HiveField(1)@JsonKey(name: 'room_id') String roomId,@HiveField(2)@JsonKey(name: 'entity_id') String entityId,@HiveField(3)@JsonKey(name: 'order') int order,@HiveField(4)@JsonKey(name: 'is_hub') bool isHub,@HiveField(5)@JsonKey(name: 'title') String? title,@HiveField(6)@JsonKey(name: 'child_entity_ids') List<String> childEntityIds
});




}
/// @nodoc
class __$DashboardCardModelCopyWithImpl<$Res>
    implements _$DashboardCardModelCopyWith<$Res> {
  __$DashboardCardModelCopyWithImpl(this._self, this._then);

  final _DashboardCardModel _self;
  final $Res Function(_DashboardCardModel) _then;

/// Create a copy of DashboardCardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roomId = null,Object? entityId = null,Object? order = null,Object? isHub = null,Object? title = freezed,Object? childEntityIds = null,}) {
  return _then(_DashboardCardModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,isHub: null == isHub ? _self.isHub : isHub // ignore: cast_nullable_to_non_nullable
as bool,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,childEntityIds: null == childEntityIds ? _self._childEntityIds : childEntityIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
