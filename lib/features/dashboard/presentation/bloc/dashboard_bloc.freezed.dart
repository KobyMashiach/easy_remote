// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent()';
}


}

/// @nodoc
class $DashboardEventCopyWith<$Res>  {
$DashboardEventCopyWith(DashboardEvent _, $Res Function(DashboardEvent) __);
}


/// Adds pattern-matching-related methods to [DashboardEvent].
extension DashboardEventPatterns on DashboardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _SelectRoom value)?  selectRoom,TResult Function( _SetEditing value)?  setEditing,TResult Function( _AddRoom value)?  addRoom,TResult Function( _RenameRoom value)?  renameRoom,TResult Function( _DeleteRoom value)?  deleteRoom,TResult Function( _AddCard value)?  addCard,TResult Function( _RemoveCard value)?  removeCard,TResult Function( _MoveCard value)?  moveCard,TResult Function( _LinkHubChild value)?  linkHubChild,TResult Function( _UnlinkHubChild value)?  unlinkHubChild,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _SelectRoom() when selectRoom != null:
return selectRoom(_that);case _SetEditing() when setEditing != null:
return setEditing(_that);case _AddRoom() when addRoom != null:
return addRoom(_that);case _RenameRoom() when renameRoom != null:
return renameRoom(_that);case _DeleteRoom() when deleteRoom != null:
return deleteRoom(_that);case _AddCard() when addCard != null:
return addCard(_that);case _RemoveCard() when removeCard != null:
return removeCard(_that);case _MoveCard() when moveCard != null:
return moveCard(_that);case _LinkHubChild() when linkHubChild != null:
return linkHubChild(_that);case _UnlinkHubChild() when unlinkHubChild != null:
return unlinkHubChild(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _SelectRoom value)  selectRoom,required TResult Function( _SetEditing value)  setEditing,required TResult Function( _AddRoom value)  addRoom,required TResult Function( _RenameRoom value)  renameRoom,required TResult Function( _DeleteRoom value)  deleteRoom,required TResult Function( _AddCard value)  addCard,required TResult Function( _RemoveCard value)  removeCard,required TResult Function( _MoveCard value)  moveCard,required TResult Function( _LinkHubChild value)  linkHubChild,required TResult Function( _UnlinkHubChild value)  unlinkHubChild,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _SelectRoom():
return selectRoom(_that);case _SetEditing():
return setEditing(_that);case _AddRoom():
return addRoom(_that);case _RenameRoom():
return renameRoom(_that);case _DeleteRoom():
return deleteRoom(_that);case _AddCard():
return addCard(_that);case _RemoveCard():
return removeCard(_that);case _MoveCard():
return moveCard(_that);case _LinkHubChild():
return linkHubChild(_that);case _UnlinkHubChild():
return unlinkHubChild(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _SelectRoom value)?  selectRoom,TResult? Function( _SetEditing value)?  setEditing,TResult? Function( _AddRoom value)?  addRoom,TResult? Function( _RenameRoom value)?  renameRoom,TResult? Function( _DeleteRoom value)?  deleteRoom,TResult? Function( _AddCard value)?  addCard,TResult? Function( _RemoveCard value)?  removeCard,TResult? Function( _MoveCard value)?  moveCard,TResult? Function( _LinkHubChild value)?  linkHubChild,TResult? Function( _UnlinkHubChild value)?  unlinkHubChild,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _SelectRoom() when selectRoom != null:
return selectRoom(_that);case _SetEditing() when setEditing != null:
return setEditing(_that);case _AddRoom() when addRoom != null:
return addRoom(_that);case _RenameRoom() when renameRoom != null:
return renameRoom(_that);case _DeleteRoom() when deleteRoom != null:
return deleteRoom(_that);case _AddCard() when addCard != null:
return addCard(_that);case _RemoveCard() when removeCard != null:
return removeCard(_that);case _MoveCard() when moveCard != null:
return moveCard(_that);case _LinkHubChild() when linkHubChild != null:
return linkHubChild(_that);case _UnlinkHubChild() when unlinkHubChild != null:
return unlinkHubChild(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function( String roomId)?  selectRoom,TResult Function( bool editing)?  setEditing,TResult Function( String name)?  addRoom,TResult Function( String roomId,  String name)?  renameRoom,TResult Function( String roomId)?  deleteRoom,TResult Function( String roomId,  String entityId,  bool isHub)?  addCard,TResult Function( String cardId)?  removeCard,TResult Function( String cardId,  int toIndex)?  moveCard,TResult Function( String cardId,  String entityId)?  linkHubChild,TResult Function( String cardId,  String entityId)?  unlinkHubChild,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _SelectRoom() when selectRoom != null:
return selectRoom(_that.roomId);case _SetEditing() when setEditing != null:
return setEditing(_that.editing);case _AddRoom() when addRoom != null:
return addRoom(_that.name);case _RenameRoom() when renameRoom != null:
return renameRoom(_that.roomId,_that.name);case _DeleteRoom() when deleteRoom != null:
return deleteRoom(_that.roomId);case _AddCard() when addCard != null:
return addCard(_that.roomId,_that.entityId,_that.isHub);case _RemoveCard() when removeCard != null:
return removeCard(_that.cardId);case _MoveCard() when moveCard != null:
return moveCard(_that.cardId,_that.toIndex);case _LinkHubChild() when linkHubChild != null:
return linkHubChild(_that.cardId,_that.entityId);case _UnlinkHubChild() when unlinkHubChild != null:
return unlinkHubChild(_that.cardId,_that.entityId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function( String roomId)  selectRoom,required TResult Function( bool editing)  setEditing,required TResult Function( String name)  addRoom,required TResult Function( String roomId,  String name)  renameRoom,required TResult Function( String roomId)  deleteRoom,required TResult Function( String roomId,  String entityId,  bool isHub)  addCard,required TResult Function( String cardId)  removeCard,required TResult Function( String cardId,  int toIndex)  moveCard,required TResult Function( String cardId,  String entityId)  linkHubChild,required TResult Function( String cardId,  String entityId)  unlinkHubChild,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _SelectRoom():
return selectRoom(_that.roomId);case _SetEditing():
return setEditing(_that.editing);case _AddRoom():
return addRoom(_that.name);case _RenameRoom():
return renameRoom(_that.roomId,_that.name);case _DeleteRoom():
return deleteRoom(_that.roomId);case _AddCard():
return addCard(_that.roomId,_that.entityId,_that.isHub);case _RemoveCard():
return removeCard(_that.cardId);case _MoveCard():
return moveCard(_that.cardId,_that.toIndex);case _LinkHubChild():
return linkHubChild(_that.cardId,_that.entityId);case _UnlinkHubChild():
return unlinkHubChild(_that.cardId,_that.entityId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function( String roomId)?  selectRoom,TResult? Function( bool editing)?  setEditing,TResult? Function( String name)?  addRoom,TResult? Function( String roomId,  String name)?  renameRoom,TResult? Function( String roomId)?  deleteRoom,TResult? Function( String roomId,  String entityId,  bool isHub)?  addCard,TResult? Function( String cardId)?  removeCard,TResult? Function( String cardId,  int toIndex)?  moveCard,TResult? Function( String cardId,  String entityId)?  linkHubChild,TResult? Function( String cardId,  String entityId)?  unlinkHubChild,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _SelectRoom() when selectRoom != null:
return selectRoom(_that.roomId);case _SetEditing() when setEditing != null:
return setEditing(_that.editing);case _AddRoom() when addRoom != null:
return addRoom(_that.name);case _RenameRoom() when renameRoom != null:
return renameRoom(_that.roomId,_that.name);case _DeleteRoom() when deleteRoom != null:
return deleteRoom(_that.roomId);case _AddCard() when addCard != null:
return addCard(_that.roomId,_that.entityId,_that.isHub);case _RemoveCard() when removeCard != null:
return removeCard(_that.cardId);case _MoveCard() when moveCard != null:
return moveCard(_that.cardId,_that.toIndex);case _LinkHubChild() when linkHubChild != null:
return linkHubChild(_that.cardId,_that.entityId);case _UnlinkHubChild() when unlinkHubChild != null:
return unlinkHubChild(_that.cardId,_that.entityId);case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements DashboardEvent {
  const _Init();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.init'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Init);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.init()';
}


}




/// @nodoc


class _SelectRoom with DiagnosticableTreeMixin implements DashboardEvent {
  const _SelectRoom(this.roomId);
  

 final  String roomId;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectRoomCopyWith<_SelectRoom> get copyWith => __$SelectRoomCopyWithImpl<_SelectRoom>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.selectRoom'))
    ..add(DiagnosticsProperty('roomId', roomId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectRoom&&(identical(other.roomId, roomId) || other.roomId == roomId));
}


@override
int get hashCode => Object.hash(runtimeType,roomId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.selectRoom(roomId: $roomId)';
}


}

/// @nodoc
abstract mixin class _$SelectRoomCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$SelectRoomCopyWith(_SelectRoom value, $Res Function(_SelectRoom) _then) = __$SelectRoomCopyWithImpl;
@useResult
$Res call({
 String roomId
});




}
/// @nodoc
class __$SelectRoomCopyWithImpl<$Res>
    implements _$SelectRoomCopyWith<$Res> {
  __$SelectRoomCopyWithImpl(this._self, this._then);

  final _SelectRoom _self;
  final $Res Function(_SelectRoom) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? roomId = null,}) {
  return _then(_SelectRoom(
null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SetEditing with DiagnosticableTreeMixin implements DashboardEvent {
  const _SetEditing(this.editing);
  

 final  bool editing;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetEditingCopyWith<_SetEditing> get copyWith => __$SetEditingCopyWithImpl<_SetEditing>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.setEditing'))
    ..add(DiagnosticsProperty('editing', editing));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetEditing&&(identical(other.editing, editing) || other.editing == editing));
}


@override
int get hashCode => Object.hash(runtimeType,editing);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.setEditing(editing: $editing)';
}


}

