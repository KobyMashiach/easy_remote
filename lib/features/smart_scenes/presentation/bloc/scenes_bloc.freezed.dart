// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scenes_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScenesEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScenesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesEvent()';
}


}

/// @nodoc
class $ScenesEventCopyWith<$Res>  {
$ScenesEventCopyWith(ScenesEvent _, $Res Function(ScenesEvent) __);
}


/// Adds pattern-matching-related methods to [ScenesEvent].
extension ScenesEventPatterns on ScenesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _Save value)?  save,TResult Function( _Delete value)?  delete,TResult Function( _SetEnabled value)?  setEnabled,TResult Function( _Run value)?  run,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Save() when save != null:
return save(_that);case _Delete() when delete != null:
return delete(_that);case _SetEnabled() when setEnabled != null:
return setEnabled(_that);case _Run() when run != null:
return run(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _Save value)  save,required TResult Function( _Delete value)  delete,required TResult Function( _SetEnabled value)  setEnabled,required TResult Function( _Run value)  run,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _Save():
return save(_that);case _Delete():
return delete(_that);case _SetEnabled():
return setEnabled(_that);case _Run():
return run(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _Save value)?  save,TResult? Function( _Delete value)?  delete,TResult? Function( _SetEnabled value)?  setEnabled,TResult? Function( _Run value)?  run,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Save() when save != null:
return save(_that);case _Delete() when delete != null:
return delete(_that);case _SetEnabled() when setEnabled != null:
return setEnabled(_that);case _Run() when run != null:
return run(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function( SmartScene scene)?  save,TResult Function( SmartScene scene)?  delete,TResult Function( SmartScene scene,  bool enabled)?  setEnabled,TResult Function( SmartScene scene)?  run,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.scene);case _Delete() when delete != null:
return delete(_that.scene);case _SetEnabled() when setEnabled != null:
return setEnabled(_that.scene,_that.enabled);case _Run() when run != null:
return run(_that.scene);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function( SmartScene scene)  save,required TResult Function( SmartScene scene)  delete,required TResult Function( SmartScene scene,  bool enabled)  setEnabled,required TResult Function( SmartScene scene)  run,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _Save():
return save(_that.scene);case _Delete():
return delete(_that.scene);case _SetEnabled():
return setEnabled(_that.scene,_that.enabled);case _Run():
return run(_that.scene);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function( SmartScene scene)?  save,TResult? Function( SmartScene scene)?  delete,TResult? Function( SmartScene scene,  bool enabled)?  setEnabled,TResult? Function( SmartScene scene)?  run,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.scene);case _Delete() when delete != null:
return delete(_that.scene);case _SetEnabled() when setEnabled != null:
return setEnabled(_that.scene,_that.enabled);case _Run() when run != null:
return run(_that.scene);case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements ScenesEvent {
  const _Init();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesEvent.init'))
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
  return 'ScenesEvent.init()';
}


}




/// @nodoc


class _Save with DiagnosticableTreeMixin implements ScenesEvent {
  const _Save(this.scene);
  

 final  SmartScene scene;

/// Create a copy of ScenesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveCopyWith<_Save> get copyWith => __$SaveCopyWithImpl<_Save>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesEvent.save'))
    ..add(DiagnosticsProperty('scene', scene));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Save&&(identical(other.scene, scene) || other.scene == scene));
}


@override
int get hashCode => Object.hash(runtimeType,scene);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesEvent.save(scene: $scene)';
}


}

/// @nodoc
abstract mixin class _$SaveCopyWith<$Res> implements $ScenesEventCopyWith<$Res> {
  factory _$SaveCopyWith(_Save value, $Res Function(_Save) _then) = __$SaveCopyWithImpl;
@useResult
$Res call({
 SmartScene scene
});




}
/// @nodoc
class __$SaveCopyWithImpl<$Res>
    implements _$SaveCopyWith<$Res> {
  __$SaveCopyWithImpl(this._self, this._then);

  final _Save _self;
  final $Res Function(_Save) _then;

/// Create a copy of ScenesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scene = null,}) {
  return _then(_Save(
null == scene ? _self.scene : scene // ignore: cast_nullable_to_non_nullable
as SmartScene,
  ));
}


}

/// @nodoc


class _Delete with DiagnosticableTreeMixin implements ScenesEvent {
  const _Delete(this.scene);
  

 final  SmartScene scene;

/// Create a copy of ScenesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteCopyWith<_Delete> get copyWith => __$DeleteCopyWithImpl<_Delete>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesEvent.delete'))
    ..add(DiagnosticsProperty('scene', scene));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Delete&&(identical(other.scene, scene) || other.scene == scene));
}


