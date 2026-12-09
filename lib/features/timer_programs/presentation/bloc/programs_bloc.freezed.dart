// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'programs_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProgramsEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgramsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsEvent()';
}


}

/// @nodoc
class $ProgramsEventCopyWith<$Res>  {
$ProgramsEventCopyWith(ProgramsEvent _, $Res Function(ProgramsEvent) __);
}


/// Adds pattern-matching-related methods to [ProgramsEvent].
extension ProgramsEventPatterns on ProgramsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _Save value)?  save,TResult Function( _Delete value)?  delete,TResult Function( _SetEnabled value)?  setEnabled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Save() when save != null:
return save(_that);case _Delete() when delete != null:
return delete(_that);case _SetEnabled() when setEnabled != null:
return setEnabled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _Save value)  save,required TResult Function( _Delete value)  delete,required TResult Function( _SetEnabled value)  setEnabled,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _Save():
return save(_that);case _Delete():
return delete(_that);case _SetEnabled():
return setEnabled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _Save value)?  save,TResult? Function( _Delete value)?  delete,TResult? Function( _SetEnabled value)?  setEnabled,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Save() when save != null:
return save(_that);case _Delete() when delete != null:
return delete(_that);case _SetEnabled() when setEnabled != null:
return setEnabled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function( TimerProgram program,  Map<String, String> deviceNames)?  save,TResult Function( TimerProgram program)?  delete,TResult Function( TimerProgram program,  bool enabled)?  setEnabled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.program,_that.deviceNames);case _Delete() when delete != null:
return delete(_that.program);case _SetEnabled() when setEnabled != null:
return setEnabled(_that.program,_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function( TimerProgram program,  Map<String, String> deviceNames)  save,required TResult Function( TimerProgram program)  delete,required TResult Function( TimerProgram program,  bool enabled)  setEnabled,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _Save():
return save(_that.program,_that.deviceNames);case _Delete():
return delete(_that.program);case _SetEnabled():
return setEnabled(_that.program,_that.enabled);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function( TimerProgram program,  Map<String, String> deviceNames)?  save,TResult? Function( TimerProgram program)?  delete,TResult? Function( TimerProgram program,  bool enabled)?  setEnabled,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.program,_that.deviceNames);case _Delete() when delete != null:
return delete(_that.program);case _SetEnabled() when setEnabled != null:
return setEnabled(_that.program,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements ProgramsEvent {
  const _Init();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsEvent.init'))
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
  return 'ProgramsEvent.init()';
}


}




/// @nodoc


class _Save with DiagnosticableTreeMixin implements ProgramsEvent {
  const _Save(this.program, {final  Map<String, String> deviceNames = const {}}): _deviceNames = deviceNames;
  

 final  TimerProgram program;
 final  Map<String, String> _deviceNames;
@JsonKey() Map<String, String> get deviceNames {
  if (_deviceNames is EqualUnmodifiableMapView) return _deviceNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_deviceNames);
}


/// Create a copy of ProgramsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveCopyWith<_Save> get copyWith => __$SaveCopyWithImpl<_Save>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsEvent.save'))
    ..add(DiagnosticsProperty('program', program))..add(DiagnosticsProperty('deviceNames', deviceNames));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Save&&(identical(other.program, program) || other.program == program)&&const DeepCollectionEquality().equals(other._deviceNames, _deviceNames));
}


@override
int get hashCode => Object.hash(runtimeType,program,const DeepCollectionEquality().hash(_deviceNames));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsEvent.save(program: $program, deviceNames: $deviceNames)';
}


}