/// @nodoc
abstract mixin class _$SetEditingCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$SetEditingCopyWith(_SetEditing value, $Res Function(_SetEditing) _then) = __$SetEditingCopyWithImpl;
@useResult
$Res call({
 bool editing
});




}
/// @nodoc
class __$SetEditingCopyWithImpl<$Res>
    implements _$SetEditingCopyWith<$Res> {
  __$SetEditingCopyWithImpl(this._self, this._then);

  final _SetEditing _self;
  final $Res Function(_SetEditing) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? editing = null,}) {
  return _then(_SetEditing(
null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _AddRoom with DiagnosticableTreeMixin implements DashboardEvent {
  const _AddRoom(this.name);
  

 final  String name;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddRoomCopyWith<_AddRoom> get copyWith => __$AddRoomCopyWithImpl<_AddRoom>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.addRoom'))
    ..add(DiagnosticsProperty('name', name));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddRoom&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.addRoom(name: $name)';
}


}

/// @nodoc
abstract mixin class _$AddRoomCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$AddRoomCopyWith(_AddRoom value, $Res Function(_AddRoom) _then) = __$AddRoomCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$AddRoomCopyWithImpl<$Res>
    implements _$AddRoomCopyWith<$Res> {
  __$AddRoomCopyWithImpl(this._self, this._then);

  final _AddRoom _self;
  final $Res Function(_AddRoom) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_AddRoom(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RenameRoom with DiagnosticableTreeMixin implements DashboardEvent {
  const _RenameRoom(this.roomId, this.name);
  

 final  String roomId;
 final  String name;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RenameRoomCopyWith<_RenameRoom> get copyWith => __$RenameRoomCopyWithImpl<_RenameRoom>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.renameRoom'))
    ..add(DiagnosticsProperty('roomId', roomId))..add(DiagnosticsProperty('name', name));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RenameRoom&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,roomId,name);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.renameRoom(roomId: $roomId, name: $name)';
}


}

/// @nodoc
abstract mixin class _$RenameRoomCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$RenameRoomCopyWith(_RenameRoom value, $Res Function(_RenameRoom) _then) = __$RenameRoomCopyWithImpl;
@useResult
$Res call({
 String roomId, String name
});




}
/// @nodoc
class __$RenameRoomCopyWithImpl<$Res>
    implements _$RenameRoomCopyWith<$Res> {
  __$RenameRoomCopyWithImpl(this._self, this._then);

  final _RenameRoom _self;
  final $Res Function(_RenameRoom) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? roomId = null,Object? name = null,}) {
  return _then(_RenameRoom(
null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteRoom with DiagnosticableTreeMixin implements DashboardEvent {
  const _DeleteRoom(this.roomId);
  

 final  String roomId;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteRoomCopyWith<_DeleteRoom> get copyWith => __$DeleteRoomCopyWithImpl<_DeleteRoom>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.deleteRoom'))
    ..add(DiagnosticsProperty('roomId', roomId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteRoom&&(identical(other.roomId, roomId) || other.roomId == roomId));
}


@override
int get hashCode => Object.hash(runtimeType,roomId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.deleteRoom(roomId: $roomId)';
}


}

/// @nodoc
abstract mixin class _$DeleteRoomCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$DeleteRoomCopyWith(_DeleteRoom value, $Res Function(_DeleteRoom) _then) = __$DeleteRoomCopyWithImpl;
@useResult
$Res call({
 String roomId
});




}
/// @nodoc
class __$DeleteRoomCopyWithImpl<$Res>
    implements _$DeleteRoomCopyWith<$Res> {
  __$DeleteRoomCopyWithImpl(this._self, this._then);

  final _DeleteRoom _self;
  final $Res Function(_DeleteRoom) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? roomId = null,}) {
  return _then(_DeleteRoom(
null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddCard with DiagnosticableTreeMixin implements DashboardEvent {
  const _AddCard({required this.roomId, required this.entityId, this.isHub = false});
  

 final  String roomId;
 final  String entityId;
@JsonKey() final  bool isHub;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddCardCopyWith<_AddCard> get copyWith => __$AddCardCopyWithImpl<_AddCard>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.addCard'))
    ..add(DiagnosticsProperty('roomId', roomId))..add(DiagnosticsProperty('entityId', entityId))..add(DiagnosticsProperty('isHub', isHub));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddCard&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.isHub, isHub) || other.isHub == isHub));
}


@override
int get hashCode => Object.hash(runtimeType,roomId,entityId,isHub);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.addCard(roomId: $roomId, entityId: $entityId, isHub: $isHub)';
}


}

