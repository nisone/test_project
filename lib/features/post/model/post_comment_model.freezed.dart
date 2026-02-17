// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_comment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostCommentModel {

 String get id;@JsonKey(name: 'post_id') String get postId;@JsonKey(name: 'user_id') String get userId; String get comment;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'media_url') String? get mediaUrl;@JsonKey(name: 'media_type') String? get mediaType;// User details
@JsonKey(name: 'user_fullname') String? get userFullname;@JsonKey(name: 'user_username') String? get userUsername;@JsonKey(name: 'user_profession') String? get userProfession;@JsonKey(name: 'user_profile_image_url') String? get userProfileImageUrl;@JsonKey(name: 'user_is_verified') bool get userIsVerified;// Stats
@JsonKey(name: 'reaction_count') int get reactionCount;// Auth user details
@JsonKey(name: 'auth_user_has_reacted') bool get authUserHasReacted;
/// Create a copy of PostCommentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostCommentModelCopyWith<PostCommentModel> get copyWith => _$PostCommentModelCopyWithImpl<PostCommentModel>(this as PostCommentModel, _$identity);

  /// Serializes this PostCommentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostCommentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.userFullname, userFullname) || other.userFullname == userFullname)&&(identical(other.userUsername, userUsername) || other.userUsername == userUsername)&&(identical(other.userProfession, userProfession) || other.userProfession == userProfession)&&(identical(other.userProfileImageUrl, userProfileImageUrl) || other.userProfileImageUrl == userProfileImageUrl)&&(identical(other.userIsVerified, userIsVerified) || other.userIsVerified == userIsVerified)&&(identical(other.reactionCount, reactionCount) || other.reactionCount == reactionCount)&&(identical(other.authUserHasReacted, authUserHasReacted) || other.authUserHasReacted == authUserHasReacted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,postId,userId,comment,createdAt,updatedAt,mediaUrl,mediaType,userFullname,userUsername,userProfession,userProfileImageUrl,userIsVerified,reactionCount,authUserHasReacted);

@override
String toString() {
  return 'PostCommentModel(id: $id, postId: $postId, userId: $userId, comment: $comment, createdAt: $createdAt, updatedAt: $updatedAt, mediaUrl: $mediaUrl, mediaType: $mediaType, userFullname: $userFullname, userUsername: $userUsername, userProfession: $userProfession, userProfileImageUrl: $userProfileImageUrl, userIsVerified: $userIsVerified, reactionCount: $reactionCount, authUserHasReacted: $authUserHasReacted)';
}


}

