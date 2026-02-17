// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'foreground_task_banner_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ForegroundTaskBannerEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForegroundTaskBannerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForegroundTaskBannerEvent()';
}


}

/// @nodoc
class $ForegroundTaskBannerEventCopyWith<$Res>  {
$ForegroundTaskBannerEventCopyWith(ForegroundTaskBannerEvent _, $Res Function(ForegroundTaskBannerEvent) __);
}


/// Adds pattern-matching-related methods to [ForegroundTaskBannerEvent].
extension ForegroundTaskBannerEventPatterns on ForegroundTaskBannerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ShowBanner value)?  showBanner,TResult Function( _HideBanner value)?  hideBanner,TResult Function( _UpdateStatus value)?  updateStatus,TResult Function( _RetryTask value)?  retryTask,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShowBanner() when showBanner != null:
return showBanner(_that);case _HideBanner() when hideBanner != null:
return hideBanner(_that);case _UpdateStatus() when updateStatus != null:
return updateStatus(_that);case _RetryTask() when retryTask != null:
return retryTask(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ShowBanner value)  showBanner,required TResult Function( _HideBanner value)  hideBanner,required TResult Function( _UpdateStatus value)  updateStatus,required TResult Function( _RetryTask value)  retryTask,}){
final _that = this;
switch (_that) {
case _ShowBanner():
return showBanner(_that);case _HideBanner():
return hideBanner(_that);case _UpdateStatus():
return updateStatus(_that);case _RetryTask():
return retryTask(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ShowBanner value)?  showBanner,TResult? Function( _HideBanner value)?  hideBanner,TResult? Function( _UpdateStatus value)?  updateStatus,TResult? Function( _RetryTask value)?  retryTask,}){
final _that = this;
switch (_that) {
case _ShowBanner() when showBanner != null:
return showBanner(_that);case _HideBanner() when hideBanner != null:
return hideBanner(_that);case _UpdateStatus() when updateStatus != null:
return updateStatus(_that);case _RetryTask() when retryTask != null:
return retryTask(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  showBanner,TResult Function()?  hideBanner,TResult Function( ForegroundTaskStatus status)?  updateStatus,TResult Function()?  retryTask,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShowBanner() when showBanner != null:
return showBanner();case _HideBanner() when hideBanner != null:
return hideBanner();case _UpdateStatus() when updateStatus != null:
return updateStatus(_that.status);case _RetryTask() when retryTask != null:
return retryTask();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  showBanner,required TResult Function()  hideBanner,required TResult Function( ForegroundTaskStatus status)  updateStatus,required TResult Function()  retryTask,}) {final _that = this;
switch (_that) {
case _ShowBanner():
return showBanner();case _HideBanner():
return hideBanner();case _UpdateStatus():
return updateStatus(_that.status);case _RetryTask():
return retryTask();case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  showBanner,TResult? Function()?  hideBanner,TResult? Function( ForegroundTaskStatus status)?  updateStatus,TResult? Function()?  retryTask,}) {final _that = this;
switch (_that) {
case _ShowBanner() when showBanner != null:
return showBanner();case _HideBanner() when hideBanner != null:
return hideBanner();case _UpdateStatus() when updateStatus != null:
return updateStatus(_that.status);case _RetryTask() when retryTask != null:
return retryTask();case _:
  return null;

}
}

}

/// @nodoc


class _ShowBanner implements ForegroundTaskBannerEvent {
  const _ShowBanner();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShowBanner);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForegroundTaskBannerEvent.showBanner()';
}


}




/// @nodoc


class _HideBanner implements ForegroundTaskBannerEvent {
  const _HideBanner();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HideBanner);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForegroundTaskBannerEvent.hideBanner()';
}


}




/// @nodoc


class _UpdateStatus implements ForegroundTaskBannerEvent {
  const _UpdateStatus(this.status);
  

 final  ForegroundTaskStatus status;

/// Create a copy of ForegroundTaskBannerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateStatusCopyWith<_UpdateStatus> get copyWith => __$UpdateStatusCopyWithImpl<_UpdateStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateStatus&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'ForegroundTaskBannerEvent.updateStatus(status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateStatusCopyWith<$Res> implements $ForegroundTaskBannerEventCopyWith<$Res> {
  factory _$UpdateStatusCopyWith(_UpdateStatus value, $Res Function(_UpdateStatus) _then) = __$UpdateStatusCopyWithImpl;
@useResult
$Res call({
 ForegroundTaskStatus status
});


$ForegroundTaskStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$UpdateStatusCopyWithImpl<$Res>
    implements _$UpdateStatusCopyWith<$Res> {
  __$UpdateStatusCopyWithImpl(this._self, this._then);

  final _UpdateStatus _self;
  final $Res Function(_UpdateStatus) _then;

/// Create a copy of ForegroundTaskBannerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(_UpdateStatus(
null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ForegroundTaskStatus,
  ));
}

/// Create a copy of ForegroundTaskBannerEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ForegroundTaskStatusCopyWith<$Res> get status {
  
  return $ForegroundTaskStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

/// @nodoc


class _RetryTask implements ForegroundTaskBannerEvent {
  const _RetryTask();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RetryTask);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForegroundTaskBannerEvent.retryTask()';
}


}




/// @nodoc
mixin _$ForegroundTaskBannerState {

 bool get isVisible; ForegroundTaskStatus? get statusData;
/// Create a copy of ForegroundTaskBannerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForegroundTaskBannerStateCopyWith<ForegroundTaskBannerState> get copyWith => _$ForegroundTaskBannerStateCopyWithImpl<ForegroundTaskBannerState>(this as ForegroundTaskBannerState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForegroundTaskBannerState&&(identical(other.isVisible, isVisible) || other.isVisible == isVisible)&&(identical(other.statusData, statusData) || other.statusData == statusData));
}