/// @nodoc
abstract mixin class _$AddCardCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$AddCardCopyWith(_AddCard value, $Res Function(_AddCard) _then) = __$AddCardCopyWithImpl;
@useResult
$Res call({
 String roomId, String entityId, bool isHub
});




}
/// @nodoc
class __$AddCardCopyWithImpl<$Res>
    implements _$AddCardCopyWith<$Res> {
  __$AddCardCopyWithImpl(this._self, this._then);

  final _AddCard _self;
  final $Res Function(_AddCard) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? roomId = null,Object? entityId = null,Object? isHub = null,}) {
  return _then(_AddCard(
roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,isHub: null == isHub ? _self.isHub : isHub // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _RemoveCard with DiagnosticableTreeMixin implements DashboardEvent {
  const _RemoveCard(this.cardId);
  

 final  String cardId;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveCardCopyWith<_RemoveCard> get copyWith => __$RemoveCardCopyWithImpl<_RemoveCard>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.removeCard'))
    ..add(DiagnosticsProperty('cardId', cardId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveCard&&(identical(other.cardId, cardId) || other.cardId == cardId));
}


@override
int get hashCode => Object.hash(runtimeType,cardId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.removeCard(cardId: $cardId)';
}


}

/// @nodoc
abstract mixin class _$RemoveCardCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$RemoveCardCopyWith(_RemoveCard value, $Res Function(_RemoveCard) _then) = __$RemoveCardCopyWithImpl;
@useResult
$Res call({
 String cardId
});




}
/// @nodoc
class __$RemoveCardCopyWithImpl<$Res>
    implements _$RemoveCardCopyWith<$Res> {
  __$RemoveCardCopyWithImpl(this._self, this._then);

  final _RemoveCard _self;
  final $Res Function(_RemoveCard) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cardId = null,}) {
  return _then(_RemoveCard(
null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MoveCard with DiagnosticableTreeMixin implements DashboardEvent {
  const _MoveCard(this.cardId, this.toIndex);
  

 final  String cardId;
 final  int toIndex;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MoveCardCopyWith<_MoveCard> get copyWith => __$MoveCardCopyWithImpl<_MoveCard>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.moveCard'))
    ..add(DiagnosticsProperty('cardId', cardId))..add(DiagnosticsProperty('toIndex', toIndex));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MoveCard&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.toIndex, toIndex) || other.toIndex == toIndex));
}


