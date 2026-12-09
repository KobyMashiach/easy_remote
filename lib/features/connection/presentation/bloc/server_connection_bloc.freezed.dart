// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_connection_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ServerConnectionEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerConnectionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionEvent()';
}


}

/// @nodoc
class $ServerConnectionEventCopyWith<$Res>  {
$ServerConnectionEventCopyWith(ServerConnectionEvent _, $Res Function(ServerConnectionEvent) __);
}


/// Adds pattern-matching-related methods to [ServerConnectionEvent].
extension ServerConnectionEventPatterns on ServerConnectionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _Save value)?  save,TResult Function( _Disconnect value)?  disconnect,TResult Function( _Discover value)?  discover,TResult Function( _SignIn value)?  signIn,TResult Function( _SubmitCode value)?  submitCode,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Save() when save != null:
return save(_that);case _Disconnect() when disconnect != null:
return disconnect(_that);case _Discover() when discover != null:
return discover(_that);case _SignIn() when signIn != null:
return signIn(_that);case _SubmitCode() when submitCode != null:
return submitCode(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _Save value)  save,required TResult Function( _Disconnect value)  disconnect,required TResult Function( _Discover value)  discover,required TResult Function( _SignIn value)  signIn,required TResult Function( _SubmitCode value)  submitCode,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _Save():
return save(_that);case _Disconnect():
return disconnect(_that);case _Discover():
return discover(_that);case _SignIn():
return signIn(_that);case _SubmitCode():
return submitCode(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _Save value)?  save,TResult? Function( _Disconnect value)?  disconnect,TResult? Function( _Discover value)?  discover,TResult? Function( _SignIn value)?  signIn,TResult? Function( _SubmitCode value)?  submitCode,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Save() when save != null:
return save(_that);case _Disconnect() when disconnect != null:
return disconnect(_that);case _Discover() when discover != null:
return discover(_that);case _SignIn() when signIn != null:
return signIn(_that);case _SubmitCode() when submitCode != null:
return submitCode(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function( ServerConfigModel config)?  save,TResult Function()?  disconnect,TResult Function()?  discover,TResult Function( String baseUrl,  String username,  String password)?  signIn,TResult Function( String code)?  submitCode,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.config);case _Disconnect() when disconnect != null:
return disconnect();case _Discover() when discover != null:
return discover();case _SignIn() when signIn != null:
return signIn(_that.baseUrl,_that.username,_that.password);case _SubmitCode() when submitCode != null:
return submitCode(_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function( ServerConfigModel config)  save,required TResult Function()  disconnect,required TResult Function()  discover,required TResult Function( String baseUrl,  String username,  String password)  signIn,required TResult Function( String code)  submitCode,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _Save():
return save(_that.config);case _Disconnect():
return disconnect();case _Discover():
return discover();case _SignIn():
return signIn(_that.baseUrl,_that.username,_that.password);case _SubmitCode():
return submitCode(_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function( ServerConfigModel config)?  save,TResult? Function()?  disconnect,TResult? Function()?  discover,TResult? Function( String baseUrl,  String username,  String password)?  signIn,TResult? Function( String code)?  submitCode,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Save() when save != null:
return save(_that.config);case _Disconnect() when disconnect != null:
return disconnect();case _Discover() when discover != null:
return discover();case _SignIn() when signIn != null:
return signIn(_that.baseUrl,_that.username,_that.password);case _SubmitCode() when submitCode != null:
return submitCode(_that.code);case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements ServerConnectionEvent {
  const _Init();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionEvent.init'))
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
  return 'ServerConnectionEvent.init()';
}


}




/// @nodoc


class _Save with DiagnosticableTreeMixin implements ServerConnectionEvent {
  const _Save(this.config);
  

 final  ServerConfigModel config;

/// Create a copy of ServerConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveCopyWith<_Save> get copyWith => __$SaveCopyWithImpl<_Save>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionEvent.save'))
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
  return 'ServerConnectionEvent.save(config: $config)';
}


}

