// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_comment_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PostCommentEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PostCommentEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostCommentEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PostCommentEvent()';
}


}

/// @nodoc
class $PostCommentEventCopyWith<$Res>  {
$PostCommentEventCopyWith(PostCommentEvent _, $Res Function(PostCommentEvent) __);
}


/// Adds pattern-matching-related methods to [PostCommentEvent].
extension PostCommentEventPatterns on PostCommentEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreateComment value)?  createComment,TResult Function( _UpdateComment value)?  updateComment,TResult Function( _DeleteComment value)?  deleteComment,TResult Function( _GetComment value)?  getComment,TResult Function( _ReactToComment value)?  reactToComment,TResult Function( _UnreactToComment value)?  unreactToComment,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateComment() when createComment != null:
return createComment(_that);case _UpdateComment() when updateComment != null:
return updateComment(_that);case _DeleteComment() when deleteComment != null:
return deleteComment(_that);case _GetComment() when getComment != null:
return getComment(_that);case _ReactToComment() when reactToComment != null:
return reactToComment(_that);case _UnreactToComment() when unreactToComment != null:
return unreactToComment(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreateComment value)  createComment,required TResult Function( _UpdateComment value)  updateComment,required TResult Function( _DeleteComment value)  deleteComment,required TResult Function( _GetComment value)  getComment,required TResult Function( _ReactToComment value)  reactToComment,required TResult Function( _UnreactToComment value)  unreactToComment,}){
final _that = this;
switch (_that) {
case _CreateComment():
return createComment(_that);case _UpdateComment():
return updateComment(_that);case _DeleteComment():
return deleteComment(_that);case _GetComment():
return getComment(_that);case _ReactToComment():
return reactToComment(_that);case _UnreactToComment():
return unreactToComment(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreateComment value)?  createComment,TResult? Function( _UpdateComment value)?  updateComment,TResult? Function( _DeleteComment value)?  deleteComment,TResult? Function( _GetComment value)?  getComment,TResult? Function( _ReactToComment value)?  reactToComment,TResult? Function( _UnreactToComment value)?  unreactToComment,}){
final _that = this;
switch (_that) {
case _CreateComment() when createComment != null:
return createComment(_that);case _UpdateComment() when updateComment != null:
return updateComment(_that);case _DeleteComment() when deleteComment != null:
return deleteComment(_that);case _GetComment() when getComment != null:
return getComment(_that);case _ReactToComment() when reactToComment != null:
return reactToComment(_that);case _UnreactToComment() when unreactToComment != null:
return unreactToComment(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( HashMap<String, dynamic> data,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  createComment,TResult Function( String commentId,  HashMap<String, dynamic> data)?  updateComment,TResult Function( String commentId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  deleteComment,TResult Function( String commentId)?  getComment,TResult Function( HashMap<String, dynamic> data)?  reactToComment,TResult Function( String commentId)?  unreactToComment,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateComment() when createComment != null:
return createComment(_that.data,_that.onSuccess,_that.onFailure);case _UpdateComment() when updateComment != null:
return updateComment(_that.commentId,_that.data);case _DeleteComment() when deleteComment != null:
return deleteComment(_that.commentId,_that.onSuccess,_that.onFailure);case _GetComment() when getComment != null:
return getComment(_that.commentId);case _ReactToComment() when reactToComment != null:
return reactToComment(_that.data);case _UnreactToComment() when unreactToComment != null:
return unreactToComment(_that.commentId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( HashMap<String, dynamic> data,  VoidCallback? onSuccess,  VoidCallback? onFailure)  createComment,required TResult Function( String commentId,  HashMap<String, dynamic> data)  updateComment,required TResult Function( String commentId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  deleteComment,required TResult Function( String commentId)  getComment,required TResult Function( HashMap<String, dynamic> data)  reactToComment,required TResult Function( String commentId)  unreactToComment,}) {final _that = this;
switch (_that) {
case _CreateComment():
return createComment(_that.data,_that.onSuccess,_that.onFailure);case _UpdateComment():
return updateComment(_that.commentId,_that.data);case _DeleteComment():
return deleteComment(_that.commentId,_that.onSuccess,_that.onFailure);case _GetComment():
return getComment(_that.commentId);case _ReactToComment():
return reactToComment(_that.data);case _UnreactToComment():
return unreactToComment(_that.commentId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( HashMap<String, dynamic> data,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  createComment,TResult? Function( String commentId,  HashMap<String, dynamic> data)?  updateComment,TResult? Function( String commentId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  deleteComment,TResult? Function( String commentId)?  getComment,TResult? Function( HashMap<String, dynamic> data)?  reactToComment,TResult? Function( String commentId)?  unreactToComment,}) {final _that = this;
switch (_that) {
case _CreateComment() when createComment != null:
return createComment(_that.data,_that.onSuccess,_that.onFailure);case _UpdateComment() when updateComment != null:
return updateComment(_that.commentId,_that.data);case _DeleteComment() when deleteComment != null:
return deleteComment(_that.commentId,_that.onSuccess,_that.onFailure);case _GetComment() when getComment != null:
return getComment(_that.commentId);case _ReactToComment() when reactToComment != null:
return reactToComment(_that.data);case _UnreactToComment() when unreactToComment != null:
return unreactToComment(_that.commentId);case _:
  return null;

}
}

}

/// @nodoc


class _CreateComment with DiagnosticableTreeMixin implements PostCommentEvent {
  const _CreateComment({required this.data, this.onSuccess, this.onFailure});
  

 final  HashMap<String, dynamic> data;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCommentCopyWith<_CreateComment> get copyWith => __$CreateCommentCopyWithImpl<_CreateComment>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PostCommentEvent.createComment'))
    ..add(DiagnosticsProperty('data', data))..add(DiagnosticsProperty('onSuccess', onSuccess))..add(DiagnosticsProperty('onFailure', onFailure));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateComment&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),onSuccess,onFailure);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PostCommentEvent.createComment(data: $data, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$CreateCommentCopyWith<$Res> implements $PostCommentEventCopyWith<$Res> {
  factory _$CreateCommentCopyWith(_CreateComment value, $Res Function(_CreateComment) _then) = __$CreateCommentCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$CreateCommentCopyWithImpl<$Res>
    implements _$CreateCommentCopyWith<$Res> {
  __$CreateCommentCopyWithImpl(this._self, this._then);

  final _CreateComment _self;
  final $Res Function(_CreateComment) _then;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_CreateComment(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _UpdateComment with DiagnosticableTreeMixin implements PostCommentEvent {
  const _UpdateComment({required this.commentId, required this.data});
  

 final  String commentId;
 final  HashMap<String, dynamic> data;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCommentCopyWith<_UpdateComment> get copyWith => __$UpdateCommentCopyWithImpl<_UpdateComment>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PostCommentEvent.updateComment'))
    ..add(DiagnosticsProperty('commentId', commentId))..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateComment&&(identical(other.commentId, commentId) || other.commentId == commentId)&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,commentId,const DeepCollectionEquality().hash(data));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PostCommentEvent.updateComment(commentId: $commentId, data: $data)';
}


}

/// @nodoc
abstract mixin class _$UpdateCommentCopyWith<$Res> implements $PostCommentEventCopyWith<$Res> {
  factory _$UpdateCommentCopyWith(_UpdateComment value, $Res Function(_UpdateComment) _then) = __$UpdateCommentCopyWithImpl;
@useResult
$Res call({
 String commentId, HashMap<String, dynamic> data
});




}
/// @nodoc
class __$UpdateCommentCopyWithImpl<$Res>
    implements _$UpdateCommentCopyWith<$Res> {
  __$UpdateCommentCopyWithImpl(this._self, this._then);

  final _UpdateComment _self;
  final $Res Function(_UpdateComment) _then;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? commentId = null,Object? data = null,}) {
  return _then(_UpdateComment(
commentId: null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _DeleteComment with DiagnosticableTreeMixin implements PostCommentEvent {
  const _DeleteComment(this.commentId, {this.onSuccess, this.onFailure});
  

 final  String commentId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteCommentCopyWith<_DeleteComment> get copyWith => __$DeleteCommentCopyWithImpl<_DeleteComment>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PostCommentEvent.deleteComment'))
    ..add(DiagnosticsProperty('commentId', commentId))..add(DiagnosticsProperty('onSuccess', onSuccess))..add(DiagnosticsProperty('onFailure', onFailure));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteComment&&(identical(other.commentId, commentId) || other.commentId == commentId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,commentId,onSuccess,onFailure);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PostCommentEvent.deleteComment(commentId: $commentId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$DeleteCommentCopyWith<$Res> implements $PostCommentEventCopyWith<$Res> {
  factory _$DeleteCommentCopyWith(_DeleteComment value, $Res Function(_DeleteComment) _then) = __$DeleteCommentCopyWithImpl;
@useResult
$Res call({
 String commentId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$DeleteCommentCopyWithImpl<$Res>
    implements _$DeleteCommentCopyWith<$Res> {
  __$DeleteCommentCopyWithImpl(this._self, this._then);

  final _DeleteComment _self;
  final $Res Function(_DeleteComment) _then;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? commentId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_DeleteComment(
null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _GetComment with DiagnosticableTreeMixin implements PostCommentEvent {
  const _GetComment(this.commentId);
  

 final  String commentId;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetCommentCopyWith<_GetComment> get copyWith => __$GetCommentCopyWithImpl<_GetComment>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PostCommentEvent.getComment'))
    ..add(DiagnosticsProperty('commentId', commentId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetComment&&(identical(other.commentId, commentId) || other.commentId == commentId));
}


@override
int get hashCode => Object.hash(runtimeType,commentId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PostCommentEvent.getComment(commentId: $commentId)';
}


}

/// @nodoc
abstract mixin class _$GetCommentCopyWith<$Res> implements $PostCommentEventCopyWith<$Res> {
  factory _$GetCommentCopyWith(_GetComment value, $Res Function(_GetComment) _then) = __$GetCommentCopyWithImpl;
@useResult
$Res call({
 String commentId
});




}
/// @nodoc
class __$GetCommentCopyWithImpl<$Res>
    implements _$GetCommentCopyWith<$Res> {
  __$GetCommentCopyWithImpl(this._self, this._then);

  final _GetComment _self;
  final $Res Function(_GetComment) _then;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? commentId = null,}) {
  return _then(_GetComment(
null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ReactToComment with DiagnosticableTreeMixin implements PostCommentEvent {
  const _ReactToComment(this.data);
  

 final  HashMap<String, dynamic> data;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReactToCommentCopyWith<_ReactToComment> get copyWith => __$ReactToCommentCopyWithImpl<_ReactToComment>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PostCommentEvent.reactToComment'))
    ..add(DiagnosticsProperty('data', data));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReactToComment&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PostCommentEvent.reactToComment(data: $data)';
}


}

/// @nodoc
abstract mixin class _$ReactToCommentCopyWith<$Res> implements $PostCommentEventCopyWith<$Res> {
  factory _$ReactToCommentCopyWith(_ReactToComment value, $Res Function(_ReactToComment) _then) = __$ReactToCommentCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data
});




}
/// @nodoc
class __$ReactToCommentCopyWithImpl<$Res>
    implements _$ReactToCommentCopyWith<$Res> {
  __$ReactToCommentCopyWithImpl(this._self, this._then);

  final _ReactToComment _self;
  final $Res Function(_ReactToComment) _then;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_ReactToComment(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _UnreactToComment with DiagnosticableTreeMixin implements PostCommentEvent {
  const _UnreactToComment(this.commentId);
  

 final  String commentId;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnreactToCommentCopyWith<_UnreactToComment> get copyWith => __$UnreactToCommentCopyWithImpl<_UnreactToComment>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PostCommentEvent.unreactToComment'))
    ..add(DiagnosticsProperty('commentId', commentId));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnreactToComment&&(identical(other.commentId, commentId) || other.commentId == commentId));
}


@override
int get hashCode => Object.hash(runtimeType,commentId);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PostCommentEvent.unreactToComment(commentId: $commentId)';
}


}

/// @nodoc
abstract mixin class _$UnreactToCommentCopyWith<$Res> implements $PostCommentEventCopyWith<$Res> {
  factory _$UnreactToCommentCopyWith(_UnreactToComment value, $Res Function(_UnreactToComment) _then) = __$UnreactToCommentCopyWithImpl;
@useResult
$Res call({
 String commentId
});




}
/// @nodoc
class __$UnreactToCommentCopyWithImpl<$Res>
    implements _$UnreactToCommentCopyWith<$Res> {
  __$UnreactToCommentCopyWithImpl(this._self, this._then);

  final _UnreactToComment _self;
  final $Res Function(_UnreactToComment) _then;

/// Create a copy of PostCommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? commentId = null,}) {
  return _then(_UnreactToComment(
null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$PostCommentState implements DiagnosticableTreeMixin {

 CommonStateStatus get status; PostCommentModel? get comment; String? get failureMessage; bool get isReactionLoading;
/// Create a copy of PostCommentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostCommentStateCopyWith<PostCommentState> get copyWith => _$PostCommentStateCopyWithImpl<PostCommentState>(this as PostCommentState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PostCommentState'))
    ..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('comment', comment))..add(DiagnosticsProperty('failureMessage', failureMessage))..add(DiagnosticsProperty('isReactionLoading', isReactionLoading));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostCommentState&&(identical(other.status, status) || other.status == status)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.isReactionLoading, isReactionLoading) || other.isReactionLoading == isReactionLoading));
}


@override
int get hashCode => Object.hash(runtimeType,status,comment,failureMessage,isReactionLoading);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PostCommentState(status: $status, comment: $comment, failureMessage: $failureMessage, isReactionLoading: $isReactionLoading)';
}


}

/// @nodoc
abstract mixin class $PostCommentStateCopyWith<$Res>  {
  factory $PostCommentStateCopyWith(PostCommentState value, $Res Function(PostCommentState) _then) = _$PostCommentStateCopyWithImpl;
@useResult
$Res call({
 CommonStateStatus status, PostCommentModel? comment, String? failureMessage, bool isReactionLoading
});


$PostCommentModelCopyWith<$Res>? get comment;

}
/// @nodoc
class _$PostCommentStateCopyWithImpl<$Res>
    implements $PostCommentStateCopyWith<$Res> {
  _$PostCommentStateCopyWithImpl(this._self, this._then);

  final PostCommentState _self;
  final $Res Function(PostCommentState) _then;

/// Create a copy of PostCommentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? comment = freezed,Object? failureMessage = freezed,Object? isReactionLoading = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as PostCommentModel?,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,isReactionLoading: null == isReactionLoading ? _self.isReactionLoading : isReactionLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PostCommentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostCommentModelCopyWith<$Res>? get comment {
    if (_self.comment == null) {
    return null;
  }

  return $PostCommentModelCopyWith<$Res>(_self.comment!, (value) {
    return _then(_self.copyWith(comment: value));
  });
}
}


/// Adds pattern-matching-related methods to [PostCommentState].
extension PostCommentStatePatterns on PostCommentState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostCommentState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostCommentState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostCommentState value)  $default,){
final _that = this;
switch (_that) {
case _PostCommentState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostCommentState value)?  $default,){
final _that = this;
switch (_that) {
case _PostCommentState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommonStateStatus status,  PostCommentModel? comment,  String? failureMessage,  bool isReactionLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostCommentState() when $default != null:
return $default(_that.status,_that.comment,_that.failureMessage,_that.isReactionLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommonStateStatus status,  PostCommentModel? comment,  String? failureMessage,  bool isReactionLoading)  $default,) {final _that = this;
switch (_that) {
case _PostCommentState():
return $default(_that.status,_that.comment,_that.failureMessage,_that.isReactionLoading);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommonStateStatus status,  PostCommentModel? comment,  String? failureMessage,  bool isReactionLoading)?  $default,) {final _that = this;
switch (_that) {
case _PostCommentState() when $default != null:
return $default(_that.status,_that.comment,_that.failureMessage,_that.isReactionLoading);case _:
  return null;

}
}

}

/// @nodoc


class _PostCommentState with DiagnosticableTreeMixin implements PostCommentState {
  const _PostCommentState({this.status = CommonStateStatus.initial, this.comment, this.failureMessage, this.isReactionLoading = false});
  

@override@JsonKey() final  CommonStateStatus status;
@override final  PostCommentModel? comment;
@override final  String? failureMessage;
@override@JsonKey() final  bool isReactionLoading;

/// Create a copy of PostCommentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostCommentStateCopyWith<_PostCommentState> get copyWith => __$PostCommentStateCopyWithImpl<_PostCommentState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PostCommentState'))
    ..add(DiagnosticsProperty('status', status))..add(DiagnosticsProperty('comment', comment))..add(DiagnosticsProperty('failureMessage', failureMessage))..add(DiagnosticsProperty('isReactionLoading', isReactionLoading));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostCommentState&&(identical(other.status, status) || other.status == status)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.isReactionLoading, isReactionLoading) || other.isReactionLoading == isReactionLoading));
}


@override
int get hashCode => Object.hash(runtimeType,status,comment,failureMessage,isReactionLoading);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PostCommentState(status: $status, comment: $comment, failureMessage: $failureMessage, isReactionLoading: $isReactionLoading)';
}


}

/// @nodoc
abstract mixin class _$PostCommentStateCopyWith<$Res> implements $PostCommentStateCopyWith<$Res> {
  factory _$PostCommentStateCopyWith(_PostCommentState value, $Res Function(_PostCommentState) _then) = __$PostCommentStateCopyWithImpl;
@override @useResult
$Res call({
 CommonStateStatus status, PostCommentModel? comment, String? failureMessage, bool isReactionLoading
});


@override $PostCommentModelCopyWith<$Res>? get comment;

}
/// @nodoc
class __$PostCommentStateCopyWithImpl<$Res>
    implements _$PostCommentStateCopyWith<$Res> {
  __$PostCommentStateCopyWithImpl(this._self, this._then);

  final _PostCommentState _self;
  final $Res Function(_PostCommentState) _then;

/// Create a copy of PostCommentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? comment = freezed,Object? failureMessage = freezed,Object? isReactionLoading = null,}) {
  return _then(_PostCommentState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as PostCommentModel?,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,isReactionLoading: null == isReactionLoading ? _self.isReactionLoading : isReactionLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PostCommentState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostCommentModelCopyWith<$Res>? get comment {
    if (_self.comment == null) {
    return null;
  }

  return $PostCommentModelCopyWith<$Res>(_self.comment!, (value) {
    return _then(_self.copyWith(comment: value));
  });
}
}

// dart format on
