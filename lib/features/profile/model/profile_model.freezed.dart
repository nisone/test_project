// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileModel {

 String get id; String get email; String get username; String get fullname; String get role;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt; String? get profession; String? get bio;@JsonKey(name: 'profile_image_url') String? get profileImageUrl;@JsonKey(name: 'is_verified') bool get isVerified;@JsonKey(name: 'following_count') int get followingCount;@JsonKey(name: 'followers_count') int get followersCount;@JsonKey(name: 'post_count') int get postCount;@JsonKey(name: 'auth_user_blocked') bool get authUserBlocked;@JsonKey(name: 'auth_user_is_following') bool get authUserIsFollowing;
/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileModelCopyWith<ProfileModel> get copyWith => _$ProfileModelCopyWithImpl<ProfileModel>(this as ProfileModel, _$identity);

  /// Serializes this ProfileModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.role, role) || other.role == role)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.profileImageUrl, profileImageUrl) || other.profileImageUrl == profileImageUrl)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount)&&(identical(other.followersCount, followersCount) || other.followersCount == followersCount)&&(identical(other.postCount, postCount) || other.postCount == postCount)&&(identical(other.authUserBlocked, authUserBlocked) || other.authUserBlocked == authUserBlocked)&&(identical(other.authUserIsFollowing, authUserIsFollowing) || other.authUserIsFollowing == authUserIsFollowing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,username,fullname,role,createdAt,updatedAt,profession,bio,profileImageUrl,isVerified,followingCount,followersCount,postCount,authUserBlocked,authUserIsFollowing);

@override
String toString() {
  return 'ProfileModel(id: $id, email: $email, username: $username, fullname: $fullname, role: $role, createdAt: $createdAt, updatedAt: $updatedAt, profession: $profession, bio: $bio, profileImageUrl: $profileImageUrl, isVerified: $isVerified, followingCount: $followingCount, followersCount: $followersCount, postCount: $postCount, authUserBlocked: $authUserBlocked, authUserIsFollowing: $authUserIsFollowing)';
}


}

/// @nodoc
abstract mixin class $ProfileModelCopyWith<$Res>  {
  factory $ProfileModelCopyWith(ProfileModel value, $Res Function(ProfileModel) _then) = _$ProfileModelCopyWithImpl;
@useResult
$Res call({
 String id, String email, String username, String fullname, String role,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt, String? profession, String? bio,@JsonKey(name: 'profile_image_url') String? profileImageUrl,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'following_count') int followingCount,@JsonKey(name: 'followers_count') int followersCount,@JsonKey(name: 'post_count') int postCount,@JsonKey(name: 'auth_user_blocked') bool authUserBlocked,@JsonKey(name: 'auth_user_is_following') bool authUserIsFollowing
});




}
/// @nodoc
class _$ProfileModelCopyWithImpl<$Res>
    implements $ProfileModelCopyWith<$Res> {
  _$ProfileModelCopyWithImpl(this._self, this._then);

  final ProfileModel _self;
  final $Res Function(ProfileModel) _then;

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? username = null,Object? fullname = null,Object? role = null,Object? createdAt = null,Object? updatedAt = null,Object? profession = freezed,Object? bio = freezed,Object? profileImageUrl = freezed,Object? isVerified = null,Object? followingCount = null,Object? followersCount = null,Object? postCount = null,Object? authUserBlocked = null,Object? authUserIsFollowing = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,fullname: null == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,followersCount: null == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int,postCount: null == postCount ? _self.postCount : postCount // ignore: cast_nullable_to_non_nullable
as int,authUserBlocked: null == authUserBlocked ? _self.authUserBlocked : authUserBlocked // ignore: cast_nullable_to_non_nullable
as bool,authUserIsFollowing: null == authUserIsFollowing ? _self.authUserIsFollowing : authUserIsFollowing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileModel].
extension ProfileModelPatterns on ProfileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String username,  String fullname,  String role, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  String? profession,  String? bio, @JsonKey(name: 'profile_image_url')  String? profileImageUrl, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'following_count')  int followingCount, @JsonKey(name: 'followers_count')  int followersCount, @JsonKey(name: 'post_count')  int postCount, @JsonKey(name: 'auth_user_blocked')  bool authUserBlocked, @JsonKey(name: 'auth_user_is_following')  bool authUserIsFollowing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
return $default(_that.id,_that.email,_that.username,_that.fullname,_that.role,_that.createdAt,_that.updatedAt,_that.profession,_that.bio,_that.profileImageUrl,_that.isVerified,_that.followingCount,_that.followersCount,_that.postCount,_that.authUserBlocked,_that.authUserIsFollowing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String username,  String fullname,  String role, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  String? profession,  String? bio, @JsonKey(name: 'profile_image_url')  String? profileImageUrl, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'following_count')  int followingCount, @JsonKey(name: 'followers_count')  int followersCount, @JsonKey(name: 'post_count')  int postCount, @JsonKey(name: 'auth_user_blocked')  bool authUserBlocked, @JsonKey(name: 'auth_user_is_following')  bool authUserIsFollowing)  $default,) {final _that = this;
switch (_that) {
case _ProfileModel():
return $default(_that.id,_that.email,_that.username,_that.fullname,_that.role,_that.createdAt,_that.updatedAt,_that.profession,_that.bio,_that.profileImageUrl,_that.isVerified,_that.followingCount,_that.followersCount,_that.postCount,_that.authUserBlocked,_that.authUserIsFollowing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String username,  String fullname,  String role, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt,  String? profession,  String? bio, @JsonKey(name: 'profile_image_url')  String? profileImageUrl, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'following_count')  int followingCount, @JsonKey(name: 'followers_count')  int followersCount, @JsonKey(name: 'post_count')  int postCount, @JsonKey(name: 'auth_user_blocked')  bool authUserBlocked, @JsonKey(name: 'auth_user_is_following')  bool authUserIsFollowing)?  $default,) {final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
return $default(_that.id,_that.email,_that.username,_that.fullname,_that.role,_that.createdAt,_that.updatedAt,_that.profession,_that.bio,_that.profileImageUrl,_that.isVerified,_that.followingCount,_that.followersCount,_that.postCount,_that.authUserBlocked,_that.authUserIsFollowing);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileModel implements ProfileModel {
  const _ProfileModel({required this.id, required this.email, required this.username, required this.fullname, required this.role, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, this.profession, this.bio, @JsonKey(name: 'profile_image_url') this.profileImageUrl, @JsonKey(name: 'is_verified') this.isVerified = false, @JsonKey(name: 'following_count') this.followingCount = 0, @JsonKey(name: 'followers_count') this.followersCount = 0, @JsonKey(name: 'post_count') this.postCount = 0, @JsonKey(name: 'auth_user_blocked') this.authUserBlocked = false, @JsonKey(name: 'auth_user_is_following') this.authUserIsFollowing = false});
  factory _ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

@override final  String id;
@override final  String email;
@override final  String username;
@override final  String fullname;
@override final  String role;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override final  String? profession;
@override final  String? bio;
@override@JsonKey(name: 'profile_image_url') final  String? profileImageUrl;
@override@JsonKey(name: 'is_verified') final  bool isVerified;
@override@JsonKey(name: 'following_count') final  int followingCount;
@override@JsonKey(name: 'followers_count') final  int followersCount;
@override@JsonKey(name: 'post_count') final  int postCount;
@override@JsonKey(name: 'auth_user_blocked') final  bool authUserBlocked;
@override@JsonKey(name: 'auth_user_is_following') final  bool authUserIsFollowing;

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileModelCopyWith<_ProfileModel> get copyWith => __$ProfileModelCopyWithImpl<_ProfileModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.username, username) || other.username == username)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.role, role) || other.role == role)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.profileImageUrl, profileImageUrl) || other.profileImageUrl == profileImageUrl)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount)&&(identical(other.followersCount, followersCount) || other.followersCount == followersCount)&&(identical(other.postCount, postCount) || other.postCount == postCount)&&(identical(other.authUserBlocked, authUserBlocked) || other.authUserBlocked == authUserBlocked)&&(identical(other.authUserIsFollowing, authUserIsFollowing) || other.authUserIsFollowing == authUserIsFollowing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,username,fullname,role,createdAt,updatedAt,profession,bio,profileImageUrl,isVerified,followingCount,followersCount,postCount,authUserBlocked,authUserIsFollowing);