/// @nodoc
abstract mixin class _$SaveCopyWith<$Res> implements $ServerConnectionEventCopyWith<$Res> {
  factory _$SaveCopyWith(_Save value, $Res Function(_Save) _then) = __$SaveCopyWithImpl;
@useResult
$Res call({
 ServerConfigModel config
});


$ServerConfigModelCopyWith<$Res> get config;

}
/// @nodoc
class __$SaveCopyWithImpl<$Res>
    implements _$SaveCopyWith<$Res> {
  __$SaveCopyWithImpl(this._self, this._then);

  final _Save _self;
  final $Res Function(_Save) _then;

/// Create a copy of ServerConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? config = null,}) {
  return _then(_Save(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ServerConfigModel,
  ));
}

/// Create a copy of ServerConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<$Res> get config {
  
  return $ServerConfigModelCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class _Disconnect with DiagnosticableTreeMixin implements ServerConnectionEvent {
  const _Disconnect();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionEvent.disconnect'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Disconnect);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionEvent.disconnect()';
}


}




/// @nodoc


class _Discover with DiagnosticableTreeMixin implements ServerConnectionEvent {
  const _Discover();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionEvent.discover'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Discover);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionEvent.discover()';
}


}




/// @nodoc


class _SignIn with DiagnosticableTreeMixin implements ServerConnectionEvent {
  const _SignIn({required this.baseUrl, required this.username, required this.password});
  

 final  String baseUrl;
 final  String username;
 final  String password;

/// Create a copy of ServerConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignInCopyWith<_SignIn> get copyWith => __$SignInCopyWithImpl<_SignIn>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionEvent.signIn'))
    ..add(DiagnosticsProperty('baseUrl', baseUrl))..add(DiagnosticsProperty('username', username))..add(DiagnosticsProperty('password', password));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignIn&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,baseUrl,username,password);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionEvent.signIn(baseUrl: $baseUrl, username: $username, password: $password)';
}


}

