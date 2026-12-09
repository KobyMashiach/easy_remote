// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'boiler_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BoilerEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoilerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerEvent()';
}


}

/// @nodoc
class $BoilerEventCopyWith<$Res>  {
$BoilerEventCopyWith(BoilerEvent _, $Res Function(BoilerEvent) __);
}


/// Adds pattern-matching-related methods to [BoilerEvent].
extension BoilerEventPatterns on BoilerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _StartPreset value)?  startPreset,TResult Function( _Stop value)?  stop,TResult Function( _LoadHistory value)?  loadHistory,TResult Function( _TurnedOff value)?  turnedOff,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _StartPreset() when startPreset != null:
return startPreset(_that);case _Stop() when stop != null:
return stop(_that);case _LoadHistory() when loadHistory != null:
return loadHistory(_that);case _TurnedOff() when turnedOff != null:
return turnedOff(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _StartPreset value)  startPreset,required TResult Function( _Stop value)  stop,required TResult Function( _LoadHistory value)  loadHistory,required TResult Function( _TurnedOff value)  turnedOff,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _StartPreset():
return startPreset(_that);case _Stop():
return stop(_that);case _LoadHistory():
return loadHistory(_that);case _TurnedOff():
return turnedOff(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _StartPreset value)?  startPreset,TResult? Function( _Stop value)?  stop,TResult? Function( _LoadHistory value)?  loadHistory,TResult? Function( _TurnedOff value)?  turnedOff,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _StartPreset() when startPreset != null:
return startPreset(_that);case _Stop() when stop != null:
return stop(_that);case _LoadHistory() when loadHistory != null:
return loadHistory(_that);case _TurnedOff() when turnedOff != null:
return turnedOff(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function( int minutes)?  startPreset,TResult Function()?  stop,TResult Function()?  loadHistory,TResult Function()?  turnedOff,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _StartPreset() when startPreset != null:
return startPreset(_that.minutes);case _Stop() when stop != null:
return stop();case _LoadHistory() when loadHistory != null:
return loadHistory();case _TurnedOff() when turnedOff != null:
return turnedOff();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function( int minutes)  startPreset,required TResult Function()  stop,required TResult Function()  loadHistory,required TResult Function()  turnedOff,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _StartPreset():
return startPreset(_that.minutes);case _Stop():
return stop();case _LoadHistory():
return loadHistory();case _TurnedOff():
return turnedOff();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function( int minutes)?  startPreset,TResult? Function()?  stop,TResult? Function()?  loadHistory,TResult? Function()?  turnedOff,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _StartPreset() when startPreset != null:
return startPreset(_that.minutes);case _Stop() when stop != null:
return stop();case _LoadHistory() when loadHistory != null:
return loadHistory();case _TurnedOff() when turnedOff != null:
return turnedOff();case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements BoilerEvent {
  const _Init();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerEvent.init'))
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
  return 'BoilerEvent.init()';
}


}




/// @nodoc


class _StartPreset with DiagnosticableTreeMixin implements BoilerEvent {
  const _StartPreset(this.minutes);
  

 final  int minutes;

/// Create a copy of BoilerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartPresetCopyWith<_StartPreset> get copyWith => __$StartPresetCopyWithImpl<_StartPreset>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerEvent.startPreset'))
    ..add(DiagnosticsProperty('minutes', minutes));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartPreset&&(identical(other.minutes, minutes) || other.minutes == minutes));
}


@override
int get hashCode => Object.hash(runtimeType,minutes);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerEvent.startPreset(minutes: $minutes)';
}


}

/// @nodoc
abstract mixin class _$StartPresetCopyWith<$Res> implements $BoilerEventCopyWith<$Res> {
  factory _$StartPresetCopyWith(_StartPreset value, $Res Function(_StartPreset) _then) = __$StartPresetCopyWithImpl;
@useResult
$Res call({
 int minutes
});




}
/// @nodoc
class __$StartPresetCopyWithImpl<$Res>
    implements _$StartPresetCopyWith<$Res> {
  __$StartPresetCopyWithImpl(this._self, this._then);

  final _StartPreset _self;
  final $Res Function(_StartPreset) _then;

/// Create a copy of BoilerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? minutes = null,}) {
  return _then(_StartPreset(
null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Stop with DiagnosticableTreeMixin implements BoilerEvent {
  const _Stop();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerEvent.stop'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Stop);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerEvent.stop()';
}


}




/// @nodoc


class _LoadHistory with DiagnosticableTreeMixin implements BoilerEvent {
  const _LoadHistory();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerEvent.loadHistory'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadHistory);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerEvent.loadHistory()';
}


}




/// @nodoc


class _TurnedOff with DiagnosticableTreeMixin implements BoilerEvent {
  const _TurnedOff();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerEvent.turnedOff'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TurnedOff);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerEvent.turnedOff()';
}


}




