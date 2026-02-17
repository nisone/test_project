// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent()';
}


}

/// @nodoc
class $NotificationEventCopyWith<$Res>  {
$NotificationEventCopyWith(NotificationEvent _, $Res Function(NotificationEvent) __);
}


/// Adds pattern-matching-related methods to [NotificationEvent].
extension NotificationEventPatterns on NotificationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CategoryChanged value)?  categoryChanged,TResult Function( _MarkAsRead value)?  markAsRead,TResult Function( _MarkAllAsRead value)?  markAllAsRead,TResult Function( _DeleteNotification value)?  deleteNotification,TResult Function( _UpdateUnreadNotificationCount value)?  updateUnreadNotificationCount,TResult Function( _Refresh value)?  refresh,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryChanged() when categoryChanged != null:
return categoryChanged(_that);case _MarkAsRead() when markAsRead != null:
return markAsRead(_that);case _MarkAllAsRead() when markAllAsRead != null:
return markAllAsRead(_that);case _DeleteNotification() when deleteNotification != null:
return deleteNotification(_that);case _UpdateUnreadNotificationCount() when updateUnreadNotificationCount != null:
return updateUnreadNotificationCount(_that);case _Refresh() when refresh != null:
return refresh(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CategoryChanged value)  categoryChanged,required TResult Function( _MarkAsRead value)  markAsRead,required TResult Function( _MarkAllAsRead value)  markAllAsRead,required TResult Function( _DeleteNotification value)  deleteNotification,required TResult Function( _UpdateUnreadNotificationCount value)  updateUnreadNotificationCount,required TResult Function( _Refresh value)  refresh,}){
final _that = this;
switch (_that) {
case _CategoryChanged():
return categoryChanged(_that);case _MarkAsRead():
return markAsRead(_that);case _MarkAllAsRead():
return markAllAsRead(_that);case _DeleteNotification():
return deleteNotification(_that);case _UpdateUnreadNotificationCount():
return updateUnreadNotificationCount(_that);case _Refresh():
return refresh(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CategoryChanged value)?  categoryChanged,TResult? Function( _MarkAsRead value)?  markAsRead,TResult? Function( _MarkAllAsRead value)?  markAllAsRead,TResult? Function( _DeleteNotification value)?  deleteNotification,TResult? Function( _UpdateUnreadNotificationCount value)?  updateUnreadNotificationCount,TResult? Function( _Refresh value)?  refresh,}){
final _that = this;
switch (_that) {
case _CategoryChanged() when categoryChanged != null:
return categoryChanged(_that);case _MarkAsRead() when markAsRead != null:
return markAsRead(_that);case _MarkAllAsRead() when markAllAsRead != null:
return markAllAsRead(_that);case _DeleteNotification() when deleteNotification != null:
return deleteNotification(_that);case _UpdateUnreadNotificationCount() when updateUnreadNotificationCount != null:
return updateUnreadNotificationCount(_that);case _Refresh() when refresh != null:
return refresh(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int index)?  categoryChanged,TResult Function( String notificationId)?  markAsRead,TResult Function()?  markAllAsRead,TResult Function( String notificationId)?  deleteNotification,TResult Function()?  updateUnreadNotificationCount,TResult Function()?  refresh,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryChanged() when categoryChanged != null:
return categoryChanged(_that.index);case _MarkAsRead() when markAsRead != null:
return markAsRead(_that.notificationId);case _MarkAllAsRead() when markAllAsRead != null:
return markAllAsRead();case _DeleteNotification() when deleteNotification != null:
return deleteNotification(_that.notificationId);case _UpdateUnreadNotificationCount() when updateUnreadNotificationCount != null:
return updateUnreadNotificationCount();case _Refresh() when refresh != null:
return refresh();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int index)  categoryChanged,required TResult Function( String notificationId)  markAsRead,required TResult Function()  markAllAsRead,required TResult Function( String notificationId)  deleteNotification,required TResult Function()  updateUnreadNotificationCount,required TResult Function()  refresh,}) {final _that = this;
switch (_that) {
case _CategoryChanged():
return categoryChanged(_that.index);case _MarkAsRead():
return markAsRead(_that.notificationId);case _MarkAllAsRead():
return markAllAsRead();case _DeleteNotification():
return deleteNotification(_that.notificationId);case _UpdateUnreadNotificationCount():
return updateUnreadNotificationCount();case _Refresh():
return refresh();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int index)?  categoryChanged,TResult? Function( String notificationId)?  markAsRead,TResult? Function()?  markAllAsRead,TResult? Function( String notificationId)?  deleteNotification,TResult? Function()?  updateUnreadNotificationCount,TResult? Function()?  refresh,}) {final _that = this;
switch (_that) {
case _CategoryChanged() when categoryChanged != null:
return categoryChanged(_that.index);case _MarkAsRead() when markAsRead != null:
return markAsRead(_that.notificationId);case _MarkAllAsRead() when markAllAsRead != null:
return markAllAsRead();case _DeleteNotification() when deleteNotification != null:
return deleteNotification(_that.notificationId);case _UpdateUnreadNotificationCount() when updateUnreadNotificationCount != null:
return updateUnreadNotificationCount();case _Refresh() when refresh != null:
return refresh();case _:
  return null;

}
}

}