/// @nodoc
abstract mixin class _$SignInCopyWith<$Res> implements $ServerConnectionEventCopyWith<$Res> {
  factory _$SignInCopyWith(_SignIn value, $Res Function(_SignIn) _then) = __$SignInCopyWithImpl;
@useResult
$Res call({
 String baseUrl, String username, String password
});




}
/// @nodoc
class __$SignInCopyWithImpl<$Res>
    implements _$SignInCopyWith<$Res> {
  __$SignInCopyWithImpl(this._self, this._then);

  final _SignIn _self;
  final $Res Function(_SignIn) _then;

/// Create a copy of ServerConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? baseUrl = null,Object? username = null,Object? password = null,}) {
  return _then(_SignIn(
baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SubmitCode with DiagnosticableTreeMixin implements ServerConnectionEvent {
  const _SubmitCode(this.code);
  

 final  String code;

/// Create a copy of ServerConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitCodeCopyWith<_SubmitCode> get copyWith => __$SubmitCodeCopyWithImpl<_SubmitCode>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionEvent.submitCode'))
    ..add(DiagnosticsProperty('code', code));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitCode&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode => Object.hash(runtimeType,code);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionEvent.submitCode(code: $code)';
}


}

/// @nodoc
abstract mixin class _$SubmitCodeCopyWith<$Res> implements $ServerConnectionEventCopyWith<$Res> {
  factory _$SubmitCodeCopyWith(_SubmitCode value, $Res Function(_SubmitCode) _then) = __$SubmitCodeCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class __$SubmitCodeCopyWithImpl<$Res>
    implements _$SubmitCodeCopyWith<$Res> {
  __$SubmitCodeCopyWithImpl(this._self, this._then);

  final _SubmitCode _self;
  final $Res Function(_SubmitCode) _then;

/// Create a copy of ServerConnectionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(_SubmitCode(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ServerConnectionState implements DiagnosticableTreeMixin {

 ServerConfigModel? get config;
/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerConnectionStateCopyWith<ServerConnectionState> get copyWith => _$ServerConnectionStateCopyWithImpl<ServerConnectionState>(this as ServerConnectionState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionState'))
    ..add(DiagnosticsProperty('config', config));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerConnectionState&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode => Object.hash(runtimeType,config);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionState(config: $config)';
}


}

/// @nodoc
abstract mixin class $ServerConnectionStateCopyWith<$Res>  {
  factory $ServerConnectionStateCopyWith(ServerConnectionState value, $Res Function(ServerConnectionState) _then) = _$ServerConnectionStateCopyWithImpl;
@useResult
$Res call({
 ServerConfigModel? config
});


$ServerConfigModelCopyWith<$Res>? get config;

}
/// @nodoc
class _$ServerConnectionStateCopyWithImpl<$Res>
    implements $ServerConnectionStateCopyWith<$Res> {
  _$ServerConnectionStateCopyWithImpl(this._self, this._then);

  final ServerConnectionState _self;
  final $Res Function(ServerConnectionState) _then;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? config = freezed,}) {
  return _then(_self.copyWith(
config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ServerConfigModel?,
  ));
}
/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $ServerConfigModelCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [ServerConnectionState].
extension ServerConnectionStatePatterns on ServerConnectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( Loaded value)?  loaded,TResult Function( Searching value)?  searching,TResult Function( Discovered value)?  discovered,TResult Function( NeedsCode value)?  needsCode,TResult Function( ErrorMessage value)?  errorMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Searching() when searching != null:
return searching(_that);case Discovered() when discovered != null:
return discovered(_that);case NeedsCode() when needsCode != null:
return needsCode(_that);case ErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( Loaded value)  loaded,required TResult Function( Searching value)  searching,required TResult Function( Discovered value)  discovered,required TResult Function( NeedsCode value)  needsCode,required TResult Function( ErrorMessage value)  errorMessage,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case Searching():
return searching(_that);case Discovered():
return discovered(_that);case NeedsCode():
return needsCode(_that);case ErrorMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( Loaded value)?  loaded,TResult? Function( Searching value)?  searching,TResult? Function( Discovered value)?  discovered,TResult? Function( NeedsCode value)?  needsCode,TResult? Function( ErrorMessage value)?  errorMessage,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Searching() when searching != null:
return searching(_that);case Discovered() when discovered != null:
return discovered(_that);case NeedsCode() when needsCode != null:
return needsCode(_that);case ErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ServerConfigModel? config)?  initial,TResult Function( ServerConfigModel? config)?  loading,TResult Function( ServerConfigModel? config)?  loaded,TResult Function( ServerConfigModel? config)?  searching,TResult Function( ServerConfigModel? config,  List<DiscoveredServer> servers)?  discovered,TResult Function( ServerConfigModel? config)?  needsCode,TResult Function( ServerConfigModel? config,  AppErrorType error,  String message)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.config);case Loading() when loading != null:
return loading(_that.config);case Loaded() when loaded != null:
return loaded(_that.config);case Searching() when searching != null:
return searching(_that.config);case Discovered() when discovered != null:
return discovered(_that.config,_that.servers);case NeedsCode() when needsCode != null:
return needsCode(_that.config);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.config,_that.error,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ServerConfigModel? config)  initial,required TResult Function( ServerConfigModel? config)  loading,required TResult Function( ServerConfigModel? config)  loaded,required TResult Function( ServerConfigModel? config)  searching,required TResult Function( ServerConfigModel? config,  List<DiscoveredServer> servers)  discovered,required TResult Function( ServerConfigModel? config)  needsCode,required TResult Function( ServerConfigModel? config,  AppErrorType error,  String message)  errorMessage,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.config);case Loading():
return loading(_that.config);case Loaded():
return loaded(_that.config);case Searching():
return searching(_that.config);case Discovered():
return discovered(_that.config,_that.servers);case NeedsCode():
return needsCode(_that.config);case ErrorMessage():
return errorMessage(_that.config,_that.error,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ServerConfigModel? config)?  initial,TResult? Function( ServerConfigModel? config)?  loading,TResult? Function( ServerConfigModel? config)?  loaded,TResult? Function( ServerConfigModel? config)?  searching,TResult? Function( ServerConfigModel? config,  List<DiscoveredServer> servers)?  discovered,TResult? Function( ServerConfigModel? config)?  needsCode,TResult? Function( ServerConfigModel? config,  AppErrorType error,  String message)?  errorMessage,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.config);case Loading() when loading != null:
return loading(_that.config);case Loaded() when loaded != null:
return loaded(_that.config);case Searching() when searching != null:
return searching(_that.config);case Discovered() when discovered != null:
return discovered(_that.config,_that.servers);case NeedsCode() when needsCode != null:
return needsCode(_that.config);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.config,_that.error,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial with DiagnosticableTreeMixin implements ServerConnectionState {
  const Initial(this.config);
  

@override final  ServerConfigModel? config;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionState.initial'))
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
  return 'ServerConnectionState.initial(config: $config)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $ServerConnectionStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 ServerConfigModel? config
});