/// @nodoc
mixin _$BoilerState implements DiagnosticableTreeMixin {

 AutoOffState? get timer; List<StatePeriod> get history;
/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoilerStateCopyWith<BoilerState> get copyWith => _$BoilerStateCopyWithImpl<BoilerState>(this as BoilerState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerState'))
    ..add(DiagnosticsProperty('timer', timer))..add(DiagnosticsProperty('history', history));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BoilerState&&(identical(other.timer, timer) || other.timer == timer)&&const DeepCollectionEquality().equals(other.history, history));
}


@override
int get hashCode => Object.hash(runtimeType,timer,const DeepCollectionEquality().hash(history));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerState(timer: $timer, history: $history)';
}


}

/// @nodoc
abstract mixin class $BoilerStateCopyWith<$Res>  {
  factory $BoilerStateCopyWith(BoilerState value, $Res Function(BoilerState) _then) = _$BoilerStateCopyWithImpl;
@useResult
$Res call({
 AutoOffState? timer, List<StatePeriod> history
});




}
/// @nodoc
class _$BoilerStateCopyWithImpl<$Res>
    implements $BoilerStateCopyWith<$Res> {
  _$BoilerStateCopyWithImpl(this._self, this._then);

  final BoilerState _self;
  final $Res Function(BoilerState) _then;

/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? timer = freezed,Object? history = null,}) {
  return _then(_self.copyWith(
timer: freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as AutoOffState?,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<StatePeriod>,
  ));
}

}


/// Adds pattern-matching-related methods to [BoilerState].
extension BoilerStatePatterns on BoilerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( Loaded value)?  loaded,TResult Function( ErrorMessage value)?  errorMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( Loaded value)  loaded,required TResult Function( ErrorMessage value)  errorMessage,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( Loaded value)?  loaded,TResult? Function( ErrorMessage value)?  errorMessage,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AutoOffState? timer,  List<StatePeriod> history)?  initial,TResult Function( AutoOffState? timer,  List<StatePeriod> history)?  loading,TResult Function( AutoOffState? timer,  List<StatePeriod> history)?  loaded,TResult Function( AutoOffState? timer,  List<StatePeriod> history,  String error)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.timer,_that.history);case Loading() when loading != null:
return loading(_that.timer,_that.history);case Loaded() when loaded != null:
return loaded(_that.timer,_that.history);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.timer,_that.history,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AutoOffState? timer,  List<StatePeriod> history)  initial,required TResult Function( AutoOffState? timer,  List<StatePeriod> history)  loading,required TResult Function( AutoOffState? timer,  List<StatePeriod> history)  loaded,required TResult Function( AutoOffState? timer,  List<StatePeriod> history,  String error)  errorMessage,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.timer,_that.history);case Loading():
return loading(_that.timer,_that.history);case Loaded():
return loaded(_that.timer,_that.history);case ErrorMessage():
return errorMessage(_that.timer,_that.history,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AutoOffState? timer,  List<StatePeriod> history)?  initial,TResult? Function( AutoOffState? timer,  List<StatePeriod> history)?  loading,TResult? Function( AutoOffState? timer,  List<StatePeriod> history)?  loaded,TResult? Function( AutoOffState? timer,  List<StatePeriod> history,  String error)?  errorMessage,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.timer,_that.history);case Loading() when loading != null:
return loading(_that.timer,_that.history);case Loaded() when loaded != null:
return loaded(_that.timer,_that.history);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.timer,_that.history,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Initial with DiagnosticableTreeMixin implements BoilerState {
  const Initial(this.timer, final  List<StatePeriod> history): _history = history;
  

@override final  AutoOffState? timer;
 final  List<StatePeriod> _history;
@override List<StatePeriod> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerState.initial'))
    ..add(DiagnosticsProperty('timer', timer))..add(DiagnosticsProperty('history', history));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial&&(identical(other.timer, timer) || other.timer == timer)&&const DeepCollectionEquality().equals(other._history, _history));
}


