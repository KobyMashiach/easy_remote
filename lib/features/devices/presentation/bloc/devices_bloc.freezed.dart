// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'devices_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DevicesEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DevicesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesEvent()';
}


}

/// @nodoc
class $DevicesEventCopyWith<$Res>  {
$DevicesEventCopyWith(DevicesEvent _, $Res Function(DevicesEvent) __);
}


/// Adds pattern-matching-related methods to [DevicesEvent].
extension DevicesEventPatterns on DevicesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _Refresh value)?  refresh,TResult Function( _EntityChanged value)?  entityChanged,TResult Function( _Toggle value)?  toggle,TResult Function( _CallService value)?  callService,TResult Function( _SaveSettings value)?  saveSettings,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Refresh() when refresh != null:
return refresh(_that);case _EntityChanged() when entityChanged != null:
return entityChanged(_that);case _Toggle() when toggle != null:
return toggle(_that);case _CallService() when callService != null:
return callService(_that);case _SaveSettings() when saveSettings != null:
return saveSettings(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _Refresh value)  refresh,required TResult Function( _EntityChanged value)  entityChanged,required TResult Function( _Toggle value)  toggle,required TResult Function( _CallService value)  callService,required TResult Function( _SaveSettings value)  saveSettings,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _Refresh():
return refresh(_that);case _EntityChanged():
return entityChanged(_that);case _Toggle():
return toggle(_that);case _CallService():
return callService(_that);case _SaveSettings():
return saveSettings(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _Refresh value)?  refresh,TResult? Function( _EntityChanged value)?  entityChanged,TResult? Function( _Toggle value)?  toggle,TResult? Function( _CallService value)?  callService,TResult? Function( _SaveSettings value)?  saveSettings,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _Refresh() when refresh != null:
return refresh(_that);case _EntityChanged() when entityChanged != null:
return entityChanged(_that);case _Toggle() when toggle != null:
return toggle(_that);case _CallService() when callService != null:
return callService(_that);case _SaveSettings() when saveSettings != null:
return saveSettings(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  init,TResult Function()?  refresh,TResult Function( HaEntity entity)?  entityChanged,TResult Function( String entityId)?  toggle,TResult Function( String domain,  String service,  String entityId,  Map<String, dynamic>? data)?  callService,TResult Function( DeviceSettingsModel settings)?  saveSettings,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Refresh() when refresh != null:
return refresh();case _EntityChanged() when entityChanged != null:
return entityChanged(_that.entity);case _Toggle() when toggle != null:
return toggle(_that.entityId);case _CallService() when callService != null:
return callService(_that.domain,_that.service,_that.entityId,_that.data);case _SaveSettings() when saveSettings != null:
return saveSettings(_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  init,required TResult Function()  refresh,required TResult Function( HaEntity entity)  entityChanged,required TResult Function( String entityId)  toggle,required TResult Function( String domain,  String service,  String entityId,  Map<String, dynamic>? data)  callService,required TResult Function( DeviceSettingsModel settings)  saveSettings,}) {final _that = this;
switch (_that) {
case _Init():
return init();case _Refresh():
return refresh();case _EntityChanged():
return entityChanged(_that.entity);case _Toggle():
return toggle(_that.entityId);case _CallService():
return callService(_that.domain,_that.service,_that.entityId,_that.data);case _SaveSettings():
return saveSettings(_that.settings);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  init,TResult? Function()?  refresh,TResult? Function( HaEntity entity)?  entityChanged,TResult? Function( String entityId)?  toggle,TResult? Function( String domain,  String service,  String entityId,  Map<String, dynamic>? data)?  callService,TResult? Function( DeviceSettingsModel settings)?  saveSettings,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init();case _Refresh() when refresh != null:
return refresh();case _EntityChanged() when entityChanged != null:
return entityChanged(_that.entity);case _Toggle() when toggle != null:
return toggle(_that.entityId);case _CallService() when callService != null:
return callService(_that.domain,_that.service,_that.entityId,_that.data);case _SaveSettings() when saveSettings != null:
return saveSettings(_that.settings);case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements DevicesEvent {
  const _Init();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesEvent.init'))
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
  return 'DevicesEvent.init()';
}


}




/// @nodoc


class _Refresh with DiagnosticableTreeMixin implements DevicesEvent {
  const _Refresh();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesEvent.refresh'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesEvent.refresh()';
}


}