@override
int get hashCode => Object.hash(runtimeType,cardId,toIndex);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.moveCard(cardId: $cardId, toIndex: $toIndex)';
}


}

/// @nodoc
abstract mixin class _$MoveCardCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$MoveCardCopyWith(_MoveCard value, $Res Function(_MoveCard) _then) = __$MoveCardCopyWithImpl;
@useResult
$Res call({
 String cardId, int toIndex
});




}
/// @nodoc
class __$MoveCardCopyWithImpl<$Res>
    implements _$MoveCardCopyWith<$Res> {
  __$MoveCardCopyWithImpl(this._self, this._then);

  final _MoveCard _self;
  final $Res Function(_MoveCard) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cardId = null,Object? toIndex = null,}) {
  return _then(_MoveCard(
null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,null == toIndex ? _self.toIndex : toIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _LinkHubChild with DiagnosticableTreeMixin implements DashboardEvent {
  const _LinkHubChild(this.cardId, this.entityId);
  

 final  String cardId;
 final  String entityId;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkHubChildCopyWith<_LinkHubChild> get copyWith => __$LinkHubChildCopyWithImpl<_LinkHubChild>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.linkHubChild'))
    ..add(DiagnosticsProperty('cardId', cardId))..add(DiagnosticsProperty('entityId', entityId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkHubChild&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.entityId, entityId) || other.entityId == entityId));
}


@override
int get hashCode => Object.hash(runtimeType,cardId,entityId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.linkHubChild(cardId: $cardId, entityId: $entityId)';
}


}

/// @nodoc
abstract mixin class _$LinkHubChildCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$LinkHubChildCopyWith(_LinkHubChild value, $Res Function(_LinkHubChild) _then) = __$LinkHubChildCopyWithImpl;
@useResult
$Res call({
 String cardId, String entityId
});




}
/// @nodoc
class __$LinkHubChildCopyWithImpl<$Res>
    implements _$LinkHubChildCopyWith<$Res> {
  __$LinkHubChildCopyWithImpl(this._self, this._then);

  final _LinkHubChild _self;
  final $Res Function(_LinkHubChild) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cardId = null,Object? entityId = null,}) {
  return _then(_LinkHubChild(
null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UnlinkHubChild with DiagnosticableTreeMixin implements DashboardEvent {
  const _UnlinkHubChild(this.cardId, this.entityId);
  

 final  String cardId;
 final  String entityId;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnlinkHubChildCopyWith<_UnlinkHubChild> get copyWith => __$UnlinkHubChildCopyWithImpl<_UnlinkHubChild>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardEvent.unlinkHubChild'))
    ..add(DiagnosticsProperty('cardId', cardId))..add(DiagnosticsProperty('entityId', entityId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnlinkHubChild&&(identical(other.cardId, cardId) || other.cardId == cardId)&&(identical(other.entityId, entityId) || other.entityId == entityId));
}


@override
int get hashCode => Object.hash(runtimeType,cardId,entityId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardEvent.unlinkHubChild(cardId: $cardId, entityId: $entityId)';
}


}

/// @nodoc
abstract mixin class _$UnlinkHubChildCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$UnlinkHubChildCopyWith(_UnlinkHubChild value, $Res Function(_UnlinkHubChild) _then) = __$UnlinkHubChildCopyWithImpl;
@useResult
$Res call({
 String cardId, String entityId
});




}
/// @nodoc
class __$UnlinkHubChildCopyWithImpl<$Res>
    implements _$UnlinkHubChildCopyWith<$Res> {
  __$UnlinkHubChildCopyWithImpl(this._self, this._then);

  final _UnlinkHubChild _self;
  final $Res Function(_UnlinkHubChild) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cardId = null,Object? entityId = null,}) {
  return _then(_UnlinkHubChild(
null == cardId ? _self.cardId : cardId // ignore: cast_nullable_to_non_nullable
as String,null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$DashboardState implements DiagnosticableTreeMixin {

 List<RoomModel> get rooms; List<DashboardCardModel> get cards; String get selectedRoomId; bool get editing;
/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStateCopyWith<DashboardState> get copyWith => _$DashboardStateCopyWithImpl<DashboardState>(this as DashboardState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardState'))
    ..add(DiagnosticsProperty('rooms', rooms))..add(DiagnosticsProperty('cards', cards))..add(DiagnosticsProperty('selectedRoomId', selectedRoomId))..add(DiagnosticsProperty('editing', editing));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardState&&const DeepCollectionEquality().equals(other.rooms, rooms)&&const DeepCollectionEquality().equals(other.cards, cards)&&(identical(other.selectedRoomId, selectedRoomId) || other.selectedRoomId == selectedRoomId)&&(identical(other.editing, editing) || other.editing == editing));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(rooms),const DeepCollectionEquality().hash(cards),selectedRoomId,editing);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardState(rooms: $rooms, cards: $cards, selectedRoomId: $selectedRoomId, editing: $editing)';
}


}

/// @nodoc
abstract mixin class $DashboardStateCopyWith<$Res>  {
  factory $DashboardStateCopyWith(DashboardState value, $Res Function(DashboardState) _then) = _$DashboardStateCopyWithImpl;
@useResult
$Res call({
 List<RoomModel> rooms, List<DashboardCardModel> cards, String selectedRoomId, bool editing
});




}
/// @nodoc
class _$DashboardStateCopyWithImpl<$Res>
    implements $DashboardStateCopyWith<$Res> {
  _$DashboardStateCopyWithImpl(this._self, this._then);

  final DashboardState _self;
  final $Res Function(DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rooms = null,Object? cards = null,Object? selectedRoomId = null,Object? editing = null,}) {
  return _then(_self.copyWith(
rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as List<RoomModel>,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<DashboardCardModel>,selectedRoomId: null == selectedRoomId ? _self.selectedRoomId : selectedRoomId // ignore: cast_nullable_to_non_nullable
as String,editing: null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardState].
extension DashboardStatePatterns on DashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loaded value)?  loaded,TResult Function( ErrorMessage value)?  errorMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loaded() when loaded != null:
return loaded(_that);case ErrorMessage() when errorMessage != null:
return errorMessage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loaded value)  loaded,required TResult Function( ErrorMessage value)  errorMessage,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loaded():
return loaded(_that);case ErrorMessage():
return errorMessage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loaded value)?  loaded,TResult? Function( ErrorMessage value)?  errorMessage,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loaded() when loaded != null:
return loaded(_that);case ErrorMessage() when errorMessage != null:
return errorMessage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<RoomModel> rooms,  List<DashboardCardModel> cards,  String selectedRoomId,  bool editing)?  initial,TResult Function( List<RoomModel> rooms,  List<DashboardCardModel> cards,  String selectedRoomId,  bool editing)?  loaded,TResult Function( List<RoomModel> rooms,  List<DashboardCardModel> cards,  String selectedRoomId,  bool editing,  String error)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.rooms,_that.cards,_that.selectedRoomId,_that.editing);case Loaded() when loaded != null:
return loaded(_that.rooms,_that.cards,_that.selectedRoomId,_that.editing);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.rooms,_that.cards,_that.selectedRoomId,_that.editing,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<RoomModel> rooms,  List<DashboardCardModel> cards,  String selectedRoomId,  bool editing)  initial,required TResult Function( List<RoomModel> rooms,  List<DashboardCardModel> cards,  String selectedRoomId,  bool editing)  loaded,required TResult Function( List<RoomModel> rooms,  List<DashboardCardModel> cards,  String selectedRoomId,  bool editing,  String error)  errorMessage,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.rooms,_that.cards,_that.selectedRoomId,_that.editing);case Loaded():
return loaded(_that.rooms,_that.cards,_that.selectedRoomId,_that.editing);case ErrorMessage():
return errorMessage(_that.rooms,_that.cards,_that.selectedRoomId,_that.editing,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<RoomModel> rooms,  List<DashboardCardModel> cards,  String selectedRoomId,  bool editing)?  initial,TResult? Function( List<RoomModel> rooms,  List<DashboardCardModel> cards,  String selectedRoomId,  bool editing)?  loaded,TResult? Function( List<RoomModel> rooms,  List<DashboardCardModel> cards,  String selectedRoomId,  bool editing,  String error)?  errorMessage,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.rooms,_that.cards,_that.selectedRoomId,_that.editing);case Loaded() when loaded != null:
return loaded(_that.rooms,_that.cards,_that.selectedRoomId,_that.editing);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.rooms,_that.cards,_that.selectedRoomId,_that.editing,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Initial with DiagnosticableTreeMixin implements DashboardState {
  const Initial(final  List<RoomModel> rooms, final  List<DashboardCardModel> cards, this.selectedRoomId, this.editing): _rooms = rooms,_cards = cards;
  

 final  List<RoomModel> _rooms;
@override List<RoomModel> get rooms {
  if (_rooms is EqualUnmodifiableListView) return _rooms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rooms);
}

 final  List<DashboardCardModel> _cards;
