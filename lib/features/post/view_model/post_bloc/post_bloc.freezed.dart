// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PostEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PostEvent()';
}


}

/// @nodoc
class $PostEventCopyWith<$Res>  {
$PostEventCopyWith(PostEvent _, $Res Function(PostEvent) __);
}


/// Adds pattern-matching-related methods to [PostEvent].
extension PostEventPatterns on PostEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreatePost value)?  createPost,TResult Function( _UpdatePost value)?  updatePost,TResult Function( _DeletePost value)?  deletePost,TResult Function( _GetPost value)?  getPost,TResult Function( _ReactToPost value)?  reactToPost,TResult Function( _UnreactToPost value)?  unreactToPost,TResult Function( _ViewPost value)?  viewPost,TResult Function( _SharePost value)?  sharePost,TResult Function( _UpdateCommentCount value)?  updateCommentCount,TResult Function( _ReportPost value)?  reportPost,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatePost() when createPost != null:
return createPost(_that);case _UpdatePost() when updatePost != null:
return updatePost(_that);case _DeletePost() when deletePost != null:
return deletePost(_that);case _GetPost() when getPost != null:
return getPost(_that);case _ReactToPost() when reactToPost != null:
return reactToPost(_that);case _UnreactToPost() when unreactToPost != null:
return unreactToPost(_that);case _ViewPost() when viewPost != null:
return viewPost(_that);case _SharePost() when sharePost != null:
return sharePost(_that);case _UpdateCommentCount() when updateCommentCount != null:
return updateCommentCount(_that);case _ReportPost() when reportPost != null:
return reportPost(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreatePost value)  createPost,required TResult Function( _UpdatePost value)  updatePost,required TResult Function( _DeletePost value)  deletePost,required TResult Function( _GetPost value)  getPost,required TResult Function( _ReactToPost value)  reactToPost,required TResult Function( _UnreactToPost value)  unreactToPost,required TResult Function( _ViewPost value)  viewPost,required TResult Function( _SharePost value)  sharePost,required TResult Function( _UpdateCommentCount value)  updateCommentCount,required TResult Function( _ReportPost value)  reportPost,}){
final _that = this;
switch (_that) {
case _CreatePost():
return createPost(_that);case _UpdatePost():
return updatePost(_that);case _DeletePost():
return deletePost(_that);case _GetPost():
return getPost(_that);case _ReactToPost():
return reactToPost(_that);case _UnreactToPost():
return unreactToPost(_that);case _ViewPost():
return viewPost(_that);case _SharePost():
return sharePost(_that);case _UpdateCommentCount():
return updateCommentCount(_that);case _ReportPost():
return reportPost(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreatePost value)?  createPost,TResult? Function( _UpdatePost value)?  updatePost,TResult? Function( _DeletePost value)?  deletePost,TResult? Function( _GetPost value)?  getPost,TResult? Function( _ReactToPost value)?  reactToPost,TResult? Function( _UnreactToPost value)?  unreactToPost,TResult? Function( _ViewPost value)?  viewPost,TResult? Function( _SharePost value)?  sharePost,TResult? Function( _UpdateCommentCount value)?  updateCommentCount,TResult? Function( _ReportPost value)?  reportPost,}){
final _that = this;
switch (_that) {
case _CreatePost() when createPost != null:
return createPost(_that);case _UpdatePost() when updatePost != null:
return updatePost(_that);case _DeletePost() when deletePost != null:
return deletePost(_that);case _GetPost() when getPost != null:
return getPost(_that);case _ReactToPost() when reactToPost != null:
return reactToPost(_that);case _UnreactToPost() when unreactToPost != null:
return unreactToPost(_that);case _ViewPost() when viewPost != null:
return viewPost(_that);case _SharePost() when sharePost != null:
return sharePost(_that);case _UpdateCommentCount() when updateCommentCount != null:
return updateCommentCount(_that);case _ReportPost() when reportPost != null:
return reportPost(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( HashMap<String, dynamic> data,  List<HashMap<String, dynamic>>? medias)?  createPost,TResult Function( String postId,  HashMap<String, dynamic> data)?  updatePost,TResult Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  deletePost,TResult Function( String postId)?  getPost,TResult Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  reactToPost,TResult Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  unreactToPost,TResult Function( String postId)?  viewPost,TResult Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  sharePost,TResult Function( String postId)?  updateCommentCount,TResult Function( String postId,  String userId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  reportPost,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatePost() when createPost != null:
return createPost(_that.data,_that.medias);case _UpdatePost() when updatePost != null:
return updatePost(_that.postId,_that.data);case _DeletePost() when deletePost != null:
return deletePost(_that.postId,_that.onSuccess,_that.onFailure);case _GetPost() when getPost != null:
return getPost(_that.postId);case _ReactToPost() when reactToPost != null:
return reactToPost(_that.postId,_that.onSuccess,_that.onFailure);case _UnreactToPost() when unreactToPost != null:
return unreactToPost(_that.postId,_that.onSuccess,_that.onFailure);case _ViewPost() when viewPost != null:
return viewPost(_that.postId);case _SharePost() when sharePost != null:
return sharePost(_that.postId,_that.onSuccess,_that.onFailure);case _UpdateCommentCount() when updateCommentCount != null:
return updateCommentCount(_that.postId);case _ReportPost() when reportPost != null:
return reportPost(_that.postId,_that.userId,_that.onSuccess,_that.onFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( HashMap<String, dynamic> data,  List<HashMap<String, dynamic>>? medias)  createPost,required TResult Function( String postId,  HashMap<String, dynamic> data)  updatePost,required TResult Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  deletePost,required TResult Function( String postId)  getPost,required TResult Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  reactToPost,required TResult Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  unreactToPost,required TResult Function( String postId)  viewPost,required TResult Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  sharePost,required TResult Function( String postId)  updateCommentCount,required TResult Function( String postId,  String userId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  reportPost,}) {final _that = this;
switch (_that) {
case _CreatePost():
return createPost(_that.data,_that.medias);case _UpdatePost():
return updatePost(_that.postId,_that.data);case _DeletePost():
return deletePost(_that.postId,_that.onSuccess,_that.onFailure);case _GetPost():
return getPost(_that.postId);case _ReactToPost():
return reactToPost(_that.postId,_that.onSuccess,_that.onFailure);case _UnreactToPost():
return unreactToPost(_that.postId,_that.onSuccess,_that.onFailure);case _ViewPost():
return viewPost(_that.postId);case _SharePost():
return sharePost(_that.postId,_that.onSuccess,_that.onFailure);case _UpdateCommentCount():
return updateCommentCount(_that.postId);case _ReportPost():
return reportPost(_that.postId,_that.userId,_that.onSuccess,_that.onFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( HashMap<String, dynamic> data,  List<HashMap<String, dynamic>>? medias)?  createPost,TResult? Function( String postId,  HashMap<String, dynamic> data)?  updatePost,TResult? Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  deletePost,TResult? Function( String postId)?  getPost,TResult? Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  reactToPost,TResult? Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  unreactToPost,TResult? Function( String postId)?  viewPost,TResult? Function( String postId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  sharePost,TResult? Function( String postId)?  updateCommentCount,TResult? Function( String postId,  String userId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  reportPost,}) {final _that = this;
switch (_that) {
case _CreatePost() when createPost != null:
return createPost(_that.data,_that.medias);case _UpdatePost() when updatePost != null:
return updatePost(_that.postId,_that.data);case _DeletePost() when deletePost != null:
return deletePost(_that.postId,_that.onSuccess,_that.onFailure);case _GetPost() when getPost != null:
return getPost(_that.postId);case _ReactToPost() when reactToPost != null:
return reactToPost(_that.postId,_that.onSuccess,_that.onFailure);case _UnreactToPost() when unreactToPost != null:
return unreactToPost(_that.postId,_that.onSuccess,_that.onFailure);case _ViewPost() when viewPost != null:
return viewPost(_that.postId);case _SharePost() when sharePost != null:
return sharePost(_that.postId,_that.onSuccess,_that.onFailure);case _UpdateCommentCount() when updateCommentCount != null:
return updateCommentCount(_that.postId);case _ReportPost() when reportPost != null:
return reportPost(_that.postId,_that.userId,_that.onSuccess,_that.onFailure);case _:
  return null;

}
}

}

/// @nodoc


class _CreatePost implements PostEvent {
  const _CreatePost({required this.data, final  List<HashMap<String, dynamic>>? medias}): _medias = medias;
  

 final  HashMap<String, dynamic> data;
 final  List<HashMap<String, dynamic>>? _medias;
 List<HashMap<String, dynamic>>? get medias {
  final value = _medias;
  if (value == null) return null;
  if (_medias is EqualUnmodifiableListView) return _medias;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePostCopyWith<_CreatePost> get copyWith => __$CreatePostCopyWithImpl<_CreatePost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePost&&const DeepCollectionEquality().equals(other.data, data)&&const DeepCollectionEquality().equals(other._medias, _medias));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),const DeepCollectionEquality().hash(_medias));

@override
String toString() {
  return 'PostEvent.createPost(data: $data, medias: $medias)';
}


}

/// @nodoc
abstract mixin class _$CreatePostCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$CreatePostCopyWith(_CreatePost value, $Res Function(_CreatePost) _then) = __$CreatePostCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data, List<HashMap<String, dynamic>>? medias
});




}
/// @nodoc
class __$CreatePostCopyWithImpl<$Res>
    implements _$CreatePostCopyWith<$Res> {
  __$CreatePostCopyWithImpl(this._self, this._then);

  final _CreatePost _self;
  final $Res Function(_CreatePost) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,Object? medias = freezed,}) {
  return _then(_CreatePost(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,medias: freezed == medias ? _self._medias : medias // ignore: cast_nullable_to_non_nullable
as List<HashMap<String, dynamic>>?,
  ));
}


}