/// @nodoc
abstract mixin class _$SaveCopyWith<$Res> implements $ProgramsEventCopyWith<$Res> {
  factory _$SaveCopyWith(_Save value, $Res Function(_Save) _then) = __$SaveCopyWithImpl;
@useResult
$Res call({
 TimerProgram program, Map<String, String> deviceNames
});




}
/// @nodoc
class __$SaveCopyWithImpl<$Res>
    implements _$SaveCopyWith<$Res> {
  __$SaveCopyWithImpl(this._self, this._then);

  final _Save _self;
  final $Res Function(_Save) _then;

/// Create a copy of ProgramsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? program = null,Object? deviceNames = null,}) {
  return _then(_Save(
null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as TimerProgram,deviceNames: null == deviceNames ? _self._deviceNames : deviceNames // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc


class _Delete with DiagnosticableTreeMixin implements ProgramsEvent {
  const _Delete(this.program);
  

 final  TimerProgram program;

/// Create a copy of ProgramsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteCopyWith<_Delete> get copyWith => __$DeleteCopyWithImpl<_Delete>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsEvent.delete'))
    ..add(DiagnosticsProperty('program', program));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Delete&&(identical(other.program, program) || other.program == program));
}


@override
int get hashCode => Object.hash(runtimeType,program);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsEvent.delete(program: $program)';
}


}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res> implements $ProgramsEventCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) = __$DeleteCopyWithImpl;
@useResult
$Res call({
 TimerProgram program
});




}
/// @nodoc
class __$DeleteCopyWithImpl<$Res>
    implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

/// Create a copy of ProgramsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? program = null,}) {
  return _then(_Delete(
null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as TimerProgram,
  ));
}


}

/// @nodoc


class _SetEnabled with DiagnosticableTreeMixin implements ProgramsEvent {
  const _SetEnabled(this.program, this.enabled);
  

 final  TimerProgram program;
 final  bool enabled;

/// Create a copy of ProgramsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetEnabledCopyWith<_SetEnabled> get copyWith => __$SetEnabledCopyWithImpl<_SetEnabled>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsEvent.setEnabled'))
    ..add(DiagnosticsProperty('program', program))..add(DiagnosticsProperty('enabled', enabled));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetEnabled&&(identical(other.program, program) || other.program == program)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,program,enabled);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsEvent.setEnabled(program: $program, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$SetEnabledCopyWith<$Res> implements $ProgramsEventCopyWith<$Res> {
  factory _$SetEnabledCopyWith(_SetEnabled value, $Res Function(_SetEnabled) _then) = __$SetEnabledCopyWithImpl;
@useResult
$Res call({
 TimerProgram program, bool enabled
});




}
/// @nodoc
class __$SetEnabledCopyWithImpl<$Res>
    implements _$SetEnabledCopyWith<$Res> {
  __$SetEnabledCopyWithImpl(this._self, this._then);

  final _SetEnabled _self;
  final $Res Function(_SetEnabled) _then;

/// Create a copy of ProgramsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? program = null,Object? enabled = null,}) {
  return _then(_SetEnabled(
null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as TimerProgram,null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ProgramsState implements DiagnosticableTreeMixin {

 List<TimerProgram> get programs;
/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgramsStateCopyWith<ProgramsState> get copyWith => _$ProgramsStateCopyWithImpl<ProgramsState>(this as ProgramsState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsState'))
    ..add(DiagnosticsProperty('programs', programs));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgramsState&&const DeepCollectionEquality().equals(other.programs, programs));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(programs));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsState(programs: $programs)';
}


}

/// @nodoc
abstract mixin class $ProgramsStateCopyWith<$Res>  {
  factory $ProgramsStateCopyWith(ProgramsState value, $Res Function(ProgramsState) _then) = _$ProgramsStateCopyWithImpl;
@useResult
$Res call({
 List<TimerProgram> programs
});




}
/// @nodoc
class _$ProgramsStateCopyWithImpl<$Res>
    implements $ProgramsStateCopyWith<$Res> {
  _$ProgramsStateCopyWithImpl(this._self, this._then);

  final ProgramsState _self;
  final $Res Function(ProgramsState) _then;

/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? programs = null,}) {
  return _then(_self.copyWith(
programs: null == programs ? _self.programs : programs // ignore: cast_nullable_to_non_nullable
as List<TimerProgram>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgramsState].
extension ProgramsStatePatterns on ProgramsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( Loaded value)?  loaded,TResult Function( Saved value)?  saved,TResult Function( ErrorMessage value)?  errorMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Saved() when saved != null:
return saved(_that);case ErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( Loaded value)  loaded,required TResult Function( Saved value)  saved,required TResult Function( ErrorMessage value)  errorMessage,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case Saved():
return saved(_that);case ErrorMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( Loaded value)?  loaded,TResult? Function( Saved value)?  saved,TResult? Function( ErrorMessage value)?  errorMessage,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Saved() when saved != null:
return saved(_that);case ErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<TimerProgram> programs)?  initial,TResult Function( List<TimerProgram> programs)?  loading,TResult Function( List<TimerProgram> programs)?  loaded,TResult Function( List<TimerProgram> programs)?  saved,TResult Function( List<TimerProgram> programs,  String error)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.programs);case Loading() when loading != null:
return loading(_that.programs);case Loaded() when loaded != null:
return loaded(_that.programs);case Saved() when saved != null:
return saved(_that.programs);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.programs,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<TimerProgram> programs)  initial,required TResult Function( List<TimerProgram> programs)  loading,required TResult Function( List<TimerProgram> programs)  loaded,required TResult Function( List<TimerProgram> programs)  saved,required TResult Function( List<TimerProgram> programs,  String error)  errorMessage,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.programs);case Loading():
return loading(_that.programs);case Loaded():
return loaded(_that.programs);case Saved():
return saved(_that.programs);case ErrorMessage():
return errorMessage(_that.programs,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<TimerProgram> programs)?  initial,TResult? Function( List<TimerProgram> programs)?  loading,TResult? Function( List<TimerProgram> programs)?  loaded,TResult? Function( List<TimerProgram> programs)?  saved,TResult? Function( List<TimerProgram> programs,  String error)?  errorMessage,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.programs);case Loading() when loading != null:
return loading(_that.programs);case Loaded() when loaded != null:
return loaded(_that.programs);case Saved() when saved != null:
return saved(_that.programs);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.programs,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Initial with DiagnosticableTreeMixin implements ProgramsState {
  const Initial(final  List<TimerProgram> programs): _programs = programs;
  

 final  List<TimerProgram> _programs;
@override List<TimerProgram> get programs {
  if (_programs is EqualUnmodifiableListView) return _programs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_programs);
}


