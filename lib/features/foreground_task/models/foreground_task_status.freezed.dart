// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'foreground_task_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ForegroundTaskStatus {

 BannerType get type; String get taskId; String get status; double get progress; String get message;
/// Create a copy of ForegroundTaskStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForegroundTaskStatusCopyWith<ForegroundTaskStatus> get copyWith => _$ForegroundTaskStatusCopyWithImpl<ForegroundTaskStatus>(this as ForegroundTaskStatus, _$identity);

  /// Serializes this ForegroundTaskStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForegroundTaskStatus&&(identical(other.type, type) || other.type == type)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,taskId,status,progress,message);

@override
String toString() {
  return 'ForegroundTaskStatus(type: $type, taskId: $taskId, status: $status, progress: $progress, message: $message)';
}


}

/// @nodoc
abstract mixin class $ForegroundTaskStatusCopyWith<$Res>  {
  factory $ForegroundTaskStatusCopyWith(ForegroundTaskStatus value, $Res Function(ForegroundTaskStatus) _then) = _$ForegroundTaskStatusCopyWithImpl;
@useResult
$Res call({
 BannerType type, String taskId, String status, double progress, String message
});




}
/// @nodoc
class _$ForegroundTaskStatusCopyWithImpl<$Res>
    implements $ForegroundTaskStatusCopyWith<$Res> {
  _$ForegroundTaskStatusCopyWithImpl(this._self, this._then);

  final ForegroundTaskStatus _self;
  final $Res Function(ForegroundTaskStatus) _then;

/// Create a copy of ForegroundTaskStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? taskId = null,Object? status = null,Object? progress = null,Object? message = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as BannerType,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ForegroundTaskStatus].
extension ForegroundTaskStatusPatterns on ForegroundTaskStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ForegroundTaskStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ForegroundTaskStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ForegroundTaskStatus value)  $default,){
final _that = this;
switch (_that) {
case _ForegroundTaskStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ForegroundTaskStatus value)?  $default,){
final _that = this;
switch (_that) {
case _ForegroundTaskStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BannerType type,  String taskId,  String status,  double progress,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ForegroundTaskStatus() when $default != null:
return $default(_that.type,_that.taskId,_that.status,_that.progress,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BannerType type,  String taskId,  String status,  double progress,  String message)  $default,) {final _that = this;
switch (_that) {
case _ForegroundTaskStatus():
return $default(_that.type,_that.taskId,_that.status,_that.progress,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BannerType type,  String taskId,  String status,  double progress,  String message)?  $default,) {final _that = this;
switch (_that) {
case _ForegroundTaskStatus() when $default != null:
return $default(_that.type,_that.taskId,_that.status,_that.progress,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ForegroundTaskStatus implements ForegroundTaskStatus {
  const _ForegroundTaskStatus({this.type = BannerType.post, required this.taskId, required this.status, this.progress = 0.0, required this.message});
  factory _ForegroundTaskStatus.fromJson(Map<String, dynamic> json) => _$ForegroundTaskStatusFromJson(json);

@override@JsonKey() final  BannerType type;
@override final  String taskId;
@override final  String status;
@override@JsonKey() final  double progress;
@override final  String message;

/// Create a copy of ForegroundTaskStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForegroundTaskStatusCopyWith<_ForegroundTaskStatus> get copyWith => __$ForegroundTaskStatusCopyWithImpl<_ForegroundTaskStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ForegroundTaskStatusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForegroundTaskStatus&&(identical(other.type, type) || other.type == type)&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.status, status) || other.status == status)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,taskId,status,progress,message);

@override
String toString() {
  return 'ForegroundTaskStatus(type: $type, taskId: $taskId, status: $status, progress: $progress, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ForegroundTaskStatusCopyWith<$Res> implements $ForegroundTaskStatusCopyWith<$Res> {
  factory _$ForegroundTaskStatusCopyWith(_ForegroundTaskStatus value, $Res Function(_ForegroundTaskStatus) _then) = __$ForegroundTaskStatusCopyWithImpl;
@override @useResult
$Res call({
 BannerType type, String taskId, String status, double progress, String message
});




}
/// @nodoc
class __$ForegroundTaskStatusCopyWithImpl<$Res>
    implements _$ForegroundTaskStatusCopyWith<$Res> {
  __$ForegroundTaskStatusCopyWithImpl(this._self, this._then);

  final _ForegroundTaskStatus _self;
  final $Res Function(_ForegroundTaskStatus) _then;

/// Create a copy of ForegroundTaskStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? taskId = null,Object? status = null,Object? progress = null,Object? message = null,}) {
  return _then(_ForegroundTaskStatus(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as BannerType,taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