@override
String toString() {
  return 'ProfileModel(id: $id, email: $email, username: $username, fullname: $fullname, role: $role, createdAt: $createdAt, updatedAt: $updatedAt, profession: $profession, bio: $bio, profileImageUrl: $profileImageUrl, isVerified: $isVerified, followingCount: $followingCount, followersCount: $followersCount, postCount: $postCount, authUserBlocked: $authUserBlocked, authUserIsFollowing: $authUserIsFollowing)';
}


}

/// @nodoc
abstract mixin class _$ProfileModelCopyWith<$Res> implements $ProfileModelCopyWith<$Res> {
  factory _$ProfileModelCopyWith(_ProfileModel value, $Res Function(_ProfileModel) _then) = __$ProfileModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String username, String fullname, String role,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt, String? profession, String? bio,@JsonKey(name: 'profile_image_url') String? profileImageUrl,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'following_count') int followingCount,@JsonKey(name: 'followers_count') int followersCount,@JsonKey(name: 'post_count') int postCount,@JsonKey(name: 'auth_user_blocked') bool authUserBlocked,@JsonKey(name: 'auth_user_is_following') bool authUserIsFollowing
});




}
/// @nodoc
class __$ProfileModelCopyWithImpl<$Res>
    implements _$ProfileModelCopyWith<$Res> {
  __$ProfileModelCopyWithImpl(this._self, this._then);

  final _ProfileModel _self;
  final $Res Function(_ProfileModel) _then;

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? username = null,Object? fullname = null,Object? role = null,Object? createdAt = null,Object? updatedAt = null,Object? profession = freezed,Object? bio = freezed,Object? profileImageUrl = freezed,Object? isVerified = null,Object? followingCount = null,Object? followersCount = null,Object? postCount = null,Object? authUserBlocked = null,Object? authUserIsFollowing = null,}) {
  return _then(_ProfileModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,fullname: null == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,followersCount: null == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int,postCount: null == postCount ? _self.postCount : postCount // ignore: cast_nullable_to_non_nullable
as int,authUserBlocked: null == authUserBlocked ? _self.authUserBlocked : authUserBlocked // ignore: cast_nullable_to_non_nullable
as bool,authUserIsFollowing: null == authUserIsFollowing ? _self.authUserIsFollowing : authUserIsFollowing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
