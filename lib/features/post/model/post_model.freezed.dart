// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostModel {

 String get id;@JsonKey(name: 'user_id') String get userId; String get content;@JsonKey(name: 'post_type') String get postType;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;// User details
@JsonKey(name: 'user_fullname') String? get userFullname; String? get username;@JsonKey(name: 'user_profession') String? get userProfession;@JsonKey(name: 'user_profile_image_url') String? get userProfileImageUrl;@JsonKey(name: 'user_is_verified') bool get userIsVerified;// Stats
@JsonKey(name: 'views_count') int get viewsCount;@JsonKey(name: 'comment_count') int get commentCount;@JsonKey(name: 'reaction_count') int get reactionCount;@JsonKey(name: 'share_count') int get shareCount;// Auth user details
@JsonKey(name: 'auth_user_has_reacted') bool get authUserHasReacted;@JsonKey(name: 'auth_user_has_viewed') bool get authUserHasViewed;// Media (populated separately)
 List<PostMediaModel> get medias;
/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostModelCopyWith<PostModel> get copyWith => _$PostModelCopyWithImpl<PostModel>(this as PostModel, _$identity);

  /// Serializes this PostModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.content, content) || other.content == content)&&(identical(other.postType, postType) || other.postType == postType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.userFullname, userFullname) || other.userFullname == userFullname)&&(identical(other.username, username) || other.username == username)&&(identical(other.userProfession, userProfession) || other.userProfession == userProfession)&&(identical(other.userProfileImageUrl, userProfileImageUrl) || other.userProfileImageUrl == userProfileImageUrl)&&(identical(other.userIsVerified, userIsVerified) || other.userIsVerified == userIsVerified)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.reactionCount, reactionCount) || other.reactionCount == reactionCount)&&(identical(other.shareCount, shareCount) || other.shareCount == shareCount)&&(identical(other.authUserHasReacted, authUserHasReacted) || other.authUserHasReacted == authUserHasReacted)&&(identical(other.authUserHasViewed, authUserHasViewed) || other.authUserHasViewed == authUserHasViewed)&&const DeepCollectionEquality().equals(other.medias, medias));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,content,postType,createdAt,updatedAt,userFullname,username,userProfession,userProfileImageUrl,userIsVerified,viewsCount,commentCount,reactionCount,shareCount,authUserHasReacted,authUserHasViewed,const DeepCollectionEquality().hash(medias));

@override
String toString() {
  return 'PostModel(id: $id, userId: $userId, content: $content, postType: $postType, createdAt: $createdAt, updatedAt: $updatedAt, userFullname: $userFullname, username: $username, userProfession: $userProfession, userProfileImageUrl: $userProfileImageUrl, userIsVerified: $userIsVerified, viewsCount: $viewsCount, commentCount: $commentCount, reactionCount: $reactionCount, shareCount: $shareCount, authUserHasReacted: $authUserHasReacted, authUserHasViewed: $authUserHasViewed, medias: $medias)';
}


}

