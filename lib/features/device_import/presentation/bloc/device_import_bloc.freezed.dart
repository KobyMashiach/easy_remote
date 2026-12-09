// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_import_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceImportEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceImportEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportEvent()';
}


}

/// @nodoc
class $DeviceImportEventCopyWith<$Res>  {
$DeviceImportEventCopyWith(DeviceImportEvent _, $Res Function(DeviceImportEvent) __);
}


/// Adds pattern-matching-related methods to [DeviceImportEvent].
extension DeviceImportEventPatterns on DeviceImportEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _Submit value)?  submit,TResult Function( _ShareMatterCode value)?  shareMatterCode,TResult Function( _Cancel value)?  cancel,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Submit() when submit != null:
return submit(_that);case _ShareMatterCode() when shareMatterCode != null:
return shareMatterCode(_that);case _Cancel() when cancel != null:
return cancel(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _Submit value)  submit,required TResult Function( _ShareMatterCode value)  shareMatterCode,required TResult Function( _Cancel value)  cancel,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _Submit():
return submit(_that);case _ShareMatterCode():
return shareMatterCode(_that);case _Cancel():
return cancel(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _Submit value)?  submit,TResult? Function( _ShareMatterCode value)?  shareMatterCode,TResult? Function( _Cancel value)?  cancel,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Submit() when submit != null:
return submit(_that);case _ShareMatterCode() when shareMatterCode != null:
return shareMatterCode(_that);case _Cancel() when cancel != null:
return cancel(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function( Map<String, dynamic> data)?  submit,TResult Function( String code)?  shareMatterCode,TResult Function()?  cancel,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Submit() when submit != null:
return submit(_that.data);case _ShareMatterCode() when shareMatterCode != null:
return shareMatterCode(_that.code);case _Cancel() when cancel != null:
return cancel();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function( Map<String, dynamic> data)  submit,required TResult Function( String code)  shareMatterCode,required TResult Function()  cancel,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _Submit():
return submit(_that.data);case _ShareMatterCode():
return shareMatterCode(_that.code);case _Cancel():
return cancel();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function( Map<String, dynamic> data)?  submit,TResult? Function( String code)?  shareMatterCode,TResult? Function()?  cancel,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Submit() when submit != null:
return submit(_that.data);case _ShareMatterCode() when shareMatterCode != null:
return shareMatterCode(_that.code);case _Cancel() when cancel != null:
return cancel();case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements DeviceImportEvent {
  const _Init();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportEvent.init'))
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
  return 'DeviceImportEvent.init()';
}


}




/// @nodoc


class _Submit with DiagnosticableTreeMixin implements DeviceImportEvent {
  const _Submit(final  Map<String, dynamic> data): _data = data;
  

 final  Map<String, dynamic> _data;
 Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of DeviceImportEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitCopyWith<_Submit> get copyWith => __$SubmitCopyWithImpl<_Submit>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportEvent.submit'))
    ..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submit&&const DeepCollectionEquality().equals(other._data, _data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportEvent.submit(data: $data)';
}


}

/// @nodoc
abstract mixin class _$SubmitCopyWith<$Res> implements $DeviceImportEventCopyWith<$Res> {
  factory _$SubmitCopyWith(_Submit value, $Res Function(_Submit) _then) = __$SubmitCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> data
});




}
/// @nodoc
class __$SubmitCopyWithImpl<$Res>
    implements _$SubmitCopyWith<$Res> {
  __$SubmitCopyWithImpl(this._self, this._then);

  final _Submit _self;
  final $Res Function(_Submit) _then;

/// Create a copy of DeviceImportEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_Submit(
null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc


class _ShareMatterCode with DiagnosticableTreeMixin implements DeviceImportEvent {
  const _ShareMatterCode(this.code);
  

 final  String code;

/// Create a copy of DeviceImportEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShareMatterCodeCopyWith<_ShareMatterCode> get copyWith => __$ShareMatterCodeCopyWithImpl<_ShareMatterCode>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportEvent.shareMatterCode'))
    ..add(DiagnosticsProperty('code', code));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShareMatterCode&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,code);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportEvent.shareMatterCode(code: $code)';
}


}

