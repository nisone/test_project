// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_post_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreatePostEvent {

 HashMap<String, dynamic> get data; List<File>? get mediaFiles; List<String>? get hashtags; List<String>? get mentions;
/// Create a copy of CreatePostEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatePostEventCopyWith<CreatePostEvent> get copyWith => _$CreatePostEventCopyWithImpl<CreatePostEvent>(this as CreatePostEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatePostEvent&&const DeepCollectionEquality().equals(other.data, data)&&const DeepCollectionEquality().equals(other.mediaFiles, mediaFiles)&&const DeepCollectionEquality().equals(other.hashtags, hashtags)&&const DeepCollectionEquality().equals(other.mentions, mentions));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),const DeepCollectionEquality().hash(mediaFiles),const DeepCollectionEquality().hash(hashtags),const DeepCollectionEquality().hash(mentions));

@override
String toString() {
  return 'CreatePostEvent(data: $data, mediaFiles: $mediaFiles, hashtags: $hashtags, mentions: $mentions)';
}


}

/// @nodoc
abstract mixin class $CreatePostEventCopyWith<$Res>  {
  factory $CreatePostEventCopyWith(CreatePostEvent value, $Res Function(CreatePostEvent) _then) = _$CreatePostEventCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data, List<File>? mediaFiles, List<String>? hashtags, List<String>? mentions
});




}
/// @nodoc
class _$CreatePostEventCopyWithImpl<$Res>
    implements $CreatePostEventCopyWith<$Res> {
  _$CreatePostEventCopyWithImpl(this._self, this._then);

  final CreatePostEvent _self;
  final $Res Function(CreatePostEvent) _then;

/// Create a copy of CreatePostEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? mediaFiles = freezed,Object? hashtags = freezed,Object? mentions = freezed,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,mediaFiles: freezed == mediaFiles ? _self.mediaFiles : mediaFiles // ignore: cast_nullable_to_non_nullable
as List<File>?,hashtags: freezed == hashtags ? _self.hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>?,mentions: freezed == mentions ? _self.mentions : mentions // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatePostEvent].
extension CreatePostEventPatterns on CreatePostEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreatePost value)?  createPost,TResult Function( _UpdatePost value)?  updatePost,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatePost() when createPost != null:
return createPost(_that);case _UpdatePost() when updatePost != null:
return updatePost(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreatePost value)  createPost,required TResult Function( _UpdatePost value)  updatePost,}){
final _that = this;
switch (_that) {
case _CreatePost():
return createPost(_that);case _UpdatePost():
return updatePost(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreatePost value)?  createPost,TResult? Function( _UpdatePost value)?  updatePost,}){
final _that = this;
switch (_that) {
case _CreatePost() when createPost != null:
return createPost(_that);case _UpdatePost() when updatePost != null:
return updatePost(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( HashMap<String, dynamic> data,  List<File>? mediaFiles,  List<String>? hashtags,  List<String>? mentions)?  createPost,TResult Function( String postId,  HashMap<String, dynamic> data,  List<File>? mediaFiles,  List<String>? hashtags,  List<String>? mentions,  List<Map<String, String>>? removedMedias)?  updatePost,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatePost() when createPost != null:
return createPost(_that.data,_that.mediaFiles,_that.hashtags,_that.mentions);case _UpdatePost() when updatePost != null:
return updatePost(_that.postId,_that.data,_that.mediaFiles,_that.hashtags,_that.mentions,_that.removedMedias);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( HashMap<String, dynamic> data,  List<File>? mediaFiles,  List<String>? hashtags,  List<String>? mentions)  createPost,required TResult Function( String postId,  HashMap<String, dynamic> data,  List<File>? mediaFiles,  List<String>? hashtags,  List<String>? mentions,  List<Map<String, String>>? removedMedias)  updatePost,}) {final _that = this;
switch (_that) {
case _CreatePost():
return createPost(_that.data,_that.mediaFiles,_that.hashtags,_that.mentions);case _UpdatePost():
return updatePost(_that.postId,_that.data,_that.mediaFiles,_that.hashtags,_that.mentions,_that.removedMedias);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( HashMap<String, dynamic> data,  List<File>? mediaFiles,  List<String>? hashtags,  List<String>? mentions)?  createPost,TResult? Function( String postId,  HashMap<String, dynamic> data,  List<File>? mediaFiles,  List<String>? hashtags,  List<String>? mentions,  List<Map<String, String>>? removedMedias)?  updatePost,}) {final _that = this;
switch (_that) {
case _CreatePost() when createPost != null:
return createPost(_that.data,_that.mediaFiles,_that.hashtags,_that.mentions);case _UpdatePost() when updatePost != null:
return updatePost(_that.postId,_that.data,_that.mediaFiles,_that.hashtags,_that.mentions,_that.removedMedias);case _:
  return null;

}
}

}