@override
int get hashCode => Object.hash(runtimeType,scene);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesEvent.delete(scene: $scene)';
}


}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res> implements $ScenesEventCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) = __$DeleteCopyWithImpl;
@useResult
$Res call({
 SmartScene scene
});




}
/// @nodoc
class __$DeleteCopyWithImpl<$Res>
    implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

/// Create a copy of ScenesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scene = null,}) {
  return _then(_Delete(
null == scene ? _self.scene : scene // ignore: cast_nullable_to_non_nullable
as SmartScene,
  ));
}


}

/// @nodoc


class _SetEnabled with DiagnosticableTreeMixin implements ScenesEvent {
  const _SetEnabled(this.scene, this.enabled);
  

 final  SmartScene scene;
 final  bool enabled;

/// Create a copy of ScenesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetEnabledCopyWith<_SetEnabled> get copyWith => __$SetEnabledCopyWithImpl<_SetEnabled>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesEvent.setEnabled'))
    ..add(DiagnosticsProperty('scene', scene))..add(DiagnosticsProperty('enabled', enabled));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetEnabled&&(identical(other.scene, scene) || other.scene == scene)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,scene,enabled);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesEvent.setEnabled(scene: $scene, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$SetEnabledCopyWith<$Res> implements $ScenesEventCopyWith<$Res> {
  factory _$SetEnabledCopyWith(_SetEnabled value, $Res Function(_SetEnabled) _then) = __$SetEnabledCopyWithImpl;
@useResult
$Res call({
 SmartScene scene, bool enabled
});




}
/// @nodoc
class __$SetEnabledCopyWithImpl<$Res>
    implements _$SetEnabledCopyWith<$Res> {
  __$SetEnabledCopyWithImpl(this._self, this._then);

  final _SetEnabled _self;
  final $Res Function(_SetEnabled) _then;

/// Create a copy of ScenesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scene = null,Object? enabled = null,}) {
  return _then(_SetEnabled(
null == scene ? _self.scene : scene // ignore: cast_nullable_to_non_nullable
as SmartScene,null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _Run with DiagnosticableTreeMixin implements ScenesEvent {
  const _Run(this.scene);
  

 final  SmartScene scene;

/// Create a copy of ScenesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RunCopyWith<_Run> get copyWith => __$RunCopyWithImpl<_Run>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesEvent.run'))
    ..add(DiagnosticsProperty('scene', scene));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Run&&(identical(other.scene, scene) || other.scene == scene));
}


@override
int get hashCode => Object.hash(runtimeType,scene);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesEvent.run(scene: $scene)';
}


}

/// @nodoc
abstract mixin class _$RunCopyWith<$Res> implements $ScenesEventCopyWith<$Res> {
  factory _$RunCopyWith(_Run value, $Res Function(_Run) _then) = __$RunCopyWithImpl;
@useResult
$Res call({
 SmartScene scene
});




}
/// @nodoc
class __$RunCopyWithImpl<$Res>
    implements _$RunCopyWith<$Res> {
  __$RunCopyWithImpl(this._self, this._then);

  final _Run _self;
  final $Res Function(_Run) _then;

/// Create a copy of ScenesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scene = null,}) {
  return _then(_Run(
null == scene ? _self.scene : scene // ignore: cast_nullable_to_non_nullable
as SmartScene,
  ));
}


}