/// @nodoc


class _EntityChanged with DiagnosticableTreeMixin implements DevicesEvent {
  const _EntityChanged(this.entity);
  

 final  HaEntity entity;

/// Create a copy of DevicesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntityChangedCopyWith<_EntityChanged> get copyWith => __$EntityChangedCopyWithImpl<_EntityChanged>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesEvent.entityChanged'))
    ..add(DiagnosticsProperty('entity', entity));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntityChanged&&(identical(other.entity, entity) || other.entity == entity));
}


@override
int get hashCode => Object.hash(runtimeType,entity);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesEvent.entityChanged(entity: $entity)';
}


}

/// @nodoc
abstract mixin class _$EntityChangedCopyWith<$Res> implements $DevicesEventCopyWith<$Res> {
  factory _$EntityChangedCopyWith(_EntityChanged value, $Res Function(_EntityChanged) _then) = __$EntityChangedCopyWithImpl;
@useResult
$Res call({
 HaEntity entity
});




}
/// @nodoc
class __$EntityChangedCopyWithImpl<$Res>
    implements _$EntityChangedCopyWith<$Res> {
  __$EntityChangedCopyWithImpl(this._self, this._then);

  final _EntityChanged _self;
  final $Res Function(_EntityChanged) _then;

/// Create a copy of DevicesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entity = null,}) {
  return _then(_EntityChanged(
null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as HaEntity,
  ));
}


}

/// @nodoc


class _Toggle with DiagnosticableTreeMixin implements DevicesEvent {
  const _Toggle(this.entityId);
  

 final  String entityId;

/// Create a copy of DevicesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleCopyWith<_Toggle> get copyWith => __$ToggleCopyWithImpl<_Toggle>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesEvent.toggle'))
    ..add(DiagnosticsProperty('entityId', entityId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Toggle&&(identical(other.entityId, entityId) || other.entityId == entityId));
}


@override
int get hashCode => Object.hash(runtimeType,entityId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesEvent.toggle(entityId: $entityId)';
}


}

/// @nodoc
abstract mixin class _$ToggleCopyWith<$Res> implements $DevicesEventCopyWith<$Res> {
  factory _$ToggleCopyWith(_Toggle value, $Res Function(_Toggle) _then) = __$ToggleCopyWithImpl;
@useResult
$Res call({
 String entityId
});




}
/// @nodoc
class __$ToggleCopyWithImpl<$Res>
    implements _$ToggleCopyWith<$Res> {
  __$ToggleCopyWithImpl(this._self, this._then);

  final _Toggle _self;
  final $Res Function(_Toggle) _then;

/// Create a copy of DevicesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entityId = null,}) {
  return _then(_Toggle(
null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CallService with DiagnosticableTreeMixin implements DevicesEvent {
  const _CallService({required this.domain, required this.service, required this.entityId, final  Map<String, dynamic>? data}): _data = data;
  

 final  String domain;
 final  String service;
 final  String entityId;
 final  Map<String, dynamic>? _data;
 Map<String, dynamic>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of DevicesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallServiceCopyWith<_CallService> get copyWith => __$CallServiceCopyWithImpl<_CallService>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesEvent.callService'))
    ..add(DiagnosticsProperty('domain', domain))..add(DiagnosticsProperty('service', service))..add(DiagnosticsProperty('entityId', entityId))..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallService&&(identical(other.domain, domain) || other.domain == domain)&&(identical(other.service, service) || other.service == service)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&const DeepCollectionEquality().equals(other._data, _data));
}


@override
int get hashCode => Object.hash(runtimeType,domain,service,entityId,const DeepCollectionEquality().hash(_data));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesEvent.callService(domain: $domain, service: $service, entityId: $entityId, data: $data)';
}


}

