// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timers_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimersEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersEvent()';
}


}

/// @nodoc
class $TimersEventCopyWith<$Res>  {
$TimersEventCopyWith(TimersEvent _, $Res Function(TimersEvent) __);
}


/// Adds pattern-matching-related methods to [TimersEvent].
extension TimersEventPatterns on TimersEvent {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function( TimerRule rule,  String? deviceName)?  save,TResult Function( TimerRule rule)?  delete,TResult Function( TimerRule rule,  bool enabled)?  setEnabled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.rule,_that.deviceName);case _Delete() when delete != null:
return delete(_that.rule);case _SetEnabled() when setEnabled != null:
return setEnabled(_that.rule,_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function( TimerRule rule,  String? deviceName)  save,required TResult Function( TimerRule rule)  delete,required TResult Function( TimerRule rule,  bool enabled)  setEnabled,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _Save():
return save(_that.rule,_that.deviceName);case _Delete():
return delete(_that.rule);case _SetEnabled():
return setEnabled(_that.rule,_that.enabled);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function( TimerRule rule,  String? deviceName)?  save,TResult? Function( TimerRule rule)?  delete,TResult? Function( TimerRule rule,  bool enabled)?  setEnabled,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.rule,_that.deviceName);case _Delete() when delete != null:
return delete(_that.rule);case _SetEnabled() when setEnabled != null:
return setEnabled(_that.rule,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements TimersEvent {
  const _Init();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersEvent.init'))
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
  return 'TimersEvent.init()';
}


}




/// @nodoc


class _Save with DiagnosticableTreeMixin implements TimersEvent {
  const _Save(this.rule, {this.deviceName});
  

 final  TimerRule rule;
 final  String? deviceName;

/// Create a copy of TimersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveCopyWith<_Save> get copyWith => __$SaveCopyWithImpl<_Save>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersEvent.save'))
    ..add(DiagnosticsProperty('rule', rule))..add(DiagnosticsProperty('deviceName', deviceName));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Save&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName));
}


@override
int get hashCode => Object.hash(runtimeType,rule,deviceName);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersEvent.save(rule: $rule, deviceName: $deviceName)';
}


}

/// @nodoc
abstract mixin class _$SaveCopyWith<$Res> implements $TimersEventCopyWith<$Res> {
  factory _$SaveCopyWith(_Save value, $Res Function(_Save) _then) = __$SaveCopyWithImpl;
@useResult
$Res call({
 TimerRule rule, String? deviceName
});




}
/// @nodoc
class __$SaveCopyWithImpl<$Res>
    implements _$SaveCopyWith<$Res> {
  __$SaveCopyWithImpl(this._self, this._then);

  final _Save _self;
  final $Res Function(_Save) _then;

/// Create a copy of TimersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rule = null,Object? deviceName = freezed,}) {
  return _then(_Save(
null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as TimerRule,deviceName: freezed == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _Delete with DiagnosticableTreeMixin implements TimersEvent {
  const _Delete(this.rule);
  

 final  TimerRule rule;

/// Create a copy of TimersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteCopyWith<_Delete> get copyWith => __$DeleteCopyWithImpl<_Delete>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersEvent.delete'))
    ..add(DiagnosticsProperty('rule', rule));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Delete&&(identical(other.rule, rule) || other.rule == rule));
}


@override
int get hashCode => Object.hash(runtimeType,rule);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersEvent.delete(rule: $rule)';
}


}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res> implements $TimersEventCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) = __$DeleteCopyWithImpl;
@useResult
$Res call({
 TimerRule rule
});




}
/// @nodoc
class __$DeleteCopyWithImpl<$Res>
    implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

/// Create a copy of TimersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rule = null,}) {
  return _then(_Delete(
null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as TimerRule,
  ));
}


}

/// @nodoc


class _SetEnabled with DiagnosticableTreeMixin implements TimersEvent {
  const _SetEnabled(this.rule, this.enabled);
  