/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsState.initial'))
    ..add(DiagnosticsProperty('programs', programs));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial&&const DeepCollectionEquality().equals(other._programs, _programs));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_programs));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsState.initial(programs: $programs)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $ProgramsStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 List<TimerProgram> programs
});




}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? programs = null,}) {
  return _then(Initial(
null == programs ? _self._programs : programs // ignore: cast_nullable_to_non_nullable
as List<TimerProgram>,
  ));
}


}

/// @nodoc


class Loading with DiagnosticableTreeMixin implements ProgramsState {
  const Loading(final  List<TimerProgram> programs): _programs = programs;
  

 final  List<TimerProgram> _programs;
@override List<TimerProgram> get programs {
  if (_programs is EqualUnmodifiableListView) return _programs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_programs);
}


/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingCopyWith<Loading> get copyWith => _$LoadingCopyWithImpl<Loading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsState.loading'))
    ..add(DiagnosticsProperty('programs', programs));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading&&const DeepCollectionEquality().equals(other._programs, _programs));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_programs));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsState.loading(programs: $programs)';
}


}

/// @nodoc
abstract mixin class $LoadingCopyWith<$Res> implements $ProgramsStateCopyWith<$Res> {
  factory $LoadingCopyWith(Loading value, $Res Function(Loading) _then) = _$LoadingCopyWithImpl;
@override @useResult
$Res call({
 List<TimerProgram> programs
});




}
/// @nodoc
class _$LoadingCopyWithImpl<$Res>
    implements $LoadingCopyWith<$Res> {
  _$LoadingCopyWithImpl(this._self, this._then);

  final Loading _self;
  final $Res Function(Loading) _then;

/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? programs = null,}) {
  return _then(Loading(
null == programs ? _self._programs : programs // ignore: cast_nullable_to_non_nullable
as List<TimerProgram>,
  ));
}


}