@override List<DashboardCardModel> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

@override final  String selectedRoomId;
@override final  bool editing;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardState.initial'))
    ..add(DiagnosticsProperty('rooms', rooms))..add(DiagnosticsProperty('cards', cards))..add(DiagnosticsProperty('selectedRoomId', selectedRoomId))..add(DiagnosticsProperty('editing', editing));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial&&const DeepCollectionEquality().equals(other._rooms, _rooms)&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.selectedRoomId, selectedRoomId) || other.selectedRoomId == selectedRoomId)&&(identical(other.editing, editing) || other.editing == editing));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rooms),const DeepCollectionEquality().hash(_cards),selectedRoomId,editing);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardState.initial(rooms: $rooms, cards: $cards, selectedRoomId: $selectedRoomId, editing: $editing)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 List<RoomModel> rooms, List<DashboardCardModel> cards, String selectedRoomId, bool editing
});




}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rooms = null,Object? cards = null,Object? selectedRoomId = null,Object? editing = null,}) {
  return _then(Initial(
null == rooms ? _self._rooms : rooms // ignore: cast_nullable_to_non_nullable
as List<RoomModel>,null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<DashboardCardModel>,null == selectedRoomId ? _self.selectedRoomId : selectedRoomId // ignore: cast_nullable_to_non_nullable
as String,null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class Loaded with DiagnosticableTreeMixin implements DashboardState {
  const Loaded(final  List<RoomModel> rooms, final  List<DashboardCardModel> cards, this.selectedRoomId, this.editing): _rooms = rooms,_cards = cards;
  

 final  List<RoomModel> _rooms;
@override List<RoomModel> get rooms {
  if (_rooms is EqualUnmodifiableListView) return _rooms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rooms);
}

 final  List<DashboardCardModel> _cards;
@override List<DashboardCardModel> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

@override final  String selectedRoomId;
@override final  bool editing;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardState.loaded'))
    ..add(DiagnosticsProperty('rooms', rooms))..add(DiagnosticsProperty('cards', cards))..add(DiagnosticsProperty('selectedRoomId', selectedRoomId))..add(DiagnosticsProperty('editing', editing));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&const DeepCollectionEquality().equals(other._rooms, _rooms)&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.selectedRoomId, selectedRoomId) || other.selectedRoomId == selectedRoomId)&&(identical(other.editing, editing) || other.editing == editing));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rooms),const DeepCollectionEquality().hash(_cards),selectedRoomId,editing);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardState.loaded(rooms: $rooms, cards: $cards, selectedRoomId: $selectedRoomId, editing: $editing)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@override @useResult