/// @nodoc
mixin _$ScenesState implements DiagnosticableTreeMixin {

 List<SmartScene> get scenes;
/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScenesStateCopyWith<ScenesState> get copyWith => _$ScenesStateCopyWithImpl<ScenesState>(this as ScenesState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesState'))
    ..add(DiagnosticsProperty('scenes', scenes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScenesState&&const DeepCollectionEquality().equals(other.scenes, scenes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(scenes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesState(scenes: $scenes)';
}


}

/// @nodoc
abstract mixin class $ScenesStateCopyWith<$Res>  {
  factory $ScenesStateCopyWith(ScenesState value, $Res Function(ScenesState) _then) = _$ScenesStateCopyWithImpl;
@useResult
$Res call({
 List<SmartScene> scenes
});




}
/// @nodoc
class _$ScenesStateCopyWithImpl<$Res>
    implements $ScenesStateCopyWith<$Res> {
  _$ScenesStateCopyWithImpl(this._self, this._then);

  final ScenesState _self;
  final $Res Function(ScenesState) _then;

/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scenes = null,}) {
  return _then(_self.copyWith(
scenes: null == scenes ? _self.scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<SmartScene>,
  ));
}

}


/// Adds pattern-matching-related methods to [ScenesState].
extension ScenesStatePatterns on ScenesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( Loaded value)?  loaded,TResult Function( Saved value)?  saved,TResult Function( Ran value)?  ran,TResult Function( ErrorMessage value)?  errorMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Saved() when saved != null:
return saved(_that);case Ran() when ran != null:
return ran(_that);case ErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( Loaded value)  loaded,required TResult Function( Saved value)  saved,required TResult Function( Ran value)  ran,required TResult Function( ErrorMessage value)  errorMessage,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case Saved():
return saved(_that);case Ran():
return ran(_that);case ErrorMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( Loaded value)?  loaded,TResult? Function( Saved value)?  saved,TResult? Function( Ran value)?  ran,TResult? Function( ErrorMessage value)?  errorMessage,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Saved() when saved != null:
return saved(_that);case Ran() when ran != null:
return ran(_that);case ErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<SmartScene> scenes)?  initial,TResult Function( List<SmartScene> scenes)?  loading,TResult Function( List<SmartScene> scenes)?  loaded,TResult Function( List<SmartScene> scenes)?  saved,TResult Function( List<SmartScene> scenes)?  ran,TResult Function( List<SmartScene> scenes,  String error)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.scenes);case Loading() when loading != null:
return loading(_that.scenes);case Loaded() when loaded != null:
return loaded(_that.scenes);case Saved() when saved != null:
return saved(_that.scenes);case Ran() when ran != null:
return ran(_that.scenes);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.scenes,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<SmartScene> scenes)  initial,required TResult Function( List<SmartScene> scenes)  loading,required TResult Function( List<SmartScene> scenes)  loaded,required TResult Function( List<SmartScene> scenes)  saved,required TResult Function( List<SmartScene> scenes)  ran,required TResult Function( List<SmartScene> scenes,  String error)  errorMessage,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.scenes);case Loading():
return loading(_that.scenes);case Loaded():
return loaded(_that.scenes);case Saved():
return saved(_that.scenes);case Ran():
return ran(_that.scenes);case ErrorMessage():
return errorMessage(_that.scenes,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<SmartScene> scenes)?  initial,TResult? Function( List<SmartScene> scenes)?  loading,TResult? Function( List<SmartScene> scenes)?  loaded,TResult? Function( List<SmartScene> scenes)?  saved,TResult? Function( List<SmartScene> scenes)?  ran,TResult? Function( List<SmartScene> scenes,  String error)?  errorMessage,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.scenes);case Loading() when loading != null:
return loading(_that.scenes);case Loaded() when loaded != null:
return loaded(_that.scenes);case Saved() when saved != null:
return saved(_that.scenes);case Ran() when ran != null:
return ran(_that.scenes);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.scenes,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Initial with DiagnosticableTreeMixin implements ScenesState {
  const Initial(final  List<SmartScene> scenes): _scenes = scenes;
  

 final  List<SmartScene> _scenes;
@override List<SmartScene> get scenes {
  if (_scenes is EqualUnmodifiableListView) return _scenes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scenes);
}


/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesState.initial'))
    ..add(DiagnosticsProperty('scenes', scenes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial&&const DeepCollectionEquality().equals(other._scenes, _scenes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_scenes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesState.initial(scenes: $scenes)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $ScenesStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 List<SmartScene> scenes
});




}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scenes = null,}) {
  return _then(Initial(
null == scenes ? _self._scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<SmartScene>,
  ));
}


}

/// @nodoc


class Loading with DiagnosticableTreeMixin implements ScenesState {
  const Loading(final  List<SmartScene> scenes): _scenes = scenes;
  

 final  List<SmartScene> _scenes;
@override List<SmartScene> get scenes {
  if (_scenes is EqualUnmodifiableListView) return _scenes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scenes);
}


/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingCopyWith<Loading> get copyWith => _$LoadingCopyWithImpl<Loading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesState.loading'))
    ..add(DiagnosticsProperty('scenes', scenes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading&&const DeepCollectionEquality().equals(other._scenes, _scenes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_scenes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesState.loading(scenes: $scenes)';
}


}

/// @nodoc
abstract mixin class $LoadingCopyWith<$Res> implements $ScenesStateCopyWith<$Res> {
  factory $LoadingCopyWith(Loading value, $Res Function(Loading) _then) = _$LoadingCopyWithImpl;
@override @useResult
$Res call({
 List<SmartScene> scenes
});




}
/// @nodoc
class _$LoadingCopyWithImpl<$Res>
    implements $LoadingCopyWith<$Res> {
  _$LoadingCopyWithImpl(this._self, this._then);

  final Loading _self;
  final $Res Function(Loading) _then;

/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scenes = null,}) {
  return _then(Loading(
null == scenes ? _self._scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<SmartScene>,
  ));
}


}

/// @nodoc


class Loaded with DiagnosticableTreeMixin implements ScenesState {
  const Loaded(final  List<SmartScene> scenes): _scenes = scenes;
  