/// @nodoc
abstract mixin class _$ShareMatterCodeCopyWith<$Res> implements $DeviceImportEventCopyWith<$Res> {
  factory _$ShareMatterCodeCopyWith(_ShareMatterCode value, $Res Function(_ShareMatterCode) _then) = __$ShareMatterCodeCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class __$ShareMatterCodeCopyWithImpl<$Res>
    implements _$ShareMatterCodeCopyWith<$Res> {
  __$ShareMatterCodeCopyWithImpl(this._self, this._then);

  final _ShareMatterCode _self;
  final $Res Function(_ShareMatterCode) _then;

/// Create a copy of DeviceImportEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(_ShareMatterCode(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Cancel with DiagnosticableTreeMixin implements DeviceImportEvent {
  const _Cancel();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportEvent.cancel'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cancel);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportEvent.cancel()';
}


}




/// @nodoc
mixin _$DeviceImportState implements DiagnosticableTreeMixin {

 ConfigFlowStep? get step;
/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceImportStateCopyWith<DeviceImportState> get copyWith => _$DeviceImportStateCopyWithImpl<DeviceImportState>(this as DeviceImportState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportState'))
    ..add(DiagnosticsProperty('step', step));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceImportState&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode => Object.hash(runtimeType,step);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportState(step: $step)';
}


}

/// @nodoc
abstract mixin class $DeviceImportStateCopyWith<$Res>  {
  factory $DeviceImportStateCopyWith(DeviceImportState value, $Res Function(DeviceImportState) _then) = _$DeviceImportStateCopyWithImpl;
@useResult
$Res call({
 ConfigFlowStep? step
});




}
/// @nodoc
class _$DeviceImportStateCopyWithImpl<$Res>
    implements $DeviceImportStateCopyWith<$Res> {
  _$DeviceImportStateCopyWithImpl(this._self, this._then);

  final DeviceImportState _self;
  final $Res Function(DeviceImportState) _then;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = freezed,}) {
  return _then(_self.copyWith(
step: freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ConfigFlowStep?,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceImportState].
extension DeviceImportStatePatterns on DeviceImportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( StepShown value)?  step,TResult Function( Detecting value)?  detecting,TResult Function( Done value)?  done,TResult Function( Aborted value)?  aborted,TResult Function( ErrorMessage value)?  errorMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case StepShown() when step != null:
return step(_that);case Detecting() when detecting != null:
return detecting(_that);case Done() when done != null:
return done(_that);case Aborted() when aborted != null:
return aborted(_that);case ErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( StepShown value)  step,required TResult Function( Detecting value)  detecting,required TResult Function( Done value)  done,required TResult Function( Aborted value)  aborted,required TResult Function( ErrorMessage value)  errorMessage,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case StepShown():
return step(_that);case Detecting():
return detecting(_that);case Done():
return done(_that);case Aborted():
return aborted(_that);case ErrorMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( StepShown value)?  step,TResult? Function( Detecting value)?  detecting,TResult? Function( Done value)?  done,TResult? Function( Aborted value)?  aborted,TResult? Function( ErrorMessage value)?  errorMessage,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case StepShown() when step != null:
return step(_that);case Detecting() when detecting != null:
return detecting(_that);case Done() when done != null:
return done(_that);case Aborted() when aborted != null:
return aborted(_that);case ErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ConfigFlowStep? step)?  initial,TResult Function( ConfigFlowStep? step)?  loading,TResult Function( ConfigFlowStep? step)?  step,TResult Function( ConfigFlowStep? step)?  detecting,TResult Function( ConfigFlowStep? step,  List<HaEntity> newDevices)?  done,TResult Function( ConfigFlowStep? step,  String reason)?  aborted,TResult Function( ConfigFlowStep? step,  String error)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.step);case Loading() when loading != null:
return loading(_that.step);case StepShown() when step != null:
return step(_that.step);case Detecting() when detecting != null:
return detecting(_that.step);case Done() when done != null:
return done(_that.step,_that.newDevices);case Aborted() when aborted != null:
return aborted(_that.step,_that.reason);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.step,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ConfigFlowStep? step)  initial,required TResult Function( ConfigFlowStep? step)  loading,required TResult Function( ConfigFlowStep? step)  step,required TResult Function( ConfigFlowStep? step)  detecting,required TResult Function( ConfigFlowStep? step,  List<HaEntity> newDevices)  done,required TResult Function( ConfigFlowStep? step,  String reason)  aborted,required TResult Function( ConfigFlowStep? step,  String error)  errorMessage,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.step);case Loading():
return loading(_that.step);case StepShown():
return step(_that.step);case Detecting():
return detecting(_that.step);case Done():
return done(_that.step,_that.newDevices);case Aborted():
return aborted(_that.step,_that.reason);case ErrorMessage():
return errorMessage(_that.step,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ConfigFlowStep? step)?  initial,TResult? Function( ConfigFlowStep? step)?  loading,TResult? Function( ConfigFlowStep? step)?  step,TResult? Function( ConfigFlowStep? step)?  detecting,TResult? Function( ConfigFlowStep? step,  List<HaEntity> newDevices)?  done,TResult? Function( ConfigFlowStep? step,  String reason)?  aborted,TResult? Function( ConfigFlowStep? step,  String error)?  errorMessage,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.step);case Loading() when loading != null:
return loading(_that.step);case StepShown() when step != null:
return step(_that.step);case Detecting() when detecting != null:
return detecting(_that.step);case Done() when done != null:
return done(_that.step,_that.newDevices);case Aborted() when aborted != null:
return aborted(_that.step,_that.reason);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.step,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Initial with DiagnosticableTreeMixin implements DeviceImportState {
  const Initial(this.step);
  

@override final  ConfigFlowStep? step;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportState.initial'))
    ..add(DiagnosticsProperty('step', step));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode => Object.hash(runtimeType,step);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportState.initial(step: $step)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $DeviceImportStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 ConfigFlowStep? step
});




}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = freezed,}) {
  return _then(Initial(
freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ConfigFlowStep?,
  ));
}


}