/// @nodoc


class _CategoryChanged implements NotificationEvent {
  const _CategoryChanged(this.index);
  

 final  int index;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryChangedCopyWith<_CategoryChanged> get copyWith => __$CategoryChangedCopyWithImpl<_CategoryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryChanged&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'NotificationEvent.categoryChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class _$CategoryChangedCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory _$CategoryChangedCopyWith(_CategoryChanged value, $Res Function(_CategoryChanged) _then) = __$CategoryChangedCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$CategoryChangedCopyWithImpl<$Res>
    implements _$CategoryChangedCopyWith<$Res> {
  __$CategoryChangedCopyWithImpl(this._self, this._then);

  final _CategoryChanged _self;
  final $Res Function(_CategoryChanged) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_CategoryChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _MarkAsRead implements NotificationEvent {
  const _MarkAsRead(this.notificationId);
  

 final  String notificationId;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkAsReadCopyWith<_MarkAsRead> get copyWith => __$MarkAsReadCopyWithImpl<_MarkAsRead>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAsRead&&(identical(other.notificationId, notificationId) || other.notificationId == notificationId));
}


@override
int get hashCode => Object.hash(runtimeType,notificationId);

@override
String toString() {
  return 'NotificationEvent.markAsRead(notificationId: $notificationId)';
}


}

/// @nodoc
abstract mixin class _$MarkAsReadCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory _$MarkAsReadCopyWith(_MarkAsRead value, $Res Function(_MarkAsRead) _then) = __$MarkAsReadCopyWithImpl;
@useResult
$Res call({
 String notificationId
});




}
/// @nodoc
class __$MarkAsReadCopyWithImpl<$Res>
    implements _$MarkAsReadCopyWith<$Res> {
  __$MarkAsReadCopyWithImpl(this._self, this._then);

  final _MarkAsRead _self;
  final $Res Function(_MarkAsRead) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notificationId = null,}) {
  return _then(_MarkAsRead(
null == notificationId ? _self.notificationId : notificationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MarkAllAsRead implements NotificationEvent {
  const _MarkAllAsRead();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkAllAsRead);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent.markAllAsRead()';
}


}




/// @nodoc


class _DeleteNotification implements NotificationEvent {
  const _DeleteNotification(this.notificationId);
  

 final  String notificationId;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteNotificationCopyWith<_DeleteNotification> get copyWith => __$DeleteNotificationCopyWithImpl<_DeleteNotification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteNotification&&(identical(other.notificationId, notificationId) || other.notificationId == notificationId));
}


@override
int get hashCode => Object.hash(runtimeType,notificationId);

@override
String toString() {
  return 'NotificationEvent.deleteNotification(notificationId: $notificationId)';
}


}

/// @nodoc
abstract mixin class _$DeleteNotificationCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory _$DeleteNotificationCopyWith(_DeleteNotification value, $Res Function(_DeleteNotification) _then) = __$DeleteNotificationCopyWithImpl;
@useResult
$Res call({
 String notificationId
});




}
/// @nodoc
class __$DeleteNotificationCopyWithImpl<$Res>
    implements _$DeleteNotificationCopyWith<$Res> {
  __$DeleteNotificationCopyWithImpl(this._self, this._then);

  final _DeleteNotification _self;
  final $Res Function(_DeleteNotification) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notificationId = null,}) {
  return _then(_DeleteNotification(
null == notificationId ? _self.notificationId : notificationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateUnreadNotificationCount implements NotificationEvent {
  const _UpdateUnreadNotificationCount();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateUnreadNotificationCount);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent.updateUnreadNotificationCount()';
}


}




/// @nodoc


class _Refresh implements NotificationEvent {
  const _Refresh();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent.refresh()';
}


}