 final  TimerRule rule;
 final  bool enabled;

/// Create a copy of TimersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetEnabledCopyWith<_SetEnabled> get copyWith => __$SetEnabledCopyWithImpl<_SetEnabled>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersEvent.setEnabled'))
    ..add(DiagnosticsProperty('rule', rule))..add(DiagnosticsProperty('enabled', enabled));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetEnabled&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,rule,enabled);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersEvent.setEnabled(rule: $rule, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$SetEnabledCopyWith<$Res> implements $TimersEventCopyWith<$Res> {
  factory _$SetEnabledCopyWith(_SetEnabled value, $Res Function(_SetEnabled) _then) = __$SetEnabledCopyWithImpl;
@useResult
$Res call({
 TimerRule rule, bool enabled
});




}
/// @nodoc
class __$SetEnabledCopyWithImpl<$Res>
    implements _$SetEnabledCopyWith<$Res> {
  __$SetEnabledCopyWithImpl(this._self, this._then);

  final _SetEnabled _self;
  final $Res Function(_SetEnabled) _then;

/// Create a copy of TimersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rule = null,Object? enabled = null,}) {
  return _then(_SetEnabled(
null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as TimerRule,null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$TimersState implements DiagnosticableTreeMixin {

 List<TimerRule> get timers;
/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimersStateCopyWith<TimersState> get copyWith => _$TimersStateCopyWithImpl<TimersState>(this as TimersState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersState'))
    ..add(DiagnosticsProperty('timers', timers));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimersState&&const DeepCollectionEquality().equals(other.timers, timers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(timers));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersState(timers: $timers)';
}


}

/// @nodoc
abstract mixin class $TimersStateCopyWith<$Res>  {
  factory $TimersStateCopyWith(TimersState value, $Res Function(TimersState) _then) = _$TimersStateCopyWithImpl;
@useResult
$Res call({
 List<TimerRule> timers
});




}
/// @nodoc
class _$TimersStateCopyWithImpl<$Res>
    implements $TimersStateCopyWith<$Res> {
  _$TimersStateCopyWithImpl(this._self, this._then);

  final TimersState _self;
  final $Res Function(TimersState) _then;

/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? timers = null,}) {
  return _then(_self.copyWith(
timers: null == timers ? _self.timers : timers // ignore: cast_nullable_to_non_nullable
as List<TimerRule>,
  ));
}

}


/// Adds pattern-matching-related methods to [TimersState].
extension TimersStatePatterns on TimersState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<TimerRule> timers)?  initial,TResult Function( List<TimerRule> timers)?  loading,TResult Function( List<TimerRule> timers)?  loaded,TResult Function( List<TimerRule> timers)?  saved,TResult Function( List<TimerRule> timers,  String error)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.timers);case Loading() when loading != null:
return loading(_that.timers);case Loaded() when loaded != null:
return loaded(_that.timers);case Saved() when saved != null:
return saved(_that.timers);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.timers,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<TimerRule> timers)  initial,required TResult Function( List<TimerRule> timers)  loading,required TResult Function( List<TimerRule> timers)  loaded,required TResult Function( List<TimerRule> timers)  saved,required TResult Function( List<TimerRule> timers,  String error)  errorMessage,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.timers);case Loading():
return loading(_that.timers);case Loaded():
return loaded(_that.timers);case Saved():
return saved(_that.timers);case ErrorMessage():
return errorMessage(_that.timers,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<TimerRule> timers)?  initial,TResult? Function( List<TimerRule> timers)?  loading,TResult? Function( List<TimerRule> timers)?  loaded,TResult? Function( List<TimerRule> timers)?  saved,TResult? Function( List<TimerRule> timers,  String error)?  errorMessage,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.timers);case Loading() when loading != null:
return loading(_that.timers);case Loaded() when loaded != null:
return loaded(_that.timers);case Saved() when saved != null:
return saved(_that.timers);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.timers,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Initial with DiagnosticableTreeMixin implements TimersState {
  const Initial(final  List<TimerRule> timers): _timers = timers;
  

 final  List<TimerRule> _timers;
@override List<TimerRule> get timers {
  if (_timers is EqualUnmodifiableListView) return _timers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timers);
}


/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersState.initial'))
    ..add(DiagnosticsProperty('timers', timers));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial&&const DeepCollectionEquality().equals(other._timers, _timers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_timers));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersState.initial(timers: $timers)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $TimersStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 List<TimerRule> timers
});




}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timers = null,}) {
  return _then(Initial(
null == timers ? _self._timers : timers // ignore: cast_nullable_to_non_nullable
as List<TimerRule>,
  ));
}


}

/// @nodoc


class Loading with DiagnosticableTreeMixin implements TimersState {
  const Loading(final  List<TimerRule> timers): _timers = timers;
  

 final  List<TimerRule> _timers;
@override List<TimerRule> get timers {
  if (_timers is EqualUnmodifiableListView) return _timers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timers);
}


/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingCopyWith<Loading> get copyWith => _$LoadingCopyWithImpl<Loading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersState.loading'))
    ..add(DiagnosticsProperty('timers', timers));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading&&const DeepCollectionEquality().equals(other._timers, _timers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_timers));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersState.loading(timers: $timers)';
}


}