/// @nodoc


class Loaded with DiagnosticableTreeMixin implements ProgramsState {
  const Loaded(final  List<TimerProgram> programs): _programs = programs;
  

 final  List<TimerProgram> _programs;
@override List<TimerProgram> get programs {
  if (_programs is EqualUnmodifiableListView) return _programs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_programs);
}


/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsState.loaded'))
    ..add(DiagnosticsProperty('programs', programs));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&const DeepCollectionEquality().equals(other._programs, _programs));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_programs));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsState.loaded(programs: $programs)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $ProgramsStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@override @useResult
$Res call({
 List<TimerProgram> programs
});




}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? programs = null,}) {
  return _then(Loaded(
null == programs ? _self._programs : programs // ignore: cast_nullable_to_non_nullable
as List<TimerProgram>,
  ));
}


}

/// @nodoc


class Saved with DiagnosticableTreeMixin implements ProgramsState {
  const Saved(final  List<TimerProgram> programs): _programs = programs;
  

 final  List<TimerProgram> _programs;
@override List<TimerProgram> get programs {
  if (_programs is EqualUnmodifiableListView) return _programs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_programs);
}


/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedCopyWith<Saved> get copyWith => _$SavedCopyWithImpl<Saved>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsState.saved'))
    ..add(DiagnosticsProperty('programs', programs));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Saved&&const DeepCollectionEquality().equals(other._programs, _programs));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_programs));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsState.saved(programs: $programs)';
}


}

/// @nodoc
abstract mixin class $SavedCopyWith<$Res> implements $ProgramsStateCopyWith<$Res> {
  factory $SavedCopyWith(Saved value, $Res Function(Saved) _then) = _$SavedCopyWithImpl;
@override @useResult
$Res call({
 List<TimerProgram> programs
});




}
/// @nodoc
class _$SavedCopyWithImpl<$Res>
    implements $SavedCopyWith<$Res> {
  _$SavedCopyWithImpl(this._self, this._then);

  final Saved _self;
  final $Res Function(Saved) _then;

/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? programs = null,}) {
  return _then(Saved(
null == programs ? _self._programs : programs // ignore: cast_nullable_to_non_nullable
as List<TimerProgram>,
  ));
}


}

/// @nodoc


class ErrorMessage with DiagnosticableTreeMixin implements ProgramsState {
  const ErrorMessage(final  List<TimerProgram> programs, this.error): _programs = programs;
  

 final  List<TimerProgram> _programs;
@override List<TimerProgram> get programs {
  if (_programs is EqualUnmodifiableListView) return _programs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_programs);
}

 final  String error;

/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorMessageCopyWith<ErrorMessage> get copyWith => _$ErrorMessageCopyWithImpl<ErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProgramsState.errorMessage'))
    ..add(DiagnosticsProperty('programs', programs))..add(DiagnosticsProperty('error', error));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorMessage&&const DeepCollectionEquality().equals(other._programs, _programs)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_programs),error);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProgramsState.errorMessage(programs: $programs, error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorMessageCopyWith<$Res> implements $ProgramsStateCopyWith<$Res> {
  factory $ErrorMessageCopyWith(ErrorMessage value, $Res Function(ErrorMessage) _then) = _$ErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 List<TimerProgram> programs, String error
});




}
/// @nodoc
class _$ErrorMessageCopyWithImpl<$Res>
    implements $ErrorMessageCopyWith<$Res> {
  _$ErrorMessageCopyWithImpl(this._self, this._then);

  final ErrorMessage _self;
  final $Res Function(ErrorMessage) _then;

/// Create a copy of ProgramsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? programs = null,Object? error = null,}) {
  return _then(ErrorMessage(
null == programs ? _self._programs : programs // ignore: cast_nullable_to_non_nullable
as List<TimerProgram>,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
