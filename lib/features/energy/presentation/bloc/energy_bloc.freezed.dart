// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'energy_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EnergyEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnergyEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyEvent()';
}


}

/// @nodoc
class $EnergyEventCopyWith<$Res>  {
$EnergyEventCopyWith(EnergyEvent _, $Res Function(EnergyEvent) __);
}


/// Adds pattern-matching-related methods to [EnergyEvent].
extension EnergyEventPatterns on EnergyEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Init value)?  init,TResult Function( _SetKind value)?  setKind,TResult Function( _Previous value)?  previous,TResult Function( _Next value)?  next,TResult Function( _Refresh value)?  refresh,TResult Function( _ToggleIncluded value)?  toggleIncluded,TResult Function( _SetPrice value)?  setPrice,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _SetKind() when setKind != null:
return setKind(_that);case _Previous() when previous != null:
return previous(_that);case _Next() when next != null:
return next(_that);case _Refresh() when refresh != null:
return refresh(_that);case _ToggleIncluded() when toggleIncluded != null:
return toggleIncluded(_that);case _SetPrice() when setPrice != null:
return setPrice(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Init value)  init,required TResult Function( _SetKind value)  setKind,required TResult Function( _Previous value)  previous,required TResult Function( _Next value)  next,required TResult Function( _Refresh value)  refresh,required TResult Function( _ToggleIncluded value)  toggleIncluded,required TResult Function( _SetPrice value)  setPrice,}){
final _that = this;
switch (_that) {
case _Init():
return init(_that);case _SetKind():
return setKind(_that);case _Previous():
return previous(_that);case _Next():
return next(_that);case _Refresh():
return refresh(_that);case _ToggleIncluded():
return toggleIncluded(_that);case _SetPrice():
return setPrice(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Init value)?  init,TResult? Function( _SetKind value)?  setKind,TResult? Function( _Previous value)?  previous,TResult? Function( _Next value)?  next,TResult? Function( _Refresh value)?  refresh,TResult? Function( _ToggleIncluded value)?  toggleIncluded,TResult? Function( _SetPrice value)?  setPrice,}){
final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that);case _SetKind() when setKind != null:
return setKind(_that);case _Previous() when previous != null:
return previous(_that);case _Next() when next != null:
return next(_that);case _Refresh() when refresh != null:
return refresh(_that);case _ToggleIncluded() when toggleIncluded != null:
return toggleIncluded(_that);case _SetPrice() when setPrice != null:
return setPrice(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<EnergyMeter> meters,  EnergyPeriodKind kind)?  init,TResult Function( EnergyPeriodKind kind)?  setKind,TResult Function()?  previous,TResult Function()?  next,TResult Function()?  refresh,TResult Function( String sensorId)?  toggleIncluded,TResult Function( double agorotPerKwh)?  setPrice,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that.meters,_that.kind);case _SetKind() when setKind != null:
return setKind(_that.kind);case _Previous() when previous != null:
return previous();case _Next() when next != null:
return next();case _Refresh() when refresh != null:
return refresh();case _ToggleIncluded() when toggleIncluded != null:
return toggleIncluded(_that.sensorId);case _SetPrice() when setPrice != null:
return setPrice(_that.agorotPerKwh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<EnergyMeter> meters,  EnergyPeriodKind kind)  init,required TResult Function( EnergyPeriodKind kind)  setKind,required TResult Function()  previous,required TResult Function()  next,required TResult Function()  refresh,required TResult Function( String sensorId)  toggleIncluded,required TResult Function( double agorotPerKwh)  setPrice,}) {final _that = this;
switch (_that) {
case _Init():
return init(_that.meters,_that.kind);case _SetKind():
return setKind(_that.kind);case _Previous():
return previous();case _Next():
return next();case _Refresh():
return refresh();case _ToggleIncluded():
return toggleIncluded(_that.sensorId);case _SetPrice():
return setPrice(_that.agorotPerKwh);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<EnergyMeter> meters,  EnergyPeriodKind kind)?  init,TResult? Function( EnergyPeriodKind kind)?  setKind,TResult? Function()?  previous,TResult? Function()?  next,TResult? Function()?  refresh,TResult? Function( String sensorId)?  toggleIncluded,TResult? Function( double agorotPerKwh)?  setPrice,}) {final _that = this;
switch (_that) {
case _Init() when init != null:
return init(_that.meters,_that.kind);case _SetKind() when setKind != null:
return setKind(_that.kind);case _Previous() when previous != null:
return previous();case _Next() when next != null:
return next();case _Refresh() when refresh != null:
return refresh();case _ToggleIncluded() when toggleIncluded != null:
return toggleIncluded(_that.sensorId);case _SetPrice() when setPrice != null:
return setPrice(_that.agorotPerKwh);case _:
  return null;

}
}

}