/// @nodoc
abstract mixin class $PostCommentModelCopyWith<$Res>  {
  factory $PostCommentModelCopyWith(PostCommentModel value, $Res Function(PostCommentModel) _then) = _$PostCommentModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'post_id') String postId,@JsonKey(name: 'user_id') String userId, String comment,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'media_type') String? mediaType,@JsonKey(name: 'user_fullname') String? userFullname,@JsonKey(name: 'user_username') String? userUsername,@JsonKey(name: 'user_profession') String? userProfession,@JsonKey(name: 'user_profile_image_url') String? userProfileImageUrl,@JsonKey(name: 'user_is_verified') bool userIsVerified,@JsonKey(name: 'reaction_count') int reactionCount,@JsonKey(name: 'auth_user_has_reacted') bool authUserHasReacted
});




}
/// @nodoc
class _$PostCommentModelCopyWithImpl<$Res>
    implements $PostCommentModelCopyWith<$Res> {
  _$PostCommentModelCopyWithImpl(this._self, this._then);

  final PostCommentModel _self;
  final $Res Function(PostCommentModel) _then;

/// Create a copy of PostCommentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? postId = null,Object? userId = null,Object? comment = null,Object? createdAt = null,Object? updatedAt = null,Object? mediaUrl = freezed,Object? mediaType = freezed,Object? userFullname = freezed,Object? userUsername = freezed,Object? userProfession = freezed,Object? userProfileImageUrl = freezed,Object? userIsVerified = null,Object? reactionCount = null,Object? authUserHasReacted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,userFullname: freezed == userFullname ? _self.userFullname : userFullname // ignore: cast_nullable_to_non_nullable
as String?,userUsername: freezed == userUsername ? _self.userUsername : userUsername // ignore: cast_nullable_to_non_nullable
as String?,userProfession: freezed == userProfession ? _self.userProfession : userProfession // ignore: cast_nullable_to_non_nullable
as String?,userProfileImageUrl: freezed == userProfileImageUrl ? _self.userProfileImageUrl : userProfileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,userIsVerified: null == userIsVerified ? _self.userIsVerified : userIsVerified // ignore: cast_nullable_to_non_nullable
as bool,reactionCount: null == reactionCount ? _self.reactionCount : reactionCount // ignore: cast_nullable_to_non_nullable
as int,authUserHasReacted: null == authUserHasReacted ? _self.authUserHasReacted : authUserHasReacted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PostCommentModel].
extension PostCommentModelPatterns on PostCommentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostCommentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostCommentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostCommentModel value)  $default,){
final _that = this;
switch (_that) {
case _PostCommentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostCommentModel value)?  $default,){
final _that = this;
switch (_that) {
case _PostCommentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'post_id')  String postId, @JsonKey(name: 'user_id')  String userId,  String comment, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'user_fullname')  String? userFullname, @JsonKey(name: 'user_username')  String? userUsername, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'user_profile_image_url')  String? userProfileImageUrl, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'reaction_count')  int reactionCount, @JsonKey(name: 'auth_user_has_reacted')  bool authUserHasReacted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostCommentModel() when $default != null:
return $default(_that.id,_that.postId,_that.userId,_that.comment,_that.createdAt,_that.updatedAt,_that.mediaUrl,_that.mediaType,_that.userFullname,_that.userUsername,_that.userProfession,_that.userProfileImageUrl,_that.userIsVerified,_that.reactionCount,_that.authUserHasReacted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'post_id')  String postId, @JsonKey(name: 'user_id')  String userId,  String comment, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'user_fullname')  String? userFullname, @JsonKey(name: 'user_username')  String? userUsername, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'user_profile_image_url')  String? userProfileImageUrl, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'reaction_count')  int reactionCount, @JsonKey(name: 'auth_user_has_reacted')  bool authUserHasReacted)  $default,) {final _that = this;
switch (_that) {
case _PostCommentModel():
return $default(_that.id,_that.postId,_that.userId,_that.comment,_that.createdAt,_that.updatedAt,_that.mediaUrl,_that.mediaType,_that.userFullname,_that.userUsername,_that.userProfession,_that.userProfileImageUrl,_that.userIsVerified,_that.reactionCount,_that.authUserHasReacted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'post_id')  String postId, @JsonKey(name: 'user_id')  String userId,  String comment, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'user_fullname')  String? userFullname, @JsonKey(name: 'user_username')  String? userUsername, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'user_profile_image_url')  String? userProfileImageUrl, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'reaction_count')  int reactionCount, @JsonKey(name: 'auth_user_has_reacted')  bool authUserHasReacted)?  $default,) {final _that = this;
switch (_that) {
case _PostCommentModel() when $default != null:
return $default(_that.id,_that.postId,_that.userId,_that.comment,_that.createdAt,_that.updatedAt,_that.mediaUrl,_that.mediaType,_that.userFullname,_that.userUsername,_that.userProfession,_that.userProfileImageUrl,_that.userIsVerified,_that.reactionCount,_that.authUserHasReacted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PostCommentModel implements PostCommentModel {
  const _PostCommentModel({required this.id, @JsonKey(name: 'post_id') required this.postId, @JsonKey(name: 'user_id') required this.userId, required this.comment, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'media_url') this.mediaUrl, @JsonKey(name: 'media_type') this.mediaType, @JsonKey(name: 'user_fullname') this.userFullname, @JsonKey(name: 'user_username') this.userUsername, @JsonKey(name: 'user_profession') this.userProfession, @JsonKey(name: 'user_profile_image_url') this.userProfileImageUrl, @JsonKey(name: 'user_is_verified') this.userIsVerified = false, @JsonKey(name: 'reaction_count') this.reactionCount = 0, @JsonKey(name: 'auth_user_has_reacted') this.authUserHasReacted = false});
  factory _PostCommentModel.fromJson(Map<String, dynamic> json) => _$PostCommentModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'post_id') final  String postId;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  String comment;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'media_url') final  String? mediaUrl;
@override@JsonKey(name: 'media_type') final  String? mediaType;
// User details
@override@JsonKey(name: 'user_fullname') final  String? userFullname;
@override@JsonKey(name: 'user_username') final  String? userUsername;
@override@JsonKey(name: 'user_profession') final  String? userProfession;
@override@JsonKey(name: 'user_profile_image_url') final  String? userProfileImageUrl;
@override@JsonKey(name: 'user_is_verified') final  bool userIsVerified;
// Stats
@override@JsonKey(name: 'reaction_count') final  int reactionCount;
// Auth user details
@override@JsonKey(name: 'auth_user_has_reacted') final  bool authUserHasReacted;

/// Create a copy of PostCommentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostCommentModelCopyWith<_PostCommentModel> get copyWith => __$PostCommentModelCopyWithImpl<_PostCommentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PostCommentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostCommentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.postId, postId) || other.postId == postId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.userFullname, userFullname) || other.userFullname == userFullname)&&(identical(other.userUsername, userUsername) || other.userUsername == userUsername)&&(identical(other.userProfession, userProfession) || other.userProfession == userProfession)&&(identical(other.userProfileImageUrl, userProfileImageUrl) || other.userProfileImageUrl == userProfileImageUrl)&&(identical(other.userIsVerified, userIsVerified) || other.userIsVerified == userIsVerified)&&(identical(other.reactionCount, reactionCount) || other.reactionCount == reactionCount)&&(identical(other.authUserHasReacted, authUserHasReacted) || other.authUserHasReacted == authUserHasReacted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,postId,userId,comment,createdAt,updatedAt,mediaUrl,mediaType,userFullname,userUsername,userProfession,userProfileImageUrl,userIsVerified,reactionCount,authUserHasReacted);

@override
String toString() {
  return 'PostCommentModel(id: $id, postId: $postId, userId: $userId, comment: $comment, createdAt: $createdAt, updatedAt: $updatedAt, mediaUrl: $mediaUrl, mediaType: $mediaType, userFullname: $userFullname, userUsername: $userUsername, userProfession: $userProfession, userProfileImageUrl: $userProfileImageUrl, userIsVerified: $userIsVerified, reactionCount: $reactionCount, authUserHasReacted: $authUserHasReacted)';
}


}