$Res call({
 List<RoomModel> rooms, List<DashboardCardModel> cards, String selectedRoomId, bool editing
});




}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rooms = null,Object? cards = null,Object? selectedRoomId = null,Object? editing = null,}) {
  return _then(Loaded(
null == rooms ? _self._rooms : rooms // ignore: cast_nullable_to_non_nullable
as List<RoomModel>,null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<DashboardCardModel>,null == selectedRoomId ? _self.selectedRoomId : selectedRoomId // ignore: cast_nullable_to_non_nullable
as String,null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ErrorMessage with DiagnosticableTreeMixin implements DashboardState {
  const ErrorMessage(final  List<RoomModel> rooms, final  List<DashboardCardModel> cards, this.selectedRoomId, this.editing, this.error): _rooms = rooms,_cards = cards;
  

 final  List<RoomModel> _rooms;
@override List<RoomModel> get rooms {
  if (_rooms is EqualUnmodifiableListView) return _rooms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rooms);
}

 final  List<DashboardCardModel> _cards;
@override List<DashboardCardModel> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

@override final  String selectedRoomId;
@override final  bool editing;
 final  String error;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorMessageCopyWith<ErrorMessage> get copyWith => _$ErrorMessageCopyWithImpl<ErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DashboardState.errorMessage'))
    ..add(DiagnosticsProperty('rooms', rooms))..add(DiagnosticsProperty('cards', cards))..add(DiagnosticsProperty('selectedRoomId', selectedRoomId))..add(DiagnosticsProperty('editing', editing))..add(DiagnosticsProperty('error', error));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorMessage&&const DeepCollectionEquality().equals(other._rooms, _rooms)&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.selectedRoomId, selectedRoomId) || other.selectedRoomId == selectedRoomId)&&(identical(other.editing, editing) || other.editing == editing)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_rooms),const DeepCollectionEquality().hash(_cards),selectedRoomId,editing,error);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DashboardState.errorMessage(rooms: $rooms, cards: $cards, selectedRoomId: $selectedRoomId, editing: $editing, error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorMessageCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory $ErrorMessageCopyWith(ErrorMessage value, $Res Function(ErrorMessage) _then) = _$ErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 List<RoomModel> rooms, List<DashboardCardModel> cards, String selectedRoomId, bool editing, String error
});




}
/// @nodoc
class _$ErrorMessageCopyWithImpl<$Res>
    implements $ErrorMessageCopyWith<$Res> {
  _$ErrorMessageCopyWithImpl(this._self, this._then);

  final ErrorMessage _self;
  final $Res Function(ErrorMessage) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rooms = null,Object? cards = null,Object? selectedRoomId = null,Object? editing = null,Object? error = null,}) {
  return _then(ErrorMessage(
null == rooms ? _self._rooms : rooms // ignore: cast_nullable_to_non_nullable
as List<RoomModel>,null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<DashboardCardModel>,null == selectedRoomId ? _self.selectedRoomId : selectedRoomId // ignore: cast_nullable_to_non_nullable
as String,null == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as bool,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