@override $ServerConfigModelCopyWith<$Res>? get config;

}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = freezed,}) {
  return _then(Initial(
freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ServerConfigModel?,
  ));
}

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $ServerConfigModelCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class Loading with DiagnosticableTreeMixin implements ServerConnectionState {
  const Loading(this.config);
  

@override final  ServerConfigModel? config;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingCopyWith<Loading> get copyWith => _$LoadingCopyWithImpl<Loading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionState.loading'))
    ..add(DiagnosticsProperty('config', config));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode => Object.hash(runtimeType,config);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionState.loading(config: $config)';
}


}

/// @nodoc
abstract mixin class $LoadingCopyWith<$Res> implements $ServerConnectionStateCopyWith<$Res> {
  factory $LoadingCopyWith(Loading value, $Res Function(Loading) _then) = _$LoadingCopyWithImpl;
@override @useResult
$Res call({
 ServerConfigModel? config
});


@override $ServerConfigModelCopyWith<$Res>? get config;

}
/// @nodoc
class _$LoadingCopyWithImpl<$Res>
    implements $LoadingCopyWith<$Res> {
  _$LoadingCopyWithImpl(this._self, this._then);

  final Loading _self;
  final $Res Function(Loading) _then;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = freezed,}) {
  return _then(Loading(
freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ServerConfigModel?,
  ));
}

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $ServerConfigModelCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class Loaded with DiagnosticableTreeMixin implements ServerConnectionState {
  const Loaded(this.config);
  

@override final  ServerConfigModel? config;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionState.loaded'))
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
  return 'ServerConnectionState.loaded(config: $config)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $ServerConnectionStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@override @useResult
$Res call({
 ServerConfigModel? config
});


@override $ServerConfigModelCopyWith<$Res>? get config;

}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = freezed,}) {
  return _then(Loaded(
freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ServerConfigModel?,
  ));
}

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $ServerConfigModelCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class Searching with DiagnosticableTreeMixin implements ServerConnectionState {
  const Searching(this.config);
  

@override final  ServerConfigModel? config;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchingCopyWith<Searching> get copyWith => _$SearchingCopyWithImpl<Searching>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionState.searching'))
    ..add(DiagnosticsProperty('config', config));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Searching&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode => Object.hash(runtimeType,config);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionState.searching(config: $config)';
}


}

/// @nodoc
abstract mixin class $SearchingCopyWith<$Res> implements $ServerConnectionStateCopyWith<$Res> {
  factory $SearchingCopyWith(Searching value, $Res Function(Searching) _then) = _$SearchingCopyWithImpl;
@override @useResult
$Res call({
 ServerConfigModel? config
});


@override $ServerConfigModelCopyWith<$Res>? get config;

}
/// @nodoc
class _$SearchingCopyWithImpl<$Res>
    implements $SearchingCopyWith<$Res> {
  _$SearchingCopyWithImpl(this._self, this._then);

  final Searching _self;
  final $Res Function(Searching) _then;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = freezed,}) {
  return _then(Searching(
freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ServerConfigModel?,
  ));
}

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $ServerConfigModelCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class Discovered with DiagnosticableTreeMixin implements ServerConnectionState {
  const Discovered(this.config, final  List<DiscoveredServer> servers): _servers = servers;
  

@override final  ServerConfigModel? config;
 final  List<DiscoveredServer> _servers;
 List<DiscoveredServer> get servers {
  if (_servers is EqualUnmodifiableListView) return _servers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_servers);
}


/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoveredCopyWith<Discovered> get copyWith => _$DiscoveredCopyWithImpl<Discovered>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionState.discovered'))
    ..add(DiagnosticsProperty('config', config))..add(DiagnosticsProperty('servers', servers));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Discovered&&(identical(other.config, config) || other.config == config)&&const DeepCollectionEquality().equals(other._servers, _servers));
}