/// @nodoc


class Loading with DiagnosticableTreeMixin implements DeviceImportState {
  const Loading(this.step);
  

@override final  ConfigFlowStep? step;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingCopyWith<Loading> get copyWith => _$LoadingCopyWithImpl<Loading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportState.loading'))
    ..add(DiagnosticsProperty('step', step));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode => Object.hash(runtimeType,step);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportState.loading(step: $step)';
}


}

/// @nodoc
abstract mixin class $LoadingCopyWith<$Res> implements $DeviceImportStateCopyWith<$Res> {
  factory $LoadingCopyWith(Loading value, $Res Function(Loading) _then) = _$LoadingCopyWithImpl;
@override @useResult
$Res call({
 ConfigFlowStep? step
});




}
/// @nodoc
class _$LoadingCopyWithImpl<$Res>
    implements $LoadingCopyWith<$Res> {
  _$LoadingCopyWithImpl(this._self, this._then);

  final Loading _self;
  final $Res Function(Loading) _then;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = freezed,}) {
  return _then(Loading(
freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ConfigFlowStep?,
  ));
}


}

/// @nodoc


class StepShown with DiagnosticableTreeMixin implements DeviceImportState {
  const StepShown(this.step);
  

@override final  ConfigFlowStep? step;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StepShownCopyWith<StepShown> get copyWith => _$StepShownCopyWithImpl<StepShown>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportState.step'))
    ..add(DiagnosticsProperty('step', step));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StepShown&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode => Object.hash(runtimeType,step);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportState.step(step: $step)';
}


}

/// @nodoc
abstract mixin class $StepShownCopyWith<$Res> implements $DeviceImportStateCopyWith<$Res> {
  factory $StepShownCopyWith(StepShown value, $Res Function(StepShown) _then) = _$StepShownCopyWithImpl;
@override @useResult
$Res call({
 ConfigFlowStep? step
});




}
/// @nodoc
class _$StepShownCopyWithImpl<$Res>
    implements $StepShownCopyWith<$Res> {
  _$StepShownCopyWithImpl(this._self, this._then);

  final StepShown _self;
  final $Res Function(StepShown) _then;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = freezed,}) {
  return _then(StepShown(
freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ConfigFlowStep?,
  ));
}


}

/// @nodoc


class Detecting with DiagnosticableTreeMixin implements DeviceImportState {
  const Detecting(this.step);
  

@override final  ConfigFlowStep? step;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectingCopyWith<Detecting> get copyWith => _$DetectingCopyWithImpl<Detecting>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportState.detecting'))
    ..add(DiagnosticsProperty('step', step));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Detecting&&(identical(other.step, step) || other.step == step));
}


@override
int get hashCode => Object.hash(runtimeType,step);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportState.detecting(step: $step)';
}


}

/// @nodoc
abstract mixin class $DetectingCopyWith<$Res> implements $DeviceImportStateCopyWith<$Res> {
  factory $DetectingCopyWith(Detecting value, $Res Function(Detecting) _then) = _$DetectingCopyWithImpl;
@override @useResult
$Res call({
 ConfigFlowStep? step
});




}
/// @nodoc
class _$DetectingCopyWithImpl<$Res>
    implements $DetectingCopyWith<$Res> {
  _$DetectingCopyWithImpl(this._self, this._then);

  final Detecting _self;
  final $Res Function(Detecting) _then;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = freezed,}) {
  return _then(Detecting(
freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ConfigFlowStep?,
  ));
}


}