/// @nodoc
abstract mixin class _$PostCommentModelCopyWith<$Res> implements $PostCommentModelCopyWith<$Res> {
  factory _$PostCommentModelCopyWith(_PostCommentModel value, $Res Function(_PostCommentModel) _then) = __$PostCommentModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'post_id') String postId,@JsonKey(name: 'user_id') String userId, String comment,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'media_type') String? mediaType,@JsonKey(name: 'user_fullname') String? userFullname,@JsonKey(name: 'user_username') String? userUsername,@JsonKey(name: 'user_profession') String? userProfession,@JsonKey(name: 'user_profile_image_url') String? userProfileImageUrl,@JsonKey(name: 'user_is_verified') bool userIsVerified,@JsonKey(name: 'reaction_count') int reactionCount,@JsonKey(name: 'auth_user_has_reacted') bool authUserHasReacted
});




}
/// @nodoc
class __$PostCommentModelCopyWithImpl<$Res>
    implements _$PostCommentModelCopyWith<$Res> {
  __$PostCommentModelCopyWithImpl(this._self, this._then);

  final _PostCommentModel _self;
  final $Res Function(_PostCommentModel) _then;

/// Create a copy of PostCommentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? postId = null,Object? userId = null,Object? comment = null,Object? createdAt = null,Object? updatedAt = null,Object? mediaUrl = freezed,Object? mediaType = freezed,Object? userFullname = freezed,Object? userUsername = freezed,Object? userProfession = freezed,Object? userProfileImageUrl = freezed,Object? userIsVerified = null,Object? reactionCount = null,Object? authUserHasReacted = null,}) {
  return _then(_PostCommentModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,postId: null == postId ? _self.postId : postId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,userFullname: freezed == userFullname ? _self.userFullname : userFullname // ignore: cast_nullable_to_non_nullable
as String?,userUsername: freezed == userUsername ? _self.userUsername : userUsername // ignore: cast_nullable_to_non_nullable
as String?,userProfession: freezed == userProfession ? _self.userProfession : userProfession // ignore: cast_nullable_to_non_nullable
as String?,userProfileImageUrl: freezed == userProfileImageUrl ? _self.userProfileImageUrl : userProfileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,userIsVerified: null == userIsVerified ? _self.userIsVerified : userIsVerified // ignore: cast_nullable_to_non_nullable
as bool,reactionCount: null == reactionCount ? _self.reactionCount : reactionCount // ignore: cast_nullable_to_non_nullable
as int,authUserHasReacted: null == authUserHasReacted ? _self.authUserHasReacted : authUserHasReacted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