/// @nodoc


class _Init with DiagnosticableTreeMixin implements EnergyEvent {
  const _Init(final  List<EnergyMeter> meters, {this.kind = EnergyPeriodKind.month}): _meters = meters;
  

 final  List<EnergyMeter> _meters;
 List<EnergyMeter> get meters {
  if (_meters is EqualUnmodifiableListView) return _meters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meters);
}

@JsonKey() final  EnergyPeriodKind kind;

/// Create a copy of EnergyEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitCopyWith<_Init> get copyWith => __$InitCopyWithImpl<_Init>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyEvent.init'))
    ..add(DiagnosticsProperty('meters', meters))..add(DiagnosticsProperty('kind', kind));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Init&&const DeepCollectionEquality().equals(other._meters, _meters)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_meters),kind);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyEvent.init(meters: $meters, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$InitCopyWith<$Res> implements $EnergyEventCopyWith<$Res> {
  factory _$InitCopyWith(_Init value, $Res Function(_Init) _then) = __$InitCopyWithImpl;
@useResult
$Res call({
 List<EnergyMeter> meters, EnergyPeriodKind kind
});




}
/// @nodoc
class __$InitCopyWithImpl<$Res>
    implements _$InitCopyWith<$Res> {
  __$InitCopyWithImpl(this._self, this._then);

  final _Init _self;
  final $Res Function(_Init) _then;

/// Create a copy of EnergyEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? meters = null,Object? kind = null,}) {
  return _then(_Init(
null == meters ? _self._meters : meters // ignore: cast_nullable_to_non_nullable
as List<EnergyMeter>,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EnergyPeriodKind,
  ));
}


}

/// @nodoc


class _SetKind with DiagnosticableTreeMixin implements EnergyEvent {
  const _SetKind(this.kind);
  

 final  EnergyPeriodKind kind;

/// Create a copy of EnergyEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetKindCopyWith<_SetKind> get copyWith => __$SetKindCopyWithImpl<_SetKind>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyEvent.setKind'))
    ..add(DiagnosticsProperty('kind', kind));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetKind&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode => Object.hash(runtimeType,kind);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyEvent.setKind(kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$SetKindCopyWith<$Res> implements $EnergyEventCopyWith<$Res> {
  factory _$SetKindCopyWith(_SetKind value, $Res Function(_SetKind) _then) = __$SetKindCopyWithImpl;
@useResult
$Res call({
 EnergyPeriodKind kind
});




}
/// @nodoc
class __$SetKindCopyWithImpl<$Res>
    implements _$SetKindCopyWith<$Res> {
  __$SetKindCopyWithImpl(this._self, this._then);

  final _SetKind _self;
  final $Res Function(_SetKind) _then;

/// Create a copy of EnergyEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,}) {
  return _then(_SetKind(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EnergyPeriodKind,
  ));
}


}

/// @nodoc


class _Previous with DiagnosticableTreeMixin implements EnergyEvent {
  const _Previous();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyEvent.previous'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Previous);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyEvent.previous()';
}


}




/// @nodoc


class _Next with DiagnosticableTreeMixin implements EnergyEvent {
  const _Next();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyEvent.next'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Next);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyEvent.next()';
}


}




/// @nodoc


class _Refresh with DiagnosticableTreeMixin implements EnergyEvent {
  const _Refresh();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyEvent.refresh'))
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
  return 'EnergyEvent.refresh()';
}


}




/// @nodoc


class _ToggleIncluded with DiagnosticableTreeMixin implements EnergyEvent {
  const _ToggleIncluded(this.sensorId);
  

 final  String sensorId;

/// Create a copy of EnergyEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleIncludedCopyWith<_ToggleIncluded> get copyWith => __$ToggleIncludedCopyWithImpl<_ToggleIncluded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyEvent.toggleIncluded'))
    ..add(DiagnosticsProperty('sensorId', sensorId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleIncluded&&(identical(other.sensorId, sensorId) || other.sensorId == sensorId));
}


@override
int get hashCode => Object.hash(runtimeType,sensorId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyEvent.toggleIncluded(sensorId: $sensorId)';
}


}