/// @nodoc
abstract mixin class _$CallServiceCopyWith<$Res> implements $DevicesEventCopyWith<$Res> {
  factory _$CallServiceCopyWith(_CallService value, $Res Function(_CallService) _then) = __$CallServiceCopyWithImpl;
@useResult
$Res call({
 String domain, String service, String entityId, Map<String, dynamic>? data
});




}
/// @nodoc
class __$CallServiceCopyWithImpl<$Res>
    implements _$CallServiceCopyWith<$Res> {
  __$CallServiceCopyWithImpl(this._self, this._then);

  final _CallService _self;
  final $Res Function(_CallService) _then;

/// Create a copy of DevicesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? domain = null,Object? service = null,Object? entityId = null,Object? data = freezed,}) {
  return _then(_CallService(
domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,service: null == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

/// @nodoc


class _SaveSettings with DiagnosticableTreeMixin implements DevicesEvent {
  const _SaveSettings(this.settings);
  

 final  DeviceSettingsModel settings;

/// Create a copy of DevicesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveSettingsCopyWith<_SaveSettings> get copyWith => __$SaveSettingsCopyWithImpl<_SaveSettings>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesEvent.saveSettings'))
    ..add(DiagnosticsProperty('settings', settings));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveSettings&&(identical(other.settings, settings) || other.settings == settings));
}


@override
int get hashCode => Object.hash(runtimeType,settings);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesEvent.saveSettings(settings: $settings)';
}


}

/// @nodoc
abstract mixin class _$SaveSettingsCopyWith<$Res> implements $DevicesEventCopyWith<$Res> {
  factory _$SaveSettingsCopyWith(_SaveSettings value, $Res Function(_SaveSettings) _then) = __$SaveSettingsCopyWithImpl;
@useResult
$Res call({
 DeviceSettingsModel settings
});


$DeviceSettingsModelCopyWith<$Res> get settings;

}
/// @nodoc
class __$SaveSettingsCopyWithImpl<$Res>
    implements _$SaveSettingsCopyWith<$Res> {
  __$SaveSettingsCopyWithImpl(this._self, this._then);

  final _SaveSettings _self;
  final $Res Function(_SaveSettings) _then;

/// Create a copy of DevicesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? settings = null,}) {
  return _then(_SaveSettings(
null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as DeviceSettingsModel,
  ));
}

/// Create a copy of DevicesEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceSettingsModelCopyWith<$Res> get settings {
  
  return $DeviceSettingsModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc
mixin _$DevicesState implements DiagnosticableTreeMixin {

 Map<String, HaEntity> get entities; Map<String, DeviceSettingsModel> get settings;
/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DevicesStateCopyWith<DevicesState> get copyWith => _$DevicesStateCopyWithImpl<DevicesState>(this as DevicesState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesState'))
    ..add(DiagnosticsProperty('entities', entities))..add(DiagnosticsProperty('settings', settings));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DevicesState&&const DeepCollectionEquality().equals(other.entities, entities)&&const DeepCollectionEquality().equals(other.settings, settings));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(entities),const DeepCollectionEquality().hash(settings));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesState(entities: $entities, settings: $settings)';
}


}

