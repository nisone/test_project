// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attempt_pin_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AttemptPinState implements DiagnosticableTreeMixin {

 int get attempts; DateTime? get lockedTill; bool get isLocked; int get waitTime;
/// Create a copy of AttemptPinState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttemptPinStateCopyWith<AttemptPinState> get copyWith => _$AttemptPinStateCopyWithImpl<AttemptPinState>(this as AttemptPinState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AttemptPinState'))
    ..add(DiagnosticsProperty('attempts', attempts))..add(DiagnosticsProperty('lockedTill', lockedTill))..add(DiagnosticsProperty('isLocked', isLocked))..add(DiagnosticsProperty('waitTime', waitTime));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttemptPinState&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.lockedTill, lockedTill) || other.lockedTill == lockedTill)&&(identical(other.isLocked, isLocked) || other.isLocked == isLocked)&&(identical(other.waitTime, waitTime) || other.waitTime == waitTime));
}


@override
int get hashCode => Object.hash(runtimeType,attempts,lockedTill,isLocked,waitTime);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AttemptPinState(attempts: $attempts, lockedTill: $lockedTill, isLocked: $isLocked, waitTime: $waitTime)';
}


}

/// @nodoc
abstract mixin class $AttemptPinStateCopyWith<$Res>  {
  factory $AttemptPinStateCopyWith(AttemptPinState value, $Res Function(AttemptPinState) _then) = _$AttemptPinStateCopyWithImpl;
@useResult
$Res call({
 int attempts, DateTime? lockedTill, bool isLocked, int waitTime
});




}
/// @nodoc
class _$AttemptPinStateCopyWithImpl<$Res>
    implements $AttemptPinStateCopyWith<$Res> {
  _$AttemptPinStateCopyWithImpl(this._self, this._then);

  final AttemptPinState _self;
  final $Res Function(AttemptPinState) _then;

/// Create a copy of AttemptPinState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attempts = null,Object? lockedTill = freezed,Object? isLocked = null,Object? waitTime = null,}) {
  return _then(_self.copyWith(
attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,lockedTill: freezed == lockedTill ? _self.lockedTill : lockedTill // ignore: cast_nullable_to_non_nullable
as DateTime?,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,waitTime: null == waitTime ? _self.waitTime : waitTime // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AttemptPinState].
extension AttemptPinStatePatterns on AttemptPinState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttemptPinState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttemptPinState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttemptPinState value)  $default,){
final _that = this;
switch (_that) {
case _AttemptPinState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttemptPinState value)?  $default,){
final _that = this;
switch (_that) {
case _AttemptPinState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int attempts,  DateTime? lockedTill,  bool isLocked,  int waitTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttemptPinState() when $default != null:
return $default(_that.attempts,_that.lockedTill,_that.isLocked,_that.waitTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int attempts,  DateTime? lockedTill,  bool isLocked,  int waitTime)  $default,) {final _that = this;
switch (_that) {
case _AttemptPinState():
return $default(_that.attempts,_that.lockedTill,_that.isLocked,_that.waitTime);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int attempts,  DateTime? lockedTill,  bool isLocked,  int waitTime)?  $default,) {final _that = this;
switch (_that) {
case _AttemptPinState() when $default != null:
return $default(_that.attempts,_that.lockedTill,_that.isLocked,_that.waitTime);case _:
  return null;

}
}

}

/// @nodoc


class _AttemptPinState with DiagnosticableTreeMixin implements AttemptPinState {
  const _AttemptPinState({this.attempts = 0, this.lockedTill = null, this.isLocked = false, this.waitTime = 0});
  

@override@JsonKey() final  int attempts;
@override@JsonKey() final  DateTime? lockedTill;
@override@JsonKey() final  bool isLocked;
@override@JsonKey() final  int waitTime;

/// Create a copy of AttemptPinState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttemptPinStateCopyWith<_AttemptPinState> get copyWith => __$AttemptPinStateCopyWithImpl<_AttemptPinState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AttemptPinState'))
    ..add(DiagnosticsProperty('attempts', attempts))..add(DiagnosticsProperty('lockedTill', lockedTill))..add(DiagnosticsProperty('isLocked', isLocked))..add(DiagnosticsProperty('waitTime', waitTime));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttemptPinState&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.lockedTill, lockedTill) || other.lockedTill == lockedTill)&&(identical(other.isLocked, isLocked) || other.isLocked == isLocked)&&(identical(other.waitTime, waitTime) || other.waitTime == waitTime));
}


@override
int get hashCode => Object.hash(runtimeType,attempts,lockedTill,isLocked,waitTime);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AttemptPinState(attempts: $attempts, lockedTill: $lockedTill, isLocked: $isLocked, waitTime: $waitTime)';
}


}

/// @nodoc
abstract mixin class _$AttemptPinStateCopyWith<$Res> implements $AttemptPinStateCopyWith<$Res> {
  factory _$AttemptPinStateCopyWith(_AttemptPinState value, $Res Function(_AttemptPinState) _then) = __$AttemptPinStateCopyWithImpl;
@override @useResult
$Res call({
 int attempts, DateTime? lockedTill, bool isLocked, int waitTime
});




}
/// @nodoc
class __$AttemptPinStateCopyWithImpl<$Res>
    implements _$AttemptPinStateCopyWith<$Res> {
  __$AttemptPinStateCopyWithImpl(this._self, this._then);

  final _AttemptPinState _self;
  final $Res Function(_AttemptPinState) _then;

/// Create a copy of AttemptPinState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attempts = null,Object? lockedTill = freezed,Object? isLocked = null,Object? waitTime = null,}) {
  return _then(_AttemptPinState(
attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,lockedTill: freezed == lockedTill ? _self.lockedTill : lockedTill // ignore: cast_nullable_to_non_nullable
as DateTime?,isLocked: null == isLocked ? _self.isLocked : isLocked // ignore: cast_nullable_to_non_nullable
as bool,waitTime: null == waitTime ? _self.waitTime : waitTime // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
