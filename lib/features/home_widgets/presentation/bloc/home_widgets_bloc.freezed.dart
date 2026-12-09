// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_widgets_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeWidgetsEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeWidgetsEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeWidgetsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeWidgetsEvent()';
}


}

/// @nodoc
class $HomeWidgetsEventCopyWith<$Res>  {
$HomeWidgetsEventCopyWith(HomeWidgetsEvent _, $Res Function(HomeWidgetsEvent) __);
}


/// Adds pattern-matching-related methods to [HomeWidgetsEvent].
extension HomeWidgetsEventPatterns on HomeWidgetsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _Save value)?  save,TResult Function( _Sync value)?  sync,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Save() when save != null:
return save(_that);case _Sync() when sync != null:
return sync(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _Save value)  save,required TResult Function( _Sync value)  sync,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _Save():
return save(_that);case _Sync():
return sync(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _Save value)?  save,TResult? Function( _Sync value)?  sync,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Save() when save != null:
return save(_that);case _Sync() when sync != null:
return sync(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function( WidgetConfigModel config)?  save,TResult Function()?  sync,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.config);case _Sync() when sync != null:
return sync();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function( WidgetConfigModel config)  save,required TResult Function()  sync,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _Save():
return save(_that.config);case _Sync():
return sync();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function( WidgetConfigModel config)?  save,TResult? Function()?  sync,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.config);case _Sync() when sync != null:
return sync();case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements HomeWidgetsEvent {
  const _Init();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeWidgetsEvent.init'))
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
  return 'HomeWidgetsEvent.init()';
}


}




/// @nodoc


class _Save with DiagnosticableTreeMixin implements HomeWidgetsEvent {
  const _Save(this.config);
  

 final  WidgetConfigModel config;

/// Create a copy of HomeWidgetsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveCopyWith<_Save> get copyWith => __$SaveCopyWithImpl<_Save>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeWidgetsEvent.save'))
    ..add(DiagnosticsProperty('config', config));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Save&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode => Object.hash(runtimeType,config);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeWidgetsEvent.save(config: $config)';
}


}

/// @nodoc
abstract mixin class _$SaveCopyWith<$Res> implements $HomeWidgetsEventCopyWith<$Res> {
  factory _$SaveCopyWith(_Save value, $Res Function(_Save) _then) = __$SaveCopyWithImpl;
@useResult
$Res call({
 WidgetConfigModel config
});


$WidgetConfigModelCopyWith<$Res> get config;

}
/// @nodoc
class __$SaveCopyWithImpl<$Res>
    implements _$SaveCopyWith<$Res> {
  __$SaveCopyWithImpl(this._self, this._then);

  final _Save _self;
  final $Res Function(_Save) _then;

/// Create a copy of HomeWidgetsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? config = null,}) {
  return _then(_Save(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as WidgetConfigModel,
  ));
}

/// Create a copy of HomeWidgetsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetConfigModelCopyWith<$Res> get config {
  
  return $WidgetConfigModelCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class _Sync with DiagnosticableTreeMixin implements HomeWidgetsEvent {
  const _Sync();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeWidgetsEvent.sync'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Sync);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeWidgetsEvent.sync()';
}


}




/// @nodoc
mixin _$HomeWidgetsState implements DiagnosticableTreeMixin {

 WidgetConfigModel get config;
/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeWidgetsStateCopyWith<HomeWidgetsState> get copyWith => _$HomeWidgetsStateCopyWithImpl<HomeWidgetsState>(this as HomeWidgetsState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeWidgetsState'))
    ..add(DiagnosticsProperty('config', config));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeWidgetsState&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode => Object.hash(runtimeType,config);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeWidgetsState(config: $config)';
}


}