/// @nodoc
abstract mixin class $PostModelCopyWith<$Res>  {
  factory $PostModelCopyWith(PostModel value, $Res Function(PostModel) _then) = _$PostModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String content,@JsonKey(name: 'post_type') String postType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'user_fullname') String? userFullname, String? username,@JsonKey(name: 'user_profession') String? userProfession,@JsonKey(name: 'user_profile_image_url') String? userProfileImageUrl,@JsonKey(name: 'user_is_verified') bool userIsVerified,@JsonKey(name: 'views_count') int viewsCount,@JsonKey(name: 'comment_count') int commentCount,@JsonKey(name: 'reaction_count') int reactionCount,@JsonKey(name: 'share_count') int shareCount,@JsonKey(name: 'auth_user_has_reacted') bool authUserHasReacted,@JsonKey(name: 'auth_user_has_viewed') bool authUserHasViewed, List<PostMediaModel> medias
});




}
/// @nodoc
class _$PostModelCopyWithImpl<$Res>
    implements $PostModelCopyWith<$Res> {
  _$PostModelCopyWithImpl(this._self, this._then);

  final PostModel _self;
  final $Res Function(PostModel) _then;

/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? content = null,Object? postType = null,Object? createdAt = null,Object? updatedAt = null,Object? userFullname = freezed,Object? username = freezed,Object? userProfession = freezed,Object? userProfileImageUrl = freezed,Object? userIsVerified = null,Object? viewsCount = null,Object? commentCount = null,Object? reactionCount = null,Object? shareCount = null,Object? authUserHasReacted = null,Object? authUserHasViewed = null,Object? medias = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,postType: null == postType ? _self.postType : postType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,userFullname: freezed == userFullname ? _self.userFullname : userFullname // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,userProfession: freezed == userProfession ? _self.userProfession : userProfession // ignore: cast_nullable_to_non_nullable
as String?,userProfileImageUrl: freezed == userProfileImageUrl ? _self.userProfileImageUrl : userProfileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,userIsVerified: null == userIsVerified ? _self.userIsVerified : userIsVerified // ignore: cast_nullable_to_non_nullable
as bool,viewsCount: null == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,reactionCount: null == reactionCount ? _self.reactionCount : reactionCount // ignore: cast_nullable_to_non_nullable
as int,shareCount: null == shareCount ? _self.shareCount : shareCount // ignore: cast_nullable_to_non_nullable
as int,authUserHasReacted: null == authUserHasReacted ? _self.authUserHasReacted : authUserHasReacted // ignore: cast_nullable_to_non_nullable
as bool,authUserHasViewed: null == authUserHasViewed ? _self.authUserHasViewed : authUserHasViewed // ignore: cast_nullable_to_non_nullable
as bool,medias: null == medias ? _self.medias : medias // ignore: cast_nullable_to_non_nullable
as List<PostMediaModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [PostModel].
extension PostModelPatterns on PostModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostModel value)  $default,){
final _that = this;
switch (_that) {
case _PostModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostModel value)?  $default,){
final _that = this;
switch (_that) {
case _PostModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String content, @JsonKey(name: 'post_type')  String postType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'user_fullname')  String? userFullname,  String? username, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'user_profile_image_url')  String? userProfileImageUrl, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'views_count')  int viewsCount, @JsonKey(name: 'comment_count')  int commentCount, @JsonKey(name: 'reaction_count')  int reactionCount, @JsonKey(name: 'share_count')  int shareCount, @JsonKey(name: 'auth_user_has_reacted')  bool authUserHasReacted, @JsonKey(name: 'auth_user_has_viewed')  bool authUserHasViewed,  List<PostMediaModel> medias)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostModel() when $default != null:
return $default(_that.id,_that.userId,_that.content,_that.postType,_that.createdAt,_that.updatedAt,_that.userFullname,_that.username,_that.userProfession,_that.userProfileImageUrl,_that.userIsVerified,_that.viewsCount,_that.commentCount,_that.reactionCount,_that.shareCount,_that.authUserHasReacted,_that.authUserHasViewed,_that.medias);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String content, @JsonKey(name: 'post_type')  String postType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'user_fullname')  String? userFullname,  String? username, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'user_profile_image_url')  String? userProfileImageUrl, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'views_count')  int viewsCount, @JsonKey(name: 'comment_count')  int commentCount, @JsonKey(name: 'reaction_count')  int reactionCount, @JsonKey(name: 'share_count')  int shareCount, @JsonKey(name: 'auth_user_has_reacted')  bool authUserHasReacted, @JsonKey(name: 'auth_user_has_viewed')  bool authUserHasViewed,  List<PostMediaModel> medias)  $default,) {final _that = this;
switch (_that) {
case _PostModel():
return $default(_that.id,_that.userId,_that.content,_that.postType,_that.createdAt,_that.updatedAt,_that.userFullname,_that.username,_that.userProfession,_that.userProfileImageUrl,_that.userIsVerified,_that.viewsCount,_that.commentCount,_that.reactionCount,_that.shareCount,_that.authUserHasReacted,_that.authUserHasViewed,_that.medias);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId,  String content, @JsonKey(name: 'post_type')  String postType, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'user_fullname')  String? userFullname,  String? username, @JsonKey(name: 'user_profession')  String? userProfession, @JsonKey(name: 'user_profile_image_url')  String? userProfileImageUrl, @JsonKey(name: 'user_is_verified')  bool userIsVerified, @JsonKey(name: 'views_count')  int viewsCount, @JsonKey(name: 'comment_count')  int commentCount, @JsonKey(name: 'reaction_count')  int reactionCount, @JsonKey(name: 'share_count')  int shareCount, @JsonKey(name: 'auth_user_has_reacted')  bool authUserHasReacted, @JsonKey(name: 'auth_user_has_viewed')  bool authUserHasViewed,  List<PostMediaModel> medias)?  $default,) {final _that = this;
switch (_that) {
case _PostModel() when $default != null:
return $default(_that.id,_that.userId,_that.content,_that.postType,_that.createdAt,_that.updatedAt,_that.userFullname,_that.username,_that.userProfession,_that.userProfileImageUrl,_that.userIsVerified,_that.viewsCount,_that.commentCount,_that.reactionCount,_that.shareCount,_that.authUserHasReacted,_that.authUserHasViewed,_that.medias);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PostModel implements PostModel {
  const _PostModel({required this.id, @JsonKey(name: 'user_id') required this.userId, required this.content, @JsonKey(name: 'post_type') required this.postType, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'user_fullname') this.userFullname, this.username, @JsonKey(name: 'user_profession') this.userProfession, @JsonKey(name: 'user_profile_image_url') this.userProfileImageUrl, @JsonKey(name: 'user_is_verified') this.userIsVerified = false, @JsonKey(name: 'views_count') this.viewsCount = 0, @JsonKey(name: 'comment_count') this.commentCount = 0, @JsonKey(name: 'reaction_count') this.reactionCount = 0, @JsonKey(name: 'share_count') this.shareCount = 0, @JsonKey(name: 'auth_user_has_reacted') this.authUserHasReacted = false, @JsonKey(name: 'auth_user_has_viewed') this.authUserHasViewed = false, final  List<PostMediaModel> medias = const []}): _medias = medias;
  factory _PostModel.fromJson(Map<String, dynamic> json) => _$PostModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  String content;
@override@JsonKey(name: 'post_type') final  String postType;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
// User details
@override@JsonKey(name: 'user_fullname') final  String? userFullname;
@override final  String? username;
@override@JsonKey(name: 'user_profession') final  String? userProfession;
@override@JsonKey(name: 'user_profile_image_url') final  String? userProfileImageUrl;
@override@JsonKey(name: 'user_is_verified') final  bool userIsVerified;
// Stats
@override@JsonKey(name: 'views_count') final  int viewsCount;
@override@JsonKey(name: 'comment_count') final  int commentCount;
@override@JsonKey(name: 'reaction_count') final  int reactionCount;
@override@JsonKey(name: 'share_count') final  int shareCount;
// Auth user details
@override@JsonKey(name: 'auth_user_has_reacted') final  bool authUserHasReacted;
@override@JsonKey(name: 'auth_user_has_viewed') final  bool authUserHasViewed;
// Media (populated separately)
 final  List<PostMediaModel> _medias;
// Media (populated separately)
@override@JsonKey() List<PostMediaModel> get medias {
  if (_medias is EqualUnmodifiableListView) return _medias;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_medias);
}


/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostModelCopyWith<_PostModel> get copyWith => __$PostModelCopyWithImpl<_PostModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PostModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.content, content) || other.content == content)&&(identical(other.postType, postType) || other.postType == postType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.userFullname, userFullname) || other.userFullname == userFullname)&&(identical(other.username, username) || other.username == username)&&(identical(other.userProfession, userProfession) || other.userProfession == userProfession)&&(identical(other.userProfileImageUrl, userProfileImageUrl) || other.userProfileImageUrl == userProfileImageUrl)&&(identical(other.userIsVerified, userIsVerified) || other.userIsVerified == userIsVerified)&&(identical(other.viewsCount, viewsCount) || other.viewsCount == viewsCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.reactionCount, reactionCount) || other.reactionCount == reactionCount)&&(identical(other.shareCount, shareCount) || other.shareCount == shareCount)&&(identical(other.authUserHasReacted, authUserHasReacted) || other.authUserHasReacted == authUserHasReacted)&&(identical(other.authUserHasViewed, authUserHasViewed) || other.authUserHasViewed == authUserHasViewed)&&const DeepCollectionEquality().equals(other._medias, _medias));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,content,postType,createdAt,updatedAt,userFullname,username,userProfession,userProfileImageUrl,userIsVerified,viewsCount,commentCount,reactionCount,shareCount,authUserHasReacted,authUserHasViewed,const DeepCollectionEquality().hash(_medias));