/// @nodoc
abstract mixin class $DevicesStateCopyWith<$Res>  {
  factory $DevicesStateCopyWith(DevicesState value, $Res Function(DevicesState) _then) = _$DevicesStateCopyWithImpl;
@useResult
$Res call({
 Map<String, HaEntity> entities, Map<String, DeviceSettingsModel> settings
});




}
/// @nodoc
class _$DevicesStateCopyWithImpl<$Res>
    implements $DevicesStateCopyWith<$Res> {
  _$DevicesStateCopyWithImpl(this._self, this._then);

  final DevicesState _self;
  final $Res Function(DevicesState) _then;

/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entities = null,Object? settings = null,}) {
  return _then(_self.copyWith(
entities: null == entities ? _self.entities : entities // ignore: cast_nullable_to_non_nullable
as Map<String, HaEntity>,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, DeviceSettingsModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [DevicesState].
extension DevicesStatePatterns on DevicesState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings)?  initial,TResult Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings)?  loading,TResult Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings)?  loaded,TResult Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings,  String error)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.entities,_that.settings);case Loading() when loading != null:
return loading(_that.entities,_that.settings);case Loaded() when loaded != null:
return loaded(_that.entities,_that.settings);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.entities,_that.settings,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings)  initial,required TResult Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings)  loading,required TResult Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings)  loaded,required TResult Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings,  String error)  errorMessage,}) {final _that = this;
switch (_that) {
case Initial():
return initial(_that.entities,_that.settings);case Loading():
return loading(_that.entities,_that.settings);case Loaded():
return loaded(_that.entities,_that.settings);case ErrorMessage():
return errorMessage(_that.entities,_that.settings,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings)?  initial,TResult? Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings)?  loading,TResult? Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings)?  loaded,TResult? Function( Map<String, HaEntity> entities,  Map<String, DeviceSettingsModel> settings,  String error)?  errorMessage,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that.entities,_that.settings);case Loading() when loading != null:
return loading(_that.entities,_that.settings);case Loaded() when loaded != null:
return loaded(_that.entities,_that.settings);case ErrorMessage() when errorMessage != null:
return errorMessage(_that.entities,_that.settings,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Initial with DiagnosticableTreeMixin implements DevicesState {
  const Initial(final  Map<String, HaEntity> entities, final  Map<String, DeviceSettingsModel> settings): _entities = entities,_settings = settings;
  

 final  Map<String, HaEntity> _entities;
@override Map<String, HaEntity> get entities {
  if (_entities is EqualUnmodifiableMapView) return _entities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_entities);
}

 final  Map<String, DeviceSettingsModel> _settings;
@override Map<String, DeviceSettingsModel> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}


/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialCopyWith<Initial> get copyWith => _$InitialCopyWithImpl<Initial>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesState.initial'))
    ..add(DiagnosticsProperty('entities', entities))..add(DiagnosticsProperty('settings', settings));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial&&const DeepCollectionEquality().equals(other._entities, _entities)&&const DeepCollectionEquality().equals(other._settings, _settings));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entities),const DeepCollectionEquality().hash(_settings));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesState.initial(entities: $entities, settings: $settings)';
}


}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res> implements $DevicesStateCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) = _$InitialCopyWithImpl;
@override @useResult
$Res call({
 Map<String, HaEntity> entities, Map<String, DeviceSettingsModel> settings
});




}
/// @nodoc
class _$InitialCopyWithImpl<$Res>
    implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entities = null,Object? settings = null,}) {
  return _then(Initial(
null == entities ? _self._entities : entities // ignore: cast_nullable_to_non_nullable
as Map<String, HaEntity>,null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, DeviceSettingsModel>,
  ));
}


}

/// @nodoc


class Loading with DiagnosticableTreeMixin implements DevicesState {
  const Loading(final  Map<String, HaEntity> entities, final  Map<String, DeviceSettingsModel> settings): _entities = entities,_settings = settings;
  

 final  Map<String, HaEntity> _entities;
@override Map<String, HaEntity> get entities {
  if (_entities is EqualUnmodifiableMapView) return _entities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_entities);
}

 final  Map<String, DeviceSettingsModel> _settings;
@override Map<String, DeviceSettingsModel> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}


/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadingCopyWith<Loading> get copyWith => _$LoadingCopyWithImpl<Loading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesState.loading'))
    ..add(DiagnosticsProperty('entities', entities))..add(DiagnosticsProperty('settings', settings));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading&&const DeepCollectionEquality().equals(other._entities, _entities)&&const DeepCollectionEquality().equals(other._settings, _settings));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entities),const DeepCollectionEquality().hash(_settings));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesState.loading(entities: $entities, settings: $settings)';
}


}

/// @nodoc
abstract mixin class $LoadingCopyWith<$Res> implements $DevicesStateCopyWith<$Res> {
  factory $LoadingCopyWith(Loading value, $Res Function(Loading) _then) = _$LoadingCopyWithImpl;
@override @useResult
$Res call({
 Map<String, HaEntity> entities, Map<String, DeviceSettingsModel> settings
});




}
/// @nodoc
class _$LoadingCopyWithImpl<$Res>
    implements $LoadingCopyWith<$Res> {
  _$LoadingCopyWithImpl(this._self, this._then);

  final Loading _self;
  final $Res Function(Loading) _then;

/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entities = null,Object? settings = null,}) {
  return _then(Loading(
null == entities ? _self._entities : entities // ignore: cast_nullable_to_non_nullable
as Map<String, HaEntity>,null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, DeviceSettingsModel>,
  ));
}


}