/// @nodoc
mixin _$NotificationState {

 CommonStateStatus get status; int get selectedIndex; String? get errorMessage; int? get unreadNotificationCount;
/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationStateCopyWith<NotificationState> get copyWith => _$NotificationStateCopyWithImpl<NotificationState>(this as NotificationState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationState&&(identical(other.status, status) || other.status == status)&&(identical(other.selectedIndex, selectedIndex) || other.selectedIndex == selectedIndex)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.unreadNotificationCount, unreadNotificationCount) || other.unreadNotificationCount == unreadNotificationCount));
}


@override
int get hashCode => Object.hash(runtimeType,status,selectedIndex,errorMessage,unreadNotificationCount);

@override
String toString() {
  return 'NotificationState(status: $status, selectedIndex: $selectedIndex, errorMessage: $errorMessage, unreadNotificationCount: $unreadNotificationCount)';
}


}

/// @nodoc
abstract mixin class $NotificationStateCopyWith<$Res>  {
  factory $NotificationStateCopyWith(NotificationState value, $Res Function(NotificationState) _then) = _$NotificationStateCopyWithImpl;
@useResult
$Res call({
 CommonStateStatus status, int selectedIndex, String? errorMessage, int? unreadNotificationCount
});




}
/// @nodoc
class _$NotificationStateCopyWithImpl<$Res>
    implements $NotificationStateCopyWith<$Res> {
  _$NotificationStateCopyWithImpl(this._self, this._then);

  final NotificationState _self;
  final $Res Function(NotificationState) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? selectedIndex = null,Object? errorMessage = freezed,Object? unreadNotificationCount = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,unreadNotificationCount: freezed == unreadNotificationCount ? _self.unreadNotificationCount : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationState].
extension NotificationStatePatterns on NotificationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationState value)  $default,){
final _that = this;
switch (_that) {
case _NotificationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationState value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommonStateStatus status,  int selectedIndex,  String? errorMessage,  int? unreadNotificationCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
return $default(_that.status,_that.selectedIndex,_that.errorMessage,_that.unreadNotificationCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommonStateStatus status,  int selectedIndex,  String? errorMessage,  int? unreadNotificationCount)  $default,) {final _that = this;
switch (_that) {
case _NotificationState():
return $default(_that.status,_that.selectedIndex,_that.errorMessage,_that.unreadNotificationCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommonStateStatus status,  int selectedIndex,  String? errorMessage,  int? unreadNotificationCount)?  $default,) {final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
return $default(_that.status,_that.selectedIndex,_that.errorMessage,_that.unreadNotificationCount);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationState implements NotificationState {
  const _NotificationState({this.status = CommonStateStatus.initial, this.selectedIndex = 0, this.errorMessage, this.unreadNotificationCount = 0});
  

@override@JsonKey() final  CommonStateStatus status;
@override@JsonKey() final  int selectedIndex;
@override final  String? errorMessage;
@override@JsonKey() final  int? unreadNotificationCount;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationStateCopyWith<_NotificationState> get copyWith => __$NotificationStateCopyWithImpl<_NotificationState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationState&&(identical(other.status, status) || other.status == status)&&(identical(other.selectedIndex, selectedIndex) || other.selectedIndex == selectedIndex)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.unreadNotificationCount, unreadNotificationCount) || other.unreadNotificationCount == unreadNotificationCount));
}


@override
int get hashCode => Object.hash(runtimeType,status,selectedIndex,errorMessage,unreadNotificationCount);

@override
String toString() {
  return 'NotificationState(status: $status, selectedIndex: $selectedIndex, errorMessage: $errorMessage, unreadNotificationCount: $unreadNotificationCount)';
}


}

/// @nodoc
abstract mixin class _$NotificationStateCopyWith<$Res> implements $NotificationStateCopyWith<$Res> {
  factory _$NotificationStateCopyWith(_NotificationState value, $Res Function(_NotificationState) _then) = __$NotificationStateCopyWithImpl;
@override @useResult
$Res call({
 CommonStateStatus status, int selectedIndex, String? errorMessage, int? unreadNotificationCount
});




}
/// @nodoc
class __$NotificationStateCopyWithImpl<$Res>
    implements _$NotificationStateCopyWith<$Res> {
  __$NotificationStateCopyWithImpl(this._self, this._then);

  final _NotificationState _self;
  final $Res Function(_NotificationState) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? selectedIndex = null,Object? errorMessage = freezed,Object? unreadNotificationCount = freezed,}) {
  return _then(_NotificationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,unreadNotificationCount: freezed == unreadNotificationCount ? _self.unreadNotificationCount : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