/// @nodoc


class _CreatePost implements CreatePostEvent {
  const _CreatePost({required this.data, final  List<File>? mediaFiles, final  List<String>? hashtags, final  List<String>? mentions}): _mediaFiles = mediaFiles,_hashtags = hashtags,_mentions = mentions;
  

@override final  HashMap<String, dynamic> data;
 final  List<File>? _mediaFiles;
@override List<File>? get mediaFiles {
  final value = _mediaFiles;
  if (value == null) return null;
  if (_mediaFiles is EqualUnmodifiableListView) return _mediaFiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _hashtags;
@override List<String>? get hashtags {
  final value = _hashtags;
  if (value == null) return null;
  if (_hashtags is EqualUnmodifiableListView) return _hashtags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _mentions;
@override List<String>? get mentions {
  final value = _mentions;
  if (value == null) return null;
  if (_mentions is EqualUnmodifiableListView) return _mentions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CreatePostEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePostCopyWith<_CreatePost> get copyWith => __$CreatePostCopyWithImpl<_CreatePost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePost&&const DeepCollectionEquality().equals(other.data, data)&&const DeepCollectionEquality().equals(other._mediaFiles, _mediaFiles)&&const DeepCollectionEquality().equals(other._hashtags, _hashtags)&&const DeepCollectionEquality().equals(other._mentions, _mentions));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),const DeepCollectionEquality().hash(_mediaFiles),const DeepCollectionEquality().hash(_hashtags),const DeepCollectionEquality().hash(_mentions));

@override
String toString() {
  return 'CreatePostEvent.createPost(data: $data, mediaFiles: $mediaFiles, hashtags: $hashtags, mentions: $mentions)';
}


}