@override
int get hashCode => Object.hash(runtimeType,config,const DeepCollectionEquality().hash(_servers));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionState.discovered(config: $config, servers: $servers)';
}


}

/// @nodoc
abstract mixin class $DiscoveredCopyWith<$Res> implements $ServerConnectionStateCopyWith<$Res> {
  factory $DiscoveredCopyWith(Discovered value, $Res Function(Discovered) _then) = _$DiscoveredCopyWithImpl;
@override @useResult
$Res call({
 ServerConfigModel? config, List<DiscoveredServer> servers
});


@override $ServerConfigModelCopyWith<$Res>? get config;

}
/// @nodoc
class _$DiscoveredCopyWithImpl<$Res>
    implements $DiscoveredCopyWith<$Res> {
  _$DiscoveredCopyWithImpl(this._self, this._then);

  final Discovered _self;
  final $Res Function(Discovered) _then;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = freezed,Object? servers = null,}) {
  return _then(Discovered(
freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ServerConfigModel?,null == servers ? _self._servers : servers // ignore: cast_nullable_to_non_nullable
as List<DiscoveredServer>,
  ));
}

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $ServerConfigModelCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class NeedsCode with DiagnosticableTreeMixin implements ServerConnectionState {
  const NeedsCode(this.config);
  

@override final  ServerConfigModel? config;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NeedsCodeCopyWith<NeedsCode> get copyWith => _$NeedsCodeCopyWithImpl<NeedsCode>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionState.needsCode'))
    ..add(DiagnosticsProperty('config', config));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NeedsCode&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode => Object.hash(runtimeType,config);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionState.needsCode(config: $config)';
}


}

/// @nodoc
abstract mixin class $NeedsCodeCopyWith<$Res> implements $ServerConnectionStateCopyWith<$Res> {
  factory $NeedsCodeCopyWith(NeedsCode value, $Res Function(NeedsCode) _then) = _$NeedsCodeCopyWithImpl;
@override @useResult
$Res call({
 ServerConfigModel? config
});


@override $ServerConfigModelCopyWith<$Res>? get config;

}
/// @nodoc
class _$NeedsCodeCopyWithImpl<$Res>
    implements $NeedsCodeCopyWith<$Res> {
  _$NeedsCodeCopyWithImpl(this._self, this._then);

  final NeedsCode _self;
  final $Res Function(NeedsCode) _then;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = freezed,}) {
  return _then(NeedsCode(
freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ServerConfigModel?,
  ));
}

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $ServerConfigModelCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class ErrorMessage with DiagnosticableTreeMixin implements ServerConnectionState {
  const ErrorMessage(this.config, this.error, this.message);
  

@override final  ServerConfigModel? config;
 final  AppErrorType error;
 final  String message;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorMessageCopyWith<ErrorMessage> get copyWith => _$ErrorMessageCopyWithImpl<ErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ServerConnectionState.errorMessage'))
    ..add(DiagnosticsProperty('config', config))..add(DiagnosticsProperty('error', error))..add(DiagnosticsProperty('message', message));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorMessage&&(identical(other.config, config) || other.config == config)&&(identical(other.error, error) || other.error == error)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,config,error,message);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ServerConnectionState.errorMessage(config: $config, error: $error, message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorMessageCopyWith<$Res> implements $ServerConnectionStateCopyWith<$Res> {
  factory $ErrorMessageCopyWith(ErrorMessage value, $Res Function(ErrorMessage) _then) = _$ErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 ServerConfigModel? config, AppErrorType error, String message
});


@override $ServerConfigModelCopyWith<$Res>? get config;

}
/// @nodoc
class _$ErrorMessageCopyWithImpl<$Res>
    implements $ErrorMessageCopyWith<$Res> {
  _$ErrorMessageCopyWithImpl(this._self, this._then);

  final ErrorMessage _self;
  final $Res Function(ErrorMessage) _then;

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = freezed,Object? error = null,Object? message = null,}) {
  return _then(ErrorMessage(
freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ServerConfigModel?,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as AppErrorType,null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ServerConnectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerConfigModelCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $ServerConfigModelCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

// dart format on