/// @nodoc
abstract mixin class _$ToggleIncludedCopyWith<$Res> implements $EnergyEventCopyWith<$Res> {
  factory _$ToggleIncludedCopyWith(_ToggleIncluded value, $Res Function(_ToggleIncluded) _then) = __$ToggleIncludedCopyWithImpl;
@useResult
$Res call({
 String sensorId
});




}
/// @nodoc
class __$ToggleIncludedCopyWithImpl<$Res>
    implements _$ToggleIncludedCopyWith<$Res> {
  __$ToggleIncludedCopyWithImpl(this._self, this._then);

  final _ToggleIncluded _self;
  final $Res Function(_ToggleIncluded) _then;

/// Create a copy of EnergyEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sensorId = null,}) {
  return _then(_ToggleIncluded(
null == sensorId ? _self.sensorId : sensorId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SetPrice with DiagnosticableTreeMixin implements EnergyEvent {
  const _SetPrice(this.agorotPerKwh);
  

 final  double agorotPerKwh;

/// Create a copy of EnergyEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetPriceCopyWith<_SetPrice> get copyWith => __$SetPriceCopyWithImpl<_SetPrice>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyEvent.setPrice'))
    ..add(DiagnosticsProperty('agorotPerKwh', agorotPerKwh));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetPrice&&(identical(other.agorotPerKwh, agorotPerKwh) || other.agorotPerKwh == agorotPerKwh));
}


@override
int get hashCode => Object.hash(runtimeType,agorotPerKwh);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyEvent.setPrice(agorotPerKwh: $agorotPerKwh)';
}


}

/// @nodoc
abstract mixin class _$SetPriceCopyWith<$Res> implements $EnergyEventCopyWith<$Res> {
  factory _$SetPriceCopyWith(_SetPrice value, $Res Function(_SetPrice) _then) = __$SetPriceCopyWithImpl;
@useResult
$Res call({
 double agorotPerKwh
});




}
/// @nodoc
class __$SetPriceCopyWithImpl<$Res>
    implements _$SetPriceCopyWith<$Res> {
  __$SetPriceCopyWithImpl(this._self, this._then);

  final _SetPrice _self;
  final $Res Function(_SetPrice) _then;

/// Create a copy of EnergyEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? agorotPerKwh = null,}) {
  return _then(_SetPrice(
null == agorotPerKwh ? _self.agorotPerKwh : agorotPerKwh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$EnergyState implements DiagnosticableTreeMixin {

 EnergyPeriod get period; UsageReport? get report; double get agorotPerKwh;
/// Create a copy of EnergyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnergyStateCopyWith<EnergyState> get copyWith => _$EnergyStateCopyWithImpl<EnergyState>(this as EnergyState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyState'))
    ..add(DiagnosticsProperty('period', period))..add(DiagnosticsProperty('report', report))..add(DiagnosticsProperty('agorotPerKwh', agorotPerKwh));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnergyState&&(identical(other.period, period) || other.period == period)&&(identical(other.report, report) || other.report == report)&&(identical(other.agorotPerKwh, agorotPerKwh) || other.agorotPerKwh == agorotPerKwh));
}


@override
int get hashCode => Object.hash(runtimeType,period,report,agorotPerKwh);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyState(period: $period, report: $report, agorotPerKwh: $agorotPerKwh)';
}


}