@override
String toString() {
  return 'PostModel(id: $id, userId: $userId, content: $content, postType: $postType, createdAt: $createdAt, updatedAt: $updatedAt, userFullname: $userFullname, username: $username, userProfession: $userProfession, userProfileImageUrl: $userProfileImageUrl, userIsVerified: $userIsVerified, viewsCount: $viewsCount, commentCount: $commentCount, reactionCount: $reactionCount, shareCount: $shareCount, authUserHasReacted: $authUserHasReacted, authUserHasViewed: $authUserHasViewed, medias: $medias)';
}


}

/// @nodoc
abstract mixin class _$PostModelCopyWith<$Res> implements $PostModelCopyWith<$Res> {
  factory _$PostModelCopyWith(_PostModel value, $Res Function(_PostModel) _then) = __$PostModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String content,@JsonKey(name: 'post_type') String postType,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'user_fullname') String? userFullname, String? username,@JsonKey(name: 'user_profession') String? userProfession,@JsonKey(name: 'user_profile_image_url') String? userProfileImageUrl,@JsonKey(name: 'user_is_verified') bool userIsVerified,@JsonKey(name: 'views_count') int viewsCount,@JsonKey(name: 'comment_count') int commentCount,@JsonKey(name: 'reaction_count') int reactionCount,@JsonKey(name: 'share_count') int shareCount,@JsonKey(name: 'auth_user_has_reacted') bool authUserHasReacted,@JsonKey(name: 'auth_user_has_viewed') bool authUserHasViewed, List<PostMediaModel> medias
});




}
/// @nodoc
class __$PostModelCopyWithImpl<$Res>
    implements _$PostModelCopyWith<$Res> {
  __$PostModelCopyWithImpl(this._self, this._then);

  final _PostModel _self;
  final $Res Function(_PostModel) _then;

/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? content = null,Object? postType = null,Object? createdAt = null,Object? updatedAt = null,Object? userFullname = freezed,Object? username = freezed,Object? userProfession = freezed,Object? userProfileImageUrl = freezed,Object? userIsVerified = null,Object? viewsCount = null,Object? commentCount = null,Object? reactionCount = null,Object? shareCount = null,Object? authUserHasReacted = null,Object? authUserHasViewed = null,Object? medias = null,}) {
  return _then(_PostModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,postType: null == postType ? _self.postType : postType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,userFullname: freezed == userFullname ? _self.userFullname : userFullname // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,userProfession: freezed == userProfession ? _self.userProfession : userProfession // ignore: cast_nullable_to_non_nullable
as String?,userProfileImageUrl: freezed == userProfileImageUrl ? _self.userProfileImageUrl : userProfileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,userIsVerified: null == userIsVerified ? _self.userIsVerified : userIsVerified // ignore: cast_nullable_to_non_nullable
as bool,viewsCount: null == viewsCount ? _self.viewsCount : viewsCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,reactionCount: null == reactionCount ? _self.reactionCount : reactionCount // ignore: cast_nullable_to_non_nullable
as int,shareCount: null == shareCount ? _self.shareCount : shareCount // ignore: cast_nullable_to_non_nullable
as int,authUserHasReacted: null == authUserHasReacted ? _self.authUserHasReacted : authUserHasReacted // ignore: cast_nullable_to_non_nullable
as bool,authUserHasViewed: null == authUserHasViewed ? _self.authUserHasViewed : authUserHasViewed // ignore: cast_nullable_to_non_nullable
as bool,medias: null == medias ? _self._medias : medias // ignore: cast_nullable_to_non_nullable
as List<PostMediaModel>,
  ));
}


}

// dart format on