/// @nodoc
abstract mixin class $LoadingCopyWith<$Res> implements $TimersStateCopyWith<$Res> {
  factory $LoadingCopyWith(Loading value, $Res Function(Loading) _then) = _$LoadingCopyWithImpl;
@override @useResult
$Res call({
 List<TimerRule> timers
});




}
/// @nodoc
class _$LoadingCopyWithImpl<$Res>
    implements $LoadingCopyWith<$Res> {
  _$LoadingCopyWithImpl(this._self, this._then);

  final Loading _self;
  final $Res Function(Loading) _then;

/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timers = null,}) {
  return _then(Loading(
null == timers ? _self._timers : timers // ignore: cast_nullable_to_non_nullable
as List<TimerRule>,
  ));
}


}

/// @nodoc


class Loaded with DiagnosticableTreeMixin implements TimersState {
  const Loaded(final  List<TimerRule> timers): _timers = timers;
  

 final  List<TimerRule> _timers;
@override List<TimerRule> get timers {
  if (_timers is EqualUnmodifiableListView) return _timers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timers);
}


/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersState.loaded'))
    ..add(DiagnosticsProperty('timers', timers));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&const DeepCollectionEquality().equals(other._timers, _timers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_timers));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersState.loaded(timers: $timers)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $TimersStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@override @useResult
$Res call({
 List<TimerRule> timers
});




}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timers = null,}) {
  return _then(Loaded(
null == timers ? _self._timers : timers // ignore: cast_nullable_to_non_nullable
as List<TimerRule>,
  ));
}


}

/// @nodoc


class Saved with DiagnosticableTreeMixin implements TimersState {
  const Saved(final  List<TimerRule> timers): _timers = timers;
  

 final  List<TimerRule> _timers;
@override List<TimerRule> get timers {
  if (_timers is EqualUnmodifiableListView) return _timers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timers);
}


/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedCopyWith<Saved> get copyWith => _$SavedCopyWithImpl<Saved>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersState.saved'))
    ..add(DiagnosticsProperty('timers', timers));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Saved&&const DeepCollectionEquality().equals(other._timers, _timers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_timers));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersState.saved(timers: $timers)';
}


}

/// @nodoc
abstract mixin class $SavedCopyWith<$Res> implements $TimersStateCopyWith<$Res> {
  factory $SavedCopyWith(Saved value, $Res Function(Saved) _then) = _$SavedCopyWithImpl;
@override @useResult
$Res call({
 List<TimerRule> timers
});




}
/// @nodoc
class _$SavedCopyWithImpl<$Res>
    implements $SavedCopyWith<$Res> {
  _$SavedCopyWithImpl(this._self, this._then);

  final Saved _self;
  final $Res Function(Saved) _then;

/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timers = null,}) {
  return _then(Saved(
null == timers ? _self._timers : timers // ignore: cast_nullable_to_non_nullable
as List<TimerRule>,
  ));
}


}

/// @nodoc


class ErrorMessage with DiagnosticableTreeMixin implements TimersState {
  const ErrorMessage(final  List<TimerRule> timers, this.error): _timers = timers;
  

 final  List<TimerRule> _timers;
@override List<TimerRule> get timers {
  if (_timers is EqualUnmodifiableListView) return _timers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timers);
}

 final  String error;

/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorMessageCopyWith<ErrorMessage> get copyWith => _$ErrorMessageCopyWithImpl<ErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'TimersState.errorMessage'))
    ..add(DiagnosticsProperty('timers', timers))..add(DiagnosticsProperty('error', error));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorMessage&&const DeepCollectionEquality().equals(other._timers, _timers)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_timers),error);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'TimersState.errorMessage(timers: $timers, error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorMessageCopyWith<$Res> implements $TimersStateCopyWith<$Res> {
  factory $ErrorMessageCopyWith(ErrorMessage value, $Res Function(ErrorMessage) _then) = _$ErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 List<TimerRule> timers, String error
});




}
/// @nodoc
class _$ErrorMessageCopyWithImpl<$Res>
    implements $ErrorMessageCopyWith<$Res> {
  _$ErrorMessageCopyWithImpl(this._self, this._then);

  final ErrorMessage _self;
  final $Res Function(ErrorMessage) _then;

/// Create a copy of TimersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timers = null,Object? error = null,}) {
  return _then(ErrorMessage(
null == timers ? _self._timers : timers // ignore: cast_nullable_to_non_nullable
as List<TimerRule>,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