/// @nodoc
abstract mixin class $HomeWidgetsStateCopyWith<$Res>  {
  factory $HomeWidgetsStateCopyWith(HomeWidgetsState value, $Res Function(HomeWidgetsState) _then) = _$HomeWidgetsStateCopyWithImpl;
@useResult
$Res call({
 WidgetConfigModel config
});


$WidgetConfigModelCopyWith<$Res> get config;

}
/// @nodoc
class _$HomeWidgetsStateCopyWithImpl<$Res>
    implements $HomeWidgetsStateCopyWith<$Res> {
  _$HomeWidgetsStateCopyWithImpl(this._self, this._then);

  final HomeWidgetsState _self;
  final $Res Function(HomeWidgetsState) _then;

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? config = null,}) {
  return _then(_self.copyWith(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as WidgetConfigModel,
  ));
}
/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetConfigModelCopyWith<$Res> get config {
  
  return $WidgetConfigModelCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [HomeWidgetsState].
extension HomeWidgetsStatePatterns on HomeWidgetsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loaded value)?  loaded,TResult Function( Saved value)?  saved,TResult Function( ErrorMessage value)?  errorMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loaded value)  loaded,required TResult Function( Saved value)  saved,required TResult Function( ErrorMessage value)  errorMessage,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loaded value)?  loaded,TResult? Function( Saved value)?  saved,TResult? Function( ErrorMessage value)?  errorMessage,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( WidgetConfigModel config)?  initial,TResult Function( WidgetConfigModel config)?  loaded,TResult Function( WidgetConfigModel config)?  saved,TResult Function( WidgetConfigModel config,  String error)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.config);case Loaded() when loaded != null:
return loaded(_that.config);case Saved() when saved != null:
return saved(_that.config);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.config,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( WidgetConfigModel config)  initial,required TResult Function( WidgetConfigModel config)  loaded,required TResult Function( WidgetConfigModel config)  saved,required TResult Function( WidgetConfigModel config,  String error)  errorMessage,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.config);case Loaded():
return loaded(_that.config);case Saved():
return saved(_that.config);case ErrorMessage():
return errorMessage(_that.config,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( WidgetConfigModel config)?  initial,TResult? Function( WidgetConfigModel config)?  loaded,TResult? Function( WidgetConfigModel config)?  saved,TResult? Function( WidgetConfigModel config,  String error)?  errorMessage,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.config);case Loaded() when loaded != null:
return loaded(_that.config);case Saved() when saved != null:
return saved(_that.config);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.config,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Initial with DiagnosticableTreeMixin implements HomeWidgetsState {
  const Initial(this.config);
  

@override final  WidgetConfigModel config;

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeWidgetsState.initial'))
    ..add(DiagnosticsProperty('config', config));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode => Object.hash(runtimeType,config);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeWidgetsState.initial(config: $config)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $HomeWidgetsStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 WidgetConfigModel config
});


@override $WidgetConfigModelCopyWith<$Res> get config;

}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = null,}) {
  return _then(Initial(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as WidgetConfigModel,
  ));
}

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetConfigModelCopyWith<$Res> get config {
  
  return $WidgetConfigModelCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class Loaded with DiagnosticableTreeMixin implements HomeWidgetsState {
  const Loaded(this.config);
  

@override final  WidgetConfigModel config;

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeWidgetsState.loaded'))
    ..add(DiagnosticsProperty('config', config));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode => Object.hash(runtimeType,config);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeWidgetsState.loaded(config: $config)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $HomeWidgetsStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@override @useResult
$Res call({
 WidgetConfigModel config
});


@override $WidgetConfigModelCopyWith<$Res> get config;

}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = null,}) {
  return _then(Loaded(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as WidgetConfigModel,
  ));
}

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetConfigModelCopyWith<$Res> get config {
  
  return $WidgetConfigModelCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class Saved with DiagnosticableTreeMixin implements HomeWidgetsState {
  const Saved(this.config);
  

@override final  WidgetConfigModel config;

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedCopyWith<Saved> get copyWith => _$SavedCopyWithImpl<Saved>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeWidgetsState.saved'))
    ..add(DiagnosticsProperty('config', config));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Saved&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode => Object.hash(runtimeType,config);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeWidgetsState.saved(config: $config)';
}


}

/// @nodoc
abstract mixin class $SavedCopyWith<$Res> implements $HomeWidgetsStateCopyWith<$Res> {
  factory $SavedCopyWith(Saved value, $Res Function(Saved) _then) = _$SavedCopyWithImpl;
@override @useResult
$Res call({
 WidgetConfigModel config
});


@override $WidgetConfigModelCopyWith<$Res> get config;

}
/// @nodoc
class _$SavedCopyWithImpl<$Res>
    implements $SavedCopyWith<$Res> {
  _$SavedCopyWithImpl(this._self, this._then);

  final Saved _self;
  final $Res Function(Saved) _then;

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = null,}) {
  return _then(Saved(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as WidgetConfigModel,
  ));
}

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetConfigModelCopyWith<$Res> get config {
  
  return $WidgetConfigModelCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class ErrorMessage with DiagnosticableTreeMixin implements HomeWidgetsState {
  const ErrorMessage(this.config, this.error);
  

@override final  WidgetConfigModel config;
 final  String error;

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorMessageCopyWith<ErrorMessage> get copyWith => _$ErrorMessageCopyWithImpl<ErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'HomeWidgetsState.errorMessage'))
    ..add(DiagnosticsProperty('config', config))..add(DiagnosticsProperty('error', error));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorMessage&&(identical(other.config, config) || other.config == config)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,config,error);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'HomeWidgetsState.errorMessage(config: $config, error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorMessageCopyWith<$Res> implements $HomeWidgetsStateCopyWith<$Res> {
  factory $ErrorMessageCopyWith(ErrorMessage value, $Res Function(ErrorMessage) _then) = _$ErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 WidgetConfigModel config, String error
});


@override $WidgetConfigModelCopyWith<$Res> get config;

}
/// @nodoc
class _$ErrorMessageCopyWithImpl<$Res>
    implements $ErrorMessageCopyWith<$Res> {
  _$ErrorMessageCopyWithImpl(this._self, this._then);

  final ErrorMessage _self;
  final $Res Function(ErrorMessage) _then;

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = null,Object? error = null,}) {
  return _then(ErrorMessage(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as WidgetConfigModel,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of HomeWidgetsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetConfigModelCopyWith<$Res> get config {
  
  return $WidgetConfigModelCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

// dart format on