/// @nodoc


class _UpdatePost implements PostEvent {
  const _UpdatePost({required this.postId, required this.data});
  

 final  String postId;
 final  HashMap<String, dynamic> data;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePostCopyWith<_UpdatePost> get copyWith => __$UpdatePostCopyWithImpl<_UpdatePost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePost&&(identical(other.postId, postId) || other.postId == postId)&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,postId,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'PostEvent.updatePost(postId: $postId, data: $data)';
}


}

/// @nodoc
abstract mixin class _$UpdatePostCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$UpdatePostCopyWith(_UpdatePost value, $Res Function(_UpdatePost) _then) = __$UpdatePostCopyWithImpl;
@useResult
$Res call({
 String postId, HashMap<String, dynamic> data
});




}
/// @nodoc
class __$UpdatePostCopyWithImpl<$Res>
    implements _$UpdatePostCopyWith<$Res> {
  __$UpdatePostCopyWithImpl(this._self, this._then);

  final _UpdatePost _self;
  final $Res Function(_UpdatePost) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? data = null,}) {
  return _then(_UpdatePost(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _DeletePost implements PostEvent {
  const _DeletePost(this.postId, {this.onSuccess, this.onFailure});
  

 final  String postId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeletePostCopyWith<_DeletePost> get copyWith => __$DeletePostCopyWithImpl<_DeletePost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeletePost&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,postId,onSuccess,onFailure);

@override
String toString() {
  return 'PostEvent.deletePost(postId: $postId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$DeletePostCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$DeletePostCopyWith(_DeletePost value, $Res Function(_DeletePost) _then) = __$DeletePostCopyWithImpl;
@useResult
$Res call({
 String postId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$DeletePostCopyWithImpl<$Res>
    implements _$DeletePostCopyWith<$Res> {
  __$DeletePostCopyWithImpl(this._self, this._then);

  final _DeletePost _self;
  final $Res Function(_DeletePost) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_DeletePost(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _GetPost implements PostEvent {
  const _GetPost(this.postId);
  

 final  String postId;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetPostCopyWith<_GetPost> get copyWith => __$GetPostCopyWithImpl<_GetPost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetPost&&(identical(other.postId, postId) || other.postId == postId));
}


@override
int get hashCode => Object.hash(runtimeType,postId);

@override
String toString() {
  return 'PostEvent.getPost(postId: $postId)';
}


}

/// @nodoc
abstract mixin class _$GetPostCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$GetPostCopyWith(_GetPost value, $Res Function(_GetPost) _then) = __$GetPostCopyWithImpl;
@useResult
$Res call({
 String postId
});




}
/// @nodoc
class __$GetPostCopyWithImpl<$Res>
    implements _$GetPostCopyWith<$Res> {
  __$GetPostCopyWithImpl(this._self, this._then);

  final _GetPost _self;
  final $Res Function(_GetPost) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,}) {
  return _then(_GetPost(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ReactToPost implements PostEvent {
  const _ReactToPost(this.postId, {this.onSuccess, this.onFailure});
  

 final  String postId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReactToPostCopyWith<_ReactToPost> get copyWith => __$ReactToPostCopyWithImpl<_ReactToPost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReactToPost&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,postId,onSuccess,onFailure);

@override
String toString() {
  return 'PostEvent.reactToPost(postId: $postId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$ReactToPostCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$ReactToPostCopyWith(_ReactToPost value, $Res Function(_ReactToPost) _then) = __$ReactToPostCopyWithImpl;
@useResult
$Res call({
 String postId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$ReactToPostCopyWithImpl<$Res>
    implements _$ReactToPostCopyWith<$Res> {
  __$ReactToPostCopyWithImpl(this._self, this._then);

  final _ReactToPost _self;
  final $Res Function(_ReactToPost) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_ReactToPost(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _UnreactToPost implements PostEvent {
  const _UnreactToPost(this.postId, {this.onSuccess, this.onFailure});
  

 final  String postId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnreactToPostCopyWith<_UnreactToPost> get copyWith => __$UnreactToPostCopyWithImpl<_UnreactToPost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnreactToPost&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,postId,onSuccess,onFailure);

@override
String toString() {
  return 'PostEvent.unreactToPost(postId: $postId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$UnreactToPostCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$UnreactToPostCopyWith(_UnreactToPost value, $Res Function(_UnreactToPost) _then) = __$UnreactToPostCopyWithImpl;
@useResult
$Res call({
 String postId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$UnreactToPostCopyWithImpl<$Res>
    implements _$UnreactToPostCopyWith<$Res> {
  __$UnreactToPostCopyWithImpl(this._self, this._then);

  final _UnreactToPost _self;
  final $Res Function(_UnreactToPost) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_UnreactToPost(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _ViewPost implements PostEvent {
  const _ViewPost(this.postId);
  

 final  String postId;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ViewPostCopyWith<_ViewPost> get copyWith => __$ViewPostCopyWithImpl<_ViewPost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ViewPost&&(identical(other.postId, postId) || other.postId == postId));
}


@override
int get hashCode => Object.hash(runtimeType,postId);

@override
String toString() {
  return 'PostEvent.viewPost(postId: $postId)';
}


}

/// @nodoc
abstract mixin class _$ViewPostCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$ViewPostCopyWith(_ViewPost value, $Res Function(_ViewPost) _then) = __$ViewPostCopyWithImpl;
@useResult
$Res call({
 String postId
});




}
/// @nodoc
class __$ViewPostCopyWithImpl<$Res>
    implements _$ViewPostCopyWith<$Res> {
  __$ViewPostCopyWithImpl(this._self, this._then);

  final _ViewPost _self;
  final $Res Function(_ViewPost) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,}) {
  return _then(_ViewPost(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SharePost implements PostEvent {
  const _SharePost(this.postId, {this.onSuccess, this.onFailure});
  

 final  String postId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharePostCopyWith<_SharePost> get copyWith => __$SharePostCopyWithImpl<_SharePost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharePost&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,postId,onSuccess,onFailure);

@override
String toString() {
  return 'PostEvent.sharePost(postId: $postId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$SharePostCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$SharePostCopyWith(_SharePost value, $Res Function(_SharePost) _then) = __$SharePostCopyWithImpl;
@useResult
$Res call({
 String postId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$SharePostCopyWithImpl<$Res>
    implements _$SharePostCopyWith<$Res> {
  __$SharePostCopyWithImpl(this._self, this._then);

  final _SharePost _self;
  final $Res Function(_SharePost) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_SharePost(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _UpdateCommentCount implements PostEvent {
  const _UpdateCommentCount(this.postId);
  

 final  String postId;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCommentCountCopyWith<_UpdateCommentCount> get copyWith => __$UpdateCommentCountCopyWithImpl<_UpdateCommentCount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCommentCount&&(identical(other.postId, postId) || other.postId == postId));
}


@override
int get hashCode => Object.hash(runtimeType,postId);

@override
String toString() {
  return 'PostEvent.updateCommentCount(postId: $postId)';
}


}

/// @nodoc
abstract mixin class _$UpdateCommentCountCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$UpdateCommentCountCopyWith(_UpdateCommentCount value, $Res Function(_UpdateCommentCount) _then) = __$UpdateCommentCountCopyWithImpl;
@useResult
$Res call({
 String postId
});




}
/// @nodoc
class __$UpdateCommentCountCopyWithImpl<$Res>
    implements _$UpdateCommentCountCopyWith<$Res> {
  __$UpdateCommentCountCopyWithImpl(this._self, this._then);

  final _UpdateCommentCount _self;
  final $Res Function(_UpdateCommentCount) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,}) {
  return _then(_UpdateCommentCount(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ReportPost implements PostEvent {
  const _ReportPost(this.postId, this.userId, {this.onSuccess, this.onFailure});
  

 final  String postId;
 final  String userId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportPostCopyWith<_ReportPost> get copyWith => __$ReportPostCopyWithImpl<_ReportPost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportPost&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,postId,userId,onSuccess,onFailure);

@override
String toString() {
  return 'PostEvent.reportPost(postId: $postId, userId: $userId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$ReportPostCopyWith<$Res> implements $PostEventCopyWith<$Res> {
  factory _$ReportPostCopyWith(_ReportPost value, $Res Function(_ReportPost) _then) = __$ReportPostCopyWithImpl;
@useResult
$Res call({
 String postId, String userId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$ReportPostCopyWithImpl<$Res>
    implements _$ReportPostCopyWith<$Res> {
  __$ReportPostCopyWithImpl(this._self, this._then);

  final _ReportPost _self;
  final $Res Function(_ReportPost) _then;

/// Create a copy of PostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? userId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_ReportPost(
null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc
mixin _$PostState {

 CommonStateStatus get status; PostModel? get post; String? get failureMessage; bool get isReactionLoading;
/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostStateCopyWith<PostState> get copyWith => _$PostStateCopyWithImpl<PostState>(this as PostState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostState&&(identical(other.status, status) || other.status == status)&&(identical(other.post, post) || other.post == post)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.isReactionLoading, isReactionLoading) || other.isReactionLoading == isReactionLoading));
}


@override
int get hashCode => Object.hash(runtimeType,status,post,failureMessage,isReactionLoading);

@override
String toString() {
  return 'PostState(status: $status, post: $post, failureMessage: $failureMessage, isReactionLoading: $isReactionLoading)';
}


}

/// @nodoc
abstract mixin class $PostStateCopyWith<$Res>  {
  factory $PostStateCopyWith(PostState value, $Res Function(PostState) _then) = _$PostStateCopyWithImpl;
@useResult
$Res call({
 CommonStateStatus status, PostModel? post, String? failureMessage, bool isReactionLoading
});


$PostModelCopyWith<$Res>? get post;

}
/// @nodoc
class _$PostStateCopyWithImpl<$Res>
    implements $PostStateCopyWith<$Res> {
  _$PostStateCopyWithImpl(this._self, this._then);

  final PostState _self;
  final $Res Function(PostState) _then;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? post = freezed,Object? failureMessage = freezed,Object? isReactionLoading = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,post: freezed == post ? _self.post : post // ignore: cast_nullable_to_non_nullable
as PostModel?,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,isReactionLoading: null == isReactionLoading ? _self.isReactionLoading : isReactionLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostModelCopyWith<$Res>? get post {
    if (_self.post == null) {
    return null;
  }

  return $PostModelCopyWith<$Res>(_self.post!, (value) {
    return _then(_self.copyWith(post: value));
  });
}
}


/// Adds pattern-matching-related methods to [PostState].
extension PostStatePatterns on PostState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostState value)  $default,){
final _that = this;
switch (_that) {
case _PostState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostState value)?  $default,){
final _that = this;
switch (_that) {
case _PostState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommonStateStatus status,  PostModel? post,  String? failureMessage,  bool isReactionLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostState() when $default != null:
return $default(_that.status,_that.post,_that.failureMessage,_that.isReactionLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommonStateStatus status,  PostModel? post,  String? failureMessage,  bool isReactionLoading)  $default,) {final _that = this;
switch (_that) {
case _PostState():
return $default(_that.status,_that.post,_that.failureMessage,_that.isReactionLoading);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommonStateStatus status,  PostModel? post,  String? failureMessage,  bool isReactionLoading)?  $default,) {final _that = this;
switch (_that) {
case _PostState() when $default != null:
return $default(_that.status,_that.post,_that.failureMessage,_that.isReactionLoading);case _:
  return null;

}
}

}

/// @nodoc


class _PostState implements PostState {
  const _PostState({this.status = CommonStateStatus.initial, this.post, this.failureMessage, this.isReactionLoading = false});
  

@override@JsonKey() final  CommonStateStatus status;
@override final  PostModel? post;
@override final  String? failureMessage;
@override@JsonKey() final  bool isReactionLoading;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostStateCopyWith<_PostState> get copyWith => __$PostStateCopyWithImpl<_PostState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostState&&(identical(other.status, status) || other.status == status)&&(identical(other.post, post) || other.post == post)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.isReactionLoading, isReactionLoading) || other.isReactionLoading == isReactionLoading));
}


@override
int get hashCode => Object.hash(runtimeType,status,post,failureMessage,isReactionLoading);

@override
String toString() {
  return 'PostState(status: $status, post: $post, failureMessage: $failureMessage, isReactionLoading: $isReactionLoading)';
}


}

/// @nodoc
abstract mixin class _$PostStateCopyWith<$Res> implements $PostStateCopyWith<$Res> {
  factory _$PostStateCopyWith(_PostState value, $Res Function(_PostState) _then) = __$PostStateCopyWithImpl;
@override @useResult
$Res call({
 CommonStateStatus status, PostModel? post, String? failureMessage, bool isReactionLoading
});


@override $PostModelCopyWith<$Res>? get post;

}
/// @nodoc
class __$PostStateCopyWithImpl<$Res>
    implements _$PostStateCopyWith<$Res> {
  __$PostStateCopyWithImpl(this._self, this._then);

  final _PostState _self;
  final $Res Function(_PostState) _then;

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? post = freezed,Object? failureMessage = freezed,Object? isReactionLoading = null,}) {
  return _then(_PostState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,post: freezed == post ? _self.post : post // ignore: cast_nullable_to_non_nullable
as PostModel?,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,isReactionLoading: null == isReactionLoading ? _self.isReactionLoading : isReactionLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PostState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PostModelCopyWith<$Res>? get post {
    if (_self.post == null) {
    return null;
  }

  return $PostModelCopyWith<$Res>(_self.post!, (value) {
    return _then(_self.copyWith(post: value));
  });
}
}

// dart format on