 final  List<SmartScene> _scenes;
@override List<SmartScene> get scenes {
  if (_scenes is EqualUnmodifiableListView) return _scenes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scenes);
}


/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesState.loaded'))
    ..add(DiagnosticsProperty('scenes', scenes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&const DeepCollectionEquality().equals(other._scenes, _scenes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_scenes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesState.loaded(scenes: $scenes)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $ScenesStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@override @useResult
$Res call({
 List<SmartScene> scenes
});




}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scenes = null,}) {
  return _then(Loaded(
null == scenes ? _self._scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<SmartScene>,
  ));
}


}

/// @nodoc


class Saved with DiagnosticableTreeMixin implements ScenesState {
  const Saved(final  List<SmartScene> scenes): _scenes = scenes;
  

 final  List<SmartScene> _scenes;
@override List<SmartScene> get scenes {
  if (_scenes is EqualUnmodifiableListView) return _scenes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scenes);
}


/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedCopyWith<Saved> get copyWith => _$SavedCopyWithImpl<Saved>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesState.saved'))
    ..add(DiagnosticsProperty('scenes', scenes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Saved&&const DeepCollectionEquality().equals(other._scenes, _scenes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_scenes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesState.saved(scenes: $scenes)';
}


}

/// @nodoc
abstract mixin class $SavedCopyWith<$Res> implements $ScenesStateCopyWith<$Res> {
  factory $SavedCopyWith(Saved value, $Res Function(Saved) _then) = _$SavedCopyWithImpl;
@override @useResult
$Res call({
 List<SmartScene> scenes
});




}
/// @nodoc
class _$SavedCopyWithImpl<$Res>
    implements $SavedCopyWith<$Res> {
  _$SavedCopyWithImpl(this._self, this._then);

  final Saved _self;
  final $Res Function(Saved) _then;

/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scenes = null,}) {
  return _then(Saved(
null == scenes ? _self._scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<SmartScene>,
  ));
}


}

/// @nodoc


class Ran with DiagnosticableTreeMixin implements ScenesState {
  const Ran(final  List<SmartScene> scenes): _scenes = scenes;
  

 final  List<SmartScene> _scenes;
@override List<SmartScene> get scenes {
  if (_scenes is EqualUnmodifiableListView) return _scenes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scenes);
}


/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RanCopyWith<Ran> get copyWith => _$RanCopyWithImpl<Ran>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesState.ran'))
    ..add(DiagnosticsProperty('scenes', scenes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ran&&const DeepCollectionEquality().equals(other._scenes, _scenes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_scenes));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesState.ran(scenes: $scenes)';
}


}

/// @nodoc
abstract mixin class $RanCopyWith<$Res> implements $ScenesStateCopyWith<$Res> {
  factory $RanCopyWith(Ran value, $Res Function(Ran) _then) = _$RanCopyWithImpl;
@override @useResult
$Res call({
 List<SmartScene> scenes
});




}
/// @nodoc
class _$RanCopyWithImpl<$Res>
    implements $RanCopyWith<$Res> {
  _$RanCopyWithImpl(this._self, this._then);

  final Ran _self;
  final $Res Function(Ran) _then;

/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scenes = null,}) {
  return _then(Ran(
null == scenes ? _self._scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<SmartScene>,
  ));
}


}

/// @nodoc


class ErrorMessage with DiagnosticableTreeMixin implements ScenesState {
  const ErrorMessage(final  List<SmartScene> scenes, this.error): _scenes = scenes;
  

 final  List<SmartScene> _scenes;
@override List<SmartScene> get scenes {
  if (_scenes is EqualUnmodifiableListView) return _scenes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scenes);
}

 final  String error;

/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorMessageCopyWith<ErrorMessage> get copyWith => _$ErrorMessageCopyWithImpl<ErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScenesState.errorMessage'))
    ..add(DiagnosticsProperty('scenes', scenes))..add(DiagnosticsProperty('error', error));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorMessage&&const DeepCollectionEquality().equals(other._scenes, _scenes)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_scenes),error);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScenesState.errorMessage(scenes: $scenes, error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorMessageCopyWith<$Res> implements $ScenesStateCopyWith<$Res> {
  factory $ErrorMessageCopyWith(ErrorMessage value, $Res Function(ErrorMessage) _then) = _$ErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 List<SmartScene> scenes, String error
});




}
/// @nodoc
class _$ErrorMessageCopyWithImpl<$Res>
    implements $ErrorMessageCopyWith<$Res> {
  _$ErrorMessageCopyWithImpl(this._self, this._then);

  final ErrorMessage _self;
  final $Res Function(ErrorMessage) _then;

/// Create a copy of ScenesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scenes = null,Object? error = null,}) {
  return _then(ErrorMessage(
null == scenes ? _self._scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<SmartScene>,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