@override
int get hashCode => Object.hash(runtimeType,timer,const DeepCollectionEquality().hash(_history));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerState.initial(timer: $timer, history: $history)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $BoilerStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 AutoOffState? timer, List<StatePeriod> history
});




}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timer = freezed,Object? history = null,}) {
  return _then(Initial(
freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as AutoOffState?,null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<StatePeriod>,
  ));
}


}

/// @nodoc


class Loading with DiagnosticableTreeMixin implements BoilerState {
  const Loading(this.timer, final  List<StatePeriod> history): _history = history;
  

@override final  AutoOffState? timer;
 final  List<StatePeriod> _history;
@override List<StatePeriod> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingCopyWith<Loading> get copyWith => _$LoadingCopyWithImpl<Loading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerState.loading'))
    ..add(DiagnosticsProperty('timer', timer))..add(DiagnosticsProperty('history', history));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading&&(identical(other.timer, timer) || other.timer == timer)&&const DeepCollectionEquality().equals(other._history, _history));
}


@override
int get hashCode => Object.hash(runtimeType,timer,const DeepCollectionEquality().hash(_history));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerState.loading(timer: $timer, history: $history)';
}


}

/// @nodoc
abstract mixin class $LoadingCopyWith<$Res> implements $BoilerStateCopyWith<$Res> {
  factory $LoadingCopyWith(Loading value, $Res Function(Loading) _then) = _$LoadingCopyWithImpl;
@override @useResult
$Res call({
 AutoOffState? timer, List<StatePeriod> history
});




}
/// @nodoc
class _$LoadingCopyWithImpl<$Res>
    implements $LoadingCopyWith<$Res> {
  _$LoadingCopyWithImpl(this._self, this._then);

  final Loading _self;
  final $Res Function(Loading) _then;

/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timer = freezed,Object? history = null,}) {
  return _then(Loading(
freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as AutoOffState?,null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<StatePeriod>,
  ));
}


}

/// @nodoc


class Loaded with DiagnosticableTreeMixin implements BoilerState {
  const Loaded(this.timer, final  List<StatePeriod> history): _history = history;
  

@override final  AutoOffState? timer;
 final  List<StatePeriod> _history;
@override List<StatePeriod> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerState.loaded'))
    ..add(DiagnosticsProperty('timer', timer))..add(DiagnosticsProperty('history', history));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&(identical(other.timer, timer) || other.timer == timer)&&const DeepCollectionEquality().equals(other._history, _history));
}


@override
int get hashCode => Object.hash(runtimeType,timer,const DeepCollectionEquality().hash(_history));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerState.loaded(timer: $timer, history: $history)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $BoilerStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@override @useResult
$Res call({
 AutoOffState? timer, List<StatePeriod> history
});




}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timer = freezed,Object? history = null,}) {
  return _then(Loaded(
freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as AutoOffState?,null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<StatePeriod>,
  ));
}


}

/// @nodoc


class ErrorMessage with DiagnosticableTreeMixin implements BoilerState {
  const ErrorMessage(this.timer, final  List<StatePeriod> history, this.error): _history = history;
  

@override final  AutoOffState? timer;
 final  List<StatePeriod> _history;
@override List<StatePeriod> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

 final  String error;

/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorMessageCopyWith<ErrorMessage> get copyWith => _$ErrorMessageCopyWithImpl<ErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'BoilerState.errorMessage'))
    ..add(DiagnosticsProperty('timer', timer))..add(DiagnosticsProperty('history', history))..add(DiagnosticsProperty('error', error));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorMessage&&(identical(other.timer, timer) || other.timer == timer)&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,timer,const DeepCollectionEquality().hash(_history),error);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'BoilerState.errorMessage(timer: $timer, history: $history, error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorMessageCopyWith<$Res> implements $BoilerStateCopyWith<$Res> {
  factory $ErrorMessageCopyWith(ErrorMessage value, $Res Function(ErrorMessage) _then) = _$ErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 AutoOffState? timer, List<StatePeriod> history, String error
});




}
/// @nodoc
class _$ErrorMessageCopyWithImpl<$Res>
    implements $ErrorMessageCopyWith<$Res> {
  _$ErrorMessageCopyWithImpl(this._self, this._then);

  final ErrorMessage _self;
  final $Res Function(ErrorMessage) _then;

/// Create a copy of BoilerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timer = freezed,Object? history = null,Object? error = null,}) {
  return _then(ErrorMessage(
freezed == timer ? _self.timer : timer // ignore: cast_nullable_to_non_nullable
as AutoOffState?,null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<StatePeriod>,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