/// @nodoc


class Loaded with DiagnosticableTreeMixin implements DevicesState {
  const Loaded(final  Map<String, HaEntity> entities, final  Map<String, DeviceSettingsModel> settings): _entities = entities,_settings = settings;
  

 final  Map<String, HaEntity> _entities;
@override Map<String, HaEntity> get entities {
  if (_entities is EqualUnmodifiableMapView) return _entities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_entities);
}

 final  Map<String, DeviceSettingsModel> _settings;
@override Map<String, DeviceSettingsModel> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}


/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<Loaded> get copyWith => _$LoadedCopyWithImpl<Loaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesState.loaded'))
    ..add(DiagnosticsProperty('entities', entities))..add(DiagnosticsProperty('settings', settings));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded&&const DeepCollectionEquality().equals(other._entities, _entities)&&const DeepCollectionEquality().equals(other._settings, _settings));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entities),const DeepCollectionEquality().hash(_settings));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesState.loaded(entities: $entities, settings: $settings)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<$Res> implements $DevicesStateCopyWith<$Res> {
  factory $LoadedCopyWith(Loaded value, $Res Function(Loaded) _then) = _$LoadedCopyWithImpl;
@override @useResult
$Res call({
 Map<String, HaEntity> entities, Map<String, DeviceSettingsModel> settings
});




}
/// @nodoc
class _$LoadedCopyWithImpl<$Res>
    implements $LoadedCopyWith<$Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded _self;
  final $Res Function(Loaded) _then;

/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entities = null,Object? settings = null,}) {
  return _then(Loaded(
null == entities ? _self._entities : entities // ignore: cast_nullable_to_non_nullable
as Map<String, HaEntity>,null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, DeviceSettingsModel>,
  ));
}


}

/// @nodoc


class ErrorMessage with DiagnosticableTreeMixin implements DevicesState {
  const ErrorMessage(final  Map<String, HaEntity> entities, final  Map<String, DeviceSettingsModel> settings, this.error): _entities = entities,_settings = settings;
  

 final  Map<String, HaEntity> _entities;
@override Map<String, HaEntity> get entities {
  if (_entities is EqualUnmodifiableMapView) return _entities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_entities);
}

 final  Map<String, DeviceSettingsModel> _settings;
@override Map<String, DeviceSettingsModel> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}

 final  String error;

/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorMessageCopyWith<ErrorMessage> get copyWith => _$ErrorMessageCopyWithImpl<ErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'DevicesState.errorMessage'))
    ..add(DiagnosticsProperty('entities', entities))..add(DiagnosticsProperty('settings', settings))..add(DiagnosticsProperty('error', error));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorMessage&&const DeepCollectionEquality().equals(other._entities, _entities)&&const DeepCollectionEquality().equals(other._settings, _settings)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entities),const DeepCollectionEquality().hash(_settings),error);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'DevicesState.errorMessage(entities: $entities, settings: $settings, error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorMessageCopyWith<$Res> implements $DevicesStateCopyWith<$Res> {
  factory $ErrorMessageCopyWith(ErrorMessage value, $Res Function(ErrorMessage) _then) = _$ErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 Map<String, HaEntity> entities, Map<String, DeviceSettingsModel> settings, String error
});




}
/// @nodoc
class _$ErrorMessageCopyWithImpl<$Res>
    implements $ErrorMessageCopyWith<$Res> {
  _$ErrorMessageCopyWithImpl(this._self, this._then);

  final ErrorMessage _self;
  final $Res Function(ErrorMessage) _then;

/// Create a copy of DevicesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entities = null,Object? settings = null,Object? error = null,}) {
  return _then(ErrorMessage(
null == entities ? _self._entities : entities // ignore: cast_nullable_to_non_nullable
as Map<String, HaEntity>,null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, DeviceSettingsModel>,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