/// @nodoc
abstract mixin class $EnergyStateCopyWith<$Res>  {
  factory $EnergyStateCopyWith(EnergyState value, $Res Function(EnergyState) _then) = _$EnergyStateCopyWithImpl;
@useResult
$Res call({
 EnergyPeriod period, UsageReport? report, double agorotPerKwh
});




}
/// @nodoc
class _$EnergyStateCopyWithImpl<$Res>
    implements $EnergyStateCopyWith<$Res> {
  _$EnergyStateCopyWithImpl(this._self, this._then);

  final EnergyState _self;
  final $Res Function(EnergyState) _then;

/// Create a copy of EnergyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? report = freezed,Object? agorotPerKwh = null,}) {
  return _then(_self.copyWith(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as EnergyPeriod,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as UsageReport?,agorotPerKwh: null == agorotPerKwh ? _self.agorotPerKwh : agorotPerKwh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [EnergyState].
extension EnergyStatePatterns on EnergyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EnergyLoading value)?  loading,TResult Function( EnergyLoaded value)?  loaded,TResult Function( EnergyErrorMessage value)?  errorMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EnergyLoading() when loading != null:
return loading(_that);case EnergyLoaded() when loaded != null:
return loaded(_that);case EnergyErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EnergyLoading value)  loading,required TResult Function( EnergyLoaded value)  loaded,required TResult Function( EnergyErrorMessage value)  errorMessage,}){
final _that = this;
switch (_that) {
case EnergyLoading():
return loading(_that);case EnergyLoaded():
return loaded(_that);case EnergyErrorMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EnergyLoading value)?  loading,TResult? Function( EnergyLoaded value)?  loaded,TResult? Function( EnergyErrorMessage value)?  errorMessage,}){
final _that = this;
switch (_that) {
case EnergyLoading() when loading != null:
return loading(_that);case EnergyLoaded() when loaded != null:
return loaded(_that);case EnergyErrorMessage() when errorMessage != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( EnergyPeriod period,  UsageReport? report,  double agorotPerKwh)?  loading,TResult Function( EnergyPeriod period,  UsageReport? report,  double agorotPerKwh)?  loaded,TResult Function( EnergyPeriod period,  UsageReport? report,  double agorotPerKwh,  String error)?  errorMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EnergyLoading() when loading != null:
return loading(_that.period,_that.report,_that.agorotPerKwh);case EnergyLoaded() when loaded != null:
return loaded(_that.period,_that.report,_that.agorotPerKwh);case EnergyErrorMessage() when errorMessage != null:
return errorMessage(_that.period,_that.report,_that.agorotPerKwh,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( EnergyPeriod period,  UsageReport? report,  double agorotPerKwh)  loading,required TResult Function( EnergyPeriod period,  UsageReport? report,  double agorotPerKwh)  loaded,required TResult Function( EnergyPeriod period,  UsageReport? report,  double agorotPerKwh,  String error)  errorMessage,}) {final _that = this;
switch (_that) {
case EnergyLoading():
return loading(_that.period,_that.report,_that.agorotPerKwh);case EnergyLoaded():
return loaded(_that.period,_that.report,_that.agorotPerKwh);case EnergyErrorMessage():
return errorMessage(_that.period,_that.report,_that.agorotPerKwh,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( EnergyPeriod period,  UsageReport? report,  double agorotPerKwh)?  loading,TResult? Function( EnergyPeriod period,  UsageReport? report,  double agorotPerKwh)?  loaded,TResult? Function( EnergyPeriod period,  UsageReport? report,  double agorotPerKwh,  String error)?  errorMessage,}) {final _that = this;
switch (_that) {
case EnergyLoading() when loading != null:
return loading(_that.period,_that.report,_that.agorotPerKwh);case EnergyLoaded() when loaded != null:
return loaded(_that.period,_that.report,_that.agorotPerKwh);case EnergyErrorMessage() when errorMessage != null:
return errorMessage(_that.period,_that.report,_that.agorotPerKwh,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class EnergyLoading with DiagnosticableTreeMixin implements EnergyState {
  const EnergyLoading(this.period, this.report, this.agorotPerKwh);
  

@override final  EnergyPeriod period;
@override final  UsageReport? report;
@override final  double agorotPerKwh;

/// Create a copy of EnergyState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnergyLoadingCopyWith<EnergyLoading> get copyWith => _$EnergyLoadingCopyWithImpl<EnergyLoading>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyState.loading'))
    ..add(DiagnosticsProperty('period', period))..add(DiagnosticsProperty('report', report))..add(DiagnosticsProperty('agorotPerKwh', agorotPerKwh));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnergyLoading&&(identical(other.period, period) || other.period == period)&&(identical(other.report, report) || other.report == report)&&(identical(other.agorotPerKwh, agorotPerKwh) || other.agorotPerKwh == agorotPerKwh));
}


@override
int get hashCode => Object.hash(runtimeType,period,report,agorotPerKwh);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyState.loading(period: $period, report: $report, agorotPerKwh: $agorotPerKwh)';
}


}

/// @nodoc
abstract mixin class $EnergyLoadingCopyWith<$Res> implements $EnergyStateCopyWith<$Res> {
  factory $EnergyLoadingCopyWith(EnergyLoading value, $Res Function(EnergyLoading) _then) = _$EnergyLoadingCopyWithImpl;
@override @useResult
$Res call({
 EnergyPeriod period, UsageReport? report, double agorotPerKwh
});




}
/// @nodoc
class _$EnergyLoadingCopyWithImpl<$Res>
    implements $EnergyLoadingCopyWith<$Res> {
  _$EnergyLoadingCopyWithImpl(this._self, this._then);

  final EnergyLoading _self;
  final $Res Function(EnergyLoading) _then;

/// Create a copy of EnergyState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? report = freezed,Object? agorotPerKwh = null,}) {
  return _then(EnergyLoading(
null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as EnergyPeriod,freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as UsageReport?,null == agorotPerKwh ? _self.agorotPerKwh : agorotPerKwh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class EnergyLoaded with DiagnosticableTreeMixin implements EnergyState {
  const EnergyLoaded(this.period, this.report, this.agorotPerKwh);
  

@override final  EnergyPeriod period;
@override final  UsageReport? report;
@override final  double agorotPerKwh;

/// Create a copy of EnergyState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnergyLoadedCopyWith<EnergyLoaded> get copyWith => _$EnergyLoadedCopyWithImpl<EnergyLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyState.loaded'))
    ..add(DiagnosticsProperty('period', period))..add(DiagnosticsProperty('report', report))..add(DiagnosticsProperty('agorotPerKwh', agorotPerKwh));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnergyLoaded&&(identical(other.period, period) || other.period == period)&&(identical(other.report, report) || other.report == report)&&(identical(other.agorotPerKwh, agorotPerKwh) || other.agorotPerKwh == agorotPerKwh));
}


@override
int get hashCode => Object.hash(runtimeType,period,report,agorotPerKwh);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyState.loaded(period: $period, report: $report, agorotPerKwh: $agorotPerKwh)';
}


}

/// @nodoc
abstract mixin class $EnergyLoadedCopyWith<$Res> implements $EnergyStateCopyWith<$Res> {
  factory $EnergyLoadedCopyWith(EnergyLoaded value, $Res Function(EnergyLoaded) _then) = _$EnergyLoadedCopyWithImpl;
@override @useResult
$Res call({
 EnergyPeriod period, UsageReport? report, double agorotPerKwh
});




}
/// @nodoc
class _$EnergyLoadedCopyWithImpl<$Res>
    implements $EnergyLoadedCopyWith<$Res> {
  _$EnergyLoadedCopyWithImpl(this._self, this._then);

  final EnergyLoaded _self;
  final $Res Function(EnergyLoaded) _then;

/// Create a copy of EnergyState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? report = freezed,Object? agorotPerKwh = null,}) {
  return _then(EnergyLoaded(
null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as EnergyPeriod,freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as UsageReport?,null == agorotPerKwh ? _self.agorotPerKwh : agorotPerKwh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class EnergyErrorMessage with DiagnosticableTreeMixin implements EnergyState {
  const EnergyErrorMessage(this.period, this.report, this.agorotPerKwh, this.error);
  

@override final  EnergyPeriod period;
@override final  UsageReport? report;
@override final  double agorotPerKwh;
 final  String error;

/// Create a copy of EnergyState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnergyErrorMessageCopyWith<EnergyErrorMessage> get copyWith => _$EnergyErrorMessageCopyWithImpl<EnergyErrorMessage>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'EnergyState.errorMessage'))
    ..add(DiagnosticsProperty('period', period))..add(DiagnosticsProperty('report', report))..add(DiagnosticsProperty('agorotPerKwh', agorotPerKwh))..add(DiagnosticsProperty('error', error));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnergyErrorMessage&&(identical(other.period, period) || other.period == period)&&(identical(other.report, report) || other.report == report)&&(identical(other.agorotPerKwh, agorotPerKwh) || other.agorotPerKwh == agorotPerKwh)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,period,report,agorotPerKwh,error);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'EnergyState.errorMessage(period: $period, report: $report, agorotPerKwh: $agorotPerKwh, error: $error)';
}


}

/// @nodoc
abstract mixin class $EnergyErrorMessageCopyWith<$Res> implements $EnergyStateCopyWith<$Res> {
  factory $EnergyErrorMessageCopyWith(EnergyErrorMessage value, $Res Function(EnergyErrorMessage) _then) = _$EnergyErrorMessageCopyWithImpl;
@override @useResult
$Res call({
 EnergyPeriod period, UsageReport? report, double agorotPerKwh, String error
});




}
/// @nodoc
class _$EnergyErrorMessageCopyWithImpl<$Res>
    implements $EnergyErrorMessageCopyWith<$Res> {
  _$EnergyErrorMessageCopyWithImpl(this._self, this._then);

  final EnergyErrorMessage _self;
  final $Res Function(EnergyErrorMessage) _then;

/// Create a copy of EnergyState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? report = freezed,Object? agorotPerKwh = null,Object? error = null,}) {
  return _then(EnergyErrorMessage(
null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as EnergyPeriod,freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as UsageReport?,null == agorotPerKwh ? _self.agorotPerKwh : agorotPerKwh // ignore: cast_nullable_to_non_nullable
as double,null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