/// @nodoc
abstract mixin class _$CreatePostCopyWith<$Res> implements $CreatePostEventCopyWith<$Res> {
  factory _$CreatePostCopyWith(_CreatePost value, $Res Function(_CreatePost) _then) = __$CreatePostCopyWithImpl;
@override @useResult
$Res call({
 HashMap<String, dynamic> data, List<File>? mediaFiles, List<String>? hashtags, List<String>? mentions
});




}
/// @nodoc
class __$CreatePostCopyWithImpl<$Res>
    implements _$CreatePostCopyWith<$Res> {
  __$CreatePostCopyWithImpl(this._self, this._then);

  final _CreatePost _self;
  final $Res Function(_CreatePost) _then;

/// Create a copy of CreatePostEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? mediaFiles = freezed,Object? hashtags = freezed,Object? mentions = freezed,}) {
  return _then(_CreatePost(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,mediaFiles: freezed == mediaFiles ? _self._mediaFiles : mediaFiles // ignore: cast_nullable_to_non_nullable
as List<File>?,hashtags: freezed == hashtags ? _self._hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>?,mentions: freezed == mentions ? _self._mentions : mentions // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

/// @nodoc


class _UpdatePost implements CreatePostEvent {
  const _UpdatePost({required this.postId, required this.data, final  List<File>? mediaFiles, final  List<String>? hashtags, final  List<String>? mentions, final  List<Map<String, String>>? removedMedias}): _mediaFiles = mediaFiles,_hashtags = hashtags,_mentions = mentions,_removedMedias = removedMedias;
  

 final  String postId;
@override final  HashMap<String, dynamic> data;
 final  List<File>? _mediaFiles;
@override List<File>? get mediaFiles {
  final value = _mediaFiles;
  if (value == null) return null;
  if (_mediaFiles is EqualUnmodifiableListView) return _mediaFiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _hashtags;
@override List<String>? get hashtags {
  final value = _hashtags;
  if (value == null) return null;
  if (_hashtags is EqualUnmodifiableListView) return _hashtags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _mentions;
@override List<String>? get mentions {
  final value = _mentions;
  if (value == null) return null;
  if (_mentions is EqualUnmodifiableListView) return _mentions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<Map<String, String>>? _removedMedias;
 List<Map<String, String>>? get removedMedias {
  final value = _removedMedias;
  if (value == null) return null;
  if (_removedMedias is EqualUnmodifiableListView) return _removedMedias;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CreatePostEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePostCopyWith<_UpdatePost> get copyWith => __$UpdatePostCopyWithImpl<_UpdatePost>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePost&&(identical(other.postId, postId) || other.postId == postId)&&const DeepCollectionEquality().equals(other.data, data)&&const DeepCollectionEquality().equals(other._mediaFiles, _mediaFiles)&&const DeepCollectionEquality().equals(other._hashtags, _hashtags)&&const DeepCollectionEquality().equals(other._mentions, _mentions)&&const DeepCollectionEquality().equals(other._removedMedias, _removedMedias));
}


@override
int get hashCode => Object.hash(runtimeType,postId,const DeepCollectionEquality().hash(data),const DeepCollectionEquality().hash(_mediaFiles),const DeepCollectionEquality().hash(_hashtags),const DeepCollectionEquality().hash(_mentions),const DeepCollectionEquality().hash(_removedMedias));

@override
String toString() {
  return 'CreatePostEvent.updatePost(postId: $postId, data: $data, mediaFiles: $mediaFiles, hashtags: $hashtags, mentions: $mentions, removedMedias: $removedMedias)';
}


}

/// @nodoc
abstract mixin class _$UpdatePostCopyWith<$Res> implements $CreatePostEventCopyWith<$Res> {
  factory _$UpdatePostCopyWith(_UpdatePost value, $Res Function(_UpdatePost) _then) = __$UpdatePostCopyWithImpl;
@override @useResult
$Res call({
 String postId, HashMap<String, dynamic> data, List<File>? mediaFiles, List<String>? hashtags, List<String>? mentions, List<Map<String, String>>? removedMedias
});




}
/// @nodoc
class __$UpdatePostCopyWithImpl<$Res>
    implements _$UpdatePostCopyWith<$Res> {
  __$UpdatePostCopyWithImpl(this._self, this._then);

  final _UpdatePost _self;
  final $Res Function(_UpdatePost) _then;

/// Create a copy of CreatePostEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postId = null,Object? data = null,Object? mediaFiles = freezed,Object? hashtags = freezed,Object? mentions = freezed,Object? removedMedias = freezed,}) {
  return _then(_UpdatePost(
postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,mediaFiles: freezed == mediaFiles ? _self._mediaFiles : mediaFiles // ignore: cast_nullable_to_non_nullable
as List<File>?,hashtags: freezed == hashtags ? _self._hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<String>?,mentions: freezed == mentions ? _self._mentions : mentions // ignore: cast_nullable_to_non_nullable
as List<String>?,removedMedias: freezed == removedMedias ? _self._removedMedias : removedMedias // ignore: cast_nullable_to_non_nullable
as List<Map<String, String>>?,
  ));
}


}

/// @nodoc
mixin _$CreatePostState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatePostState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreatePostState()';
}


}

/// @nodoc
class $CreatePostStateCopyWith<$Res>  {
$CreatePostStateCopyWith(CreatePostState _, $Res Function(CreatePostState) __);
}


/// Adds pattern-matching-related methods to [CreatePostState].
extension CreatePostStatePatterns on CreatePostState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Submitting value)?  submitting,TResult Function( _Submitted value)?  submitted,TResult Function( _Failure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Submitting() when submitting != null:
return submitting(_that);case _Submitted() when submitted != null:
return submitted(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Submitting value)  submitting,required TResult Function( _Submitted value)  submitted,required TResult Function( _Failure value)  failure,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Submitting():
return submitting(_that);case _Submitted():
return submitted(_that);case _Failure():
return failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Submitting value)?  submitting,TResult? Function( _Submitted value)?  submitted,TResult? Function( _Failure value)?  failure,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Submitting() when submitting != null:
return submitting(_that);case _Submitted() when submitted != null:
return submitted(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  submitting,TResult Function()?  submitted,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Submitting() when submitting != null:
return submitting();case _Submitted() when submitted != null:
return submitted();case _Failure() when failure != null:
return failure(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  submitting,required TResult Function()  submitted,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Submitting():
return submitting();case _Submitted():
return submitted();case _Failure():
return failure(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  submitting,TResult? Function()?  submitted,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Submitting() when submitting != null:
return submitting();case _Submitted() when submitted != null:
return submitted();case _Failure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements CreatePostState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreatePostState.initial()';
}


}




/// @nodoc


class _Submitting implements CreatePostState {
  const _Submitting();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submitting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreatePostState.submitting()';
}


}




/// @nodoc


class _Submitted implements CreatePostState {
  const _Submitted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submitted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreatePostState.submitted()';
}


}




/// @nodoc


class _Failure implements CreatePostState {
  const _Failure(this.message);
  

 final  String message;

/// Create a copy of CreatePostState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CreatePostState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $CreatePostStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of CreatePostState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Failure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