/// @nodoc


class Done with DiagnosticableTreeMixin implements DeviceImportState {
  const Done(this.step, final  List<HaEntity> newDevices): _newDevices = newDevices;
  

@override final  ConfigFlowStep? step;
 final  List<HaEntity> _newDevices;
 List<HaEntity> get newDevices {
  if (_newDevices is EqualUnmodifiableListView) return _newDevices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_newDevices);
}


/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoneCopyWith<Done> get copyWith => _$DoneCopyWithImpl<Done>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportState.done'))
    ..add(DiagnosticsProperty('step', step))..add(DiagnosticsProperty('newDevices', newDevices));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Done&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other._newDevices, _newDevices));
}


@override
int get hashCode => Object.hash(runtimeType,step,const DeepCollectionEquality().hash(_newDevices));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportState.done(step: $step, newDevices: $newDevices)';
}


}

/// @nodoc
abstract mixin class $DoneCopyWith<$Res> implements $DeviceImportStateCopyWith<$Res> {
  factory $DoneCopyWith(Done value, $Res Function(Done) _then) = _$DoneCopyWithImpl;
@override @useResult
$Res call({
 ConfigFlowStep? step, List<HaEntity> newDevices
});




}
/// @nodoc
class _$DoneCopyWithImpl<$Res>
    implements $DoneCopyWith<$Res> {
  _$DoneCopyWithImpl(this._self, this._then);

  final Done _self;
  final $Res Function(Done) _then;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = freezed,Object? newDevices = null,}) {
  return _then(Done(
freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ConfigFlowStep?,null == newDevices ? _self._newDevices : newDevices // ignore: cast_nullable_to_non_nullable
as List<HaEntity>,
  ));
}


}

/// @nodoc


class Aborted with DiagnosticableTreeMixin implements DeviceImportState {
  const Aborted(this.step, this.reason);
  

@override final  ConfigFlowStep? step;
 final  String reason;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AbortedCopyWith<Aborted> get copyWith => _$AbortedCopyWithImpl<Aborted>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportState.aborted'))
    ..add(DiagnosticsProperty('step', step))..add(DiagnosticsProperty('reason', reason));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Aborted&&(identical(other.step, step) || other.step == step)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,step,reason);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportState.aborted(step: $step, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $AbortedCopyWith<$Res> implements $DeviceImportStateCopyWith<$Res> {
  factory $AbortedCopyWith(Aborted value, $Res Function(Aborted) _then) = _$AbortedCopyWithImpl;
@override @useResult
$Res call({
 ConfigFlowStep? step, String reason
});




}
/// @nodoc
class _$AbortedCopyWithImpl<$Res>
    implements $AbortedCopyWith<$Res> {
  _$AbortedCopyWithImpl(this._self, this._then);

  final Aborted _self;
  final $Res Function(Aborted) _then;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = freezed,Object? reason = null,}) {
  return _then(Aborted(
freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ConfigFlowStep?,null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ErrorMessage with DiagnosticableTreeMixin implements DeviceImportState {
  const ErrorMessage(this.step, this.error);
  

@override final  ConfigFlowStep? step;
 final  String error;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorMessageCopyWith<ErrorMessage> get copyWith => _$ErrorMessageCopyWithImpl<ErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DeviceImportState.errorMessage'))
    ..add(DiagnosticsProperty('step', step))..add(DiagnosticsProperty('error', error));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorMessage&&(identical(other.step, step) || other.step == step)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,step,error);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DeviceImportState.errorMessage(step: $step, error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorMessageCopyWith<$Res> implements $DeviceImportStateCopyWith<$Res> {
  factory $ErrorMessageCopyWith(ErrorMessage value, $Res Function(ErrorMessage) _then) = _$ErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 ConfigFlowStep? step, String error
});




}
/// @nodoc
class _$ErrorMessageCopyWithImpl<$Res>
    implements $ErrorMessageCopyWith<$Res> {
  _$ErrorMessageCopyWithImpl(this._self, this._then);

  final ErrorMessage _self;
  final $Res Function(ErrorMessage) _then;

/// Create a copy of DeviceImportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = freezed,Object? error = null,}) {
  return _then(ErrorMessage(
freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as ConfigFlowStep?,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