@override
int get hashCode => Object.hash(runtimeType,isVisible,statusData);

@override
String toString() {
  return 'ForegroundTaskBannerState(isVisible: $isVisible, statusData: $statusData)';
}


}

/// @nodoc
abstract mixin class $ForegroundTaskBannerStateCopyWith<$Res>  {
  factory $ForegroundTaskBannerStateCopyWith(ForegroundTaskBannerState value, $Res Function(ForegroundTaskBannerState) _then) = _$ForegroundTaskBannerStateCopyWithImpl;
@useResult
$Res call({
 bool isVisible, ForegroundTaskStatus? statusData
});


$ForegroundTaskStatusCopyWith<$Res>? get statusData;

}
/// @nodoc
class _$ForegroundTaskBannerStateCopyWithImpl<$Res>
    implements $ForegroundTaskBannerStateCopyWith<$Res> {
  _$ForegroundTaskBannerStateCopyWithImpl(this._self, this._then);

  final ForegroundTaskBannerState _self;
  final $Res Function(ForegroundTaskBannerState) _then;

/// Create a copy of ForegroundTaskBannerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isVisible = null,Object? statusData = freezed,}) {
  return _then(_self.copyWith(
isVisible: null == isVisible ? _self.isVisible : isVisible // ignore: cast_nullable_to_non_nullable
as bool,statusData: freezed == statusData ? _self.statusData : statusData // ignore: cast_nullable_to_non_nullable
as ForegroundTaskStatus?,
  ));
}
/// Create a copy of ForegroundTaskBannerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ForegroundTaskStatusCopyWith<$Res>? get statusData {
    if (_self.statusData == null) {
    return null;
  }

  return $ForegroundTaskStatusCopyWith<$Res>(_self.statusData!, (value) {
    return _then(_self.copyWith(statusData: value));
  });
}
}


/// Adds pattern-matching-related methods to [ForegroundTaskBannerState].
extension ForegroundTaskBannerStatePatterns on ForegroundTaskBannerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForegroundTaskBannerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForegroundTaskBannerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForegroundTaskBannerState value)  $default,){
final _that = this;
switch (_that) {
case _ForegroundTaskBannerState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForegroundTaskBannerState value)?  $default,){
final _that = this;
switch (_that) {
case _ForegroundTaskBannerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isVisible,  ForegroundTaskStatus? statusData)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForegroundTaskBannerState() when $default != null:
return $default(_that.isVisible,_that.statusData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isVisible,  ForegroundTaskStatus? statusData)  $default,) {final _that = this;
switch (_that) {
case _ForegroundTaskBannerState():
return $default(_that.isVisible,_that.statusData);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isVisible,  ForegroundTaskStatus? statusData)?  $default,) {final _that = this;
switch (_that) {
case _ForegroundTaskBannerState() when $default != null:
return $default(_that.isVisible,_that.statusData);case _:
  return null;

}
}

}

/// @nodoc


class _ForegroundTaskBannerState implements ForegroundTaskBannerState {
  const _ForegroundTaskBannerState({this.isVisible = false, this.statusData});
  

@override@JsonKey() final  bool isVisible;
@override final  ForegroundTaskStatus? statusData;

/// Create a copy of ForegroundTaskBannerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForegroundTaskBannerStateCopyWith<_ForegroundTaskBannerState> get copyWith => __$ForegroundTaskBannerStateCopyWithImpl<_ForegroundTaskBannerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForegroundTaskBannerState&&(identical(other.isVisible, isVisible) || other.isVisible == isVisible)&&(identical(other.statusData, statusData) || other.statusData == statusData));
}


@override
int get hashCode => Object.hash(runtimeType,isVisible,statusData);

@override
String toString() {
  return 'ForegroundTaskBannerState(isVisible: $isVisible, statusData: $statusData)';
}


}

/// @nodoc
abstract mixin class _$ForegroundTaskBannerStateCopyWith<$Res> implements $ForegroundTaskBannerStateCopyWith<$Res> {
  factory _$ForegroundTaskBannerStateCopyWith(_ForegroundTaskBannerState value, $Res Function(_ForegroundTaskBannerState) _then) = __$ForegroundTaskBannerStateCopyWithImpl;
@override @useResult
$Res call({
 bool isVisible, ForegroundTaskStatus? statusData
});


@override $ForegroundTaskStatusCopyWith<$Res>? get statusData;

}
/// @nodoc
class __$ForegroundTaskBannerStateCopyWithImpl<$Res>
    implements _$ForegroundTaskBannerStateCopyWith<$Res> {
  __$ForegroundTaskBannerStateCopyWithImpl(this._self, this._then);

  final _ForegroundTaskBannerState _self;
  final $Res Function(_ForegroundTaskBannerState) _then;

/// Create a copy of ForegroundTaskBannerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isVisible = null,Object? statusData = freezed,}) {
  return _then(_ForegroundTaskBannerState(
isVisible: null == isVisible ? _self.isVisible : isVisible // ignore: cast_nullable_to_non_nullable
as bool,statusData: freezed == statusData ? _self.statusData : statusData // ignore: cast_nullable_to_non_nullable
as ForegroundTaskStatus?,
  ));
}

/// Create a copy of ForegroundTaskBannerState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ForegroundTaskStatusCopyWith<$Res>? get statusData {
    if (_self.statusData == null) {
    return null;
  }

  return $ForegroundTaskStatusCopyWith<$Res>(_self.statusData!, (value) {
    return _then(_self.copyWith(statusData: value));
  });
}
}

// dart format on
