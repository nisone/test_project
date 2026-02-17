// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreateProfile value)?  createProfile,TResult Function( _UpdateProfile value)?  updateProfile,TResult Function( _DeleteProfile value)?  deleteProfile,TResult Function( _GetProfile value)?  getProfile,TResult Function( _GetProfileByUserName value)?  getProfileByUserName,TResult Function( _FollowUser value)?  followUser,TResult Function( _UnfollowUser value)?  unfollowUser,TResult Function( _BlockUser value)?  blockUser,TResult Function( _UnblockUser value)?  unblockUser,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateProfile() when createProfile != null:
return createProfile(_that);case _UpdateProfile() when updateProfile != null:
return updateProfile(_that);case _DeleteProfile() when deleteProfile != null:
return deleteProfile(_that);case _GetProfile() when getProfile != null:
return getProfile(_that);case _GetProfileByUserName() when getProfileByUserName != null:
return getProfileByUserName(_that);case _FollowUser() when followUser != null:
return followUser(_that);case _UnfollowUser() when unfollowUser != null:
return unfollowUser(_that);case _BlockUser() when blockUser != null:
return blockUser(_that);case _UnblockUser() when unblockUser != null:
return unblockUser(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreateProfile value)  createProfile,required TResult Function( _UpdateProfile value)  updateProfile,required TResult Function( _DeleteProfile value)  deleteProfile,required TResult Function( _GetProfile value)  getProfile,required TResult Function( _GetProfileByUserName value)  getProfileByUserName,required TResult Function( _FollowUser value)  followUser,required TResult Function( _UnfollowUser value)  unfollowUser,required TResult Function( _BlockUser value)  blockUser,required TResult Function( _UnblockUser value)  unblockUser,}){
final _that = this;
switch (_that) {
case _CreateProfile():
return createProfile(_that);case _UpdateProfile():
return updateProfile(_that);case _DeleteProfile():
return deleteProfile(_that);case _GetProfile():
return getProfile(_that);case _GetProfileByUserName():
return getProfileByUserName(_that);case _FollowUser():
return followUser(_that);case _UnfollowUser():
return unfollowUser(_that);case _BlockUser():
return blockUser(_that);case _UnblockUser():
return unblockUser(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreateProfile value)?  createProfile,TResult? Function( _UpdateProfile value)?  updateProfile,TResult? Function( _DeleteProfile value)?  deleteProfile,TResult? Function( _GetProfile value)?  getProfile,TResult? Function( _GetProfileByUserName value)?  getProfileByUserName,TResult? Function( _FollowUser value)?  followUser,TResult? Function( _UnfollowUser value)?  unfollowUser,TResult? Function( _BlockUser value)?  blockUser,TResult? Function( _UnblockUser value)?  unblockUser,}){
final _that = this;
switch (_that) {
case _CreateProfile() when createProfile != null:
return createProfile(_that);case _UpdateProfile() when updateProfile != null:
return updateProfile(_that);case _DeleteProfile() when deleteProfile != null:
return deleteProfile(_that);case _GetProfile() when getProfile != null:
return getProfile(_that);case _GetProfileByUserName() when getProfileByUserName != null:
return getProfileByUserName(_that);case _FollowUser() when followUser != null:
return followUser(_that);case _UnfollowUser() when unfollowUser != null:
return unfollowUser(_that);case _BlockUser() when blockUser != null:
return blockUser(_that);case _UnblockUser() when unblockUser != null:
return unblockUser(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( HashMap<String, dynamic> data)?  createProfile,TResult Function( HashMap<String, dynamic> data)?  updateProfile,TResult Function()?  deleteProfile,TResult Function( String id,   Function(ProfileModel?)? onSuccess)?  getProfile,TResult Function( String username,   Function(ProfileModel?)? onSuccess)?  getProfileByUserName,TResult Function( String userId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  followUser,TResult Function( String userId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  unfollowUser,TResult Function( String userId)?  blockUser,TResult Function( String userId)?  unblockUser,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateProfile() when createProfile != null:
return createProfile(_that.data);case _UpdateProfile() when updateProfile != null:
return updateProfile(_that.data);case _DeleteProfile() when deleteProfile != null:
return deleteProfile();case _GetProfile() when getProfile != null:
return getProfile(_that.id,_that.onSuccess);case _GetProfileByUserName() when getProfileByUserName != null:
return getProfileByUserName(_that.username,_that.onSuccess);case _FollowUser() when followUser != null:
return followUser(_that.userId,_that.onSuccess,_that.onFailure);case _UnfollowUser() when unfollowUser != null:
return unfollowUser(_that.userId,_that.onSuccess,_that.onFailure);case _BlockUser() when blockUser != null:
return blockUser(_that.userId);case _UnblockUser() when unblockUser != null:
return unblockUser(_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( HashMap<String, dynamic> data)  createProfile,required TResult Function( HashMap<String, dynamic> data)  updateProfile,required TResult Function()  deleteProfile,required TResult Function( String id,   Function(ProfileModel?)? onSuccess)  getProfile,required TResult Function( String username,   Function(ProfileModel?)? onSuccess)  getProfileByUserName,required TResult Function( String userId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  followUser,required TResult Function( String userId,  VoidCallback? onSuccess,  VoidCallback? onFailure)  unfollowUser,required TResult Function( String userId)  blockUser,required TResult Function( String userId)  unblockUser,}) {final _that = this;
switch (_that) {
case _CreateProfile():
return createProfile(_that.data);case _UpdateProfile():
return updateProfile(_that.data);case _DeleteProfile():
return deleteProfile();case _GetProfile():
return getProfile(_that.id,_that.onSuccess);case _GetProfileByUserName():
return getProfileByUserName(_that.username,_that.onSuccess);case _FollowUser():
return followUser(_that.userId,_that.onSuccess,_that.onFailure);case _UnfollowUser():
return unfollowUser(_that.userId,_that.onSuccess,_that.onFailure);case _BlockUser():
return blockUser(_that.userId);case _UnblockUser():
return unblockUser(_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( HashMap<String, dynamic> data)?  createProfile,TResult? Function( HashMap<String, dynamic> data)?  updateProfile,TResult? Function()?  deleteProfile,TResult? Function( String id,   Function(ProfileModel?)? onSuccess)?  getProfile,TResult? Function( String username,   Function(ProfileModel?)? onSuccess)?  getProfileByUserName,TResult? Function( String userId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  followUser,TResult? Function( String userId,  VoidCallback? onSuccess,  VoidCallback? onFailure)?  unfollowUser,TResult? Function( String userId)?  blockUser,TResult? Function( String userId)?  unblockUser,}) {final _that = this;
switch (_that) {
case _CreateProfile() when createProfile != null:
return createProfile(_that.data);case _UpdateProfile() when updateProfile != null:
return updateProfile(_that.data);case _DeleteProfile() when deleteProfile != null:
return deleteProfile();case _GetProfile() when getProfile != null:
return getProfile(_that.id,_that.onSuccess);case _GetProfileByUserName() when getProfileByUserName != null:
return getProfileByUserName(_that.username,_that.onSuccess);case _FollowUser() when followUser != null:
return followUser(_that.userId,_that.onSuccess,_that.onFailure);case _UnfollowUser() when unfollowUser != null:
return unfollowUser(_that.userId,_that.onSuccess,_that.onFailure);case _BlockUser() when blockUser != null:
return blockUser(_that.userId);case _UnblockUser() when unblockUser != null:
return unblockUser(_that.userId);case _:
  return null;

}
}

}

/// @nodoc


class _CreateProfile implements ProfileEvent {
  const _CreateProfile(this.data);
  

 final  HashMap<String, dynamic> data;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateProfileCopyWith<_CreateProfile> get copyWith => __$CreateProfileCopyWithImpl<_CreateProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateProfile&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ProfileEvent.createProfile(data: $data)';
}


}

/// @nodoc
abstract mixin class _$CreateProfileCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$CreateProfileCopyWith(_CreateProfile value, $Res Function(_CreateProfile) _then) = __$CreateProfileCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data
});




}
/// @nodoc
class __$CreateProfileCopyWithImpl<$Res>
    implements _$CreateProfileCopyWith<$Res> {
  __$CreateProfileCopyWithImpl(this._self, this._then);

  final _CreateProfile _self;
  final $Res Function(_CreateProfile) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_CreateProfile(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _UpdateProfile implements ProfileEvent {
  const _UpdateProfile(this.data);
  

 final  HashMap<String, dynamic> data;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProfileCopyWith<_UpdateProfile> get copyWith => __$UpdateProfileCopyWithImpl<_UpdateProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfile&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ProfileEvent.updateProfile(data: $data)';
}


}

/// @nodoc
abstract mixin class _$UpdateProfileCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$UpdateProfileCopyWith(_UpdateProfile value, $Res Function(_UpdateProfile) _then) = __$UpdateProfileCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data
});




}
/// @nodoc
class __$UpdateProfileCopyWithImpl<$Res>
    implements _$UpdateProfileCopyWith<$Res> {
  __$UpdateProfileCopyWithImpl(this._self, this._then);

  final _UpdateProfile _self;
  final $Res Function(_UpdateProfile) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_UpdateProfile(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _DeleteProfile implements ProfileEvent {
  const _DeleteProfile();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteProfile);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.deleteProfile()';
}


}




/// @nodoc


class _GetProfile implements ProfileEvent {
  const _GetProfile(this.id, {this.onSuccess});
  

 final  String id;
 final   Function(ProfileModel?)? onSuccess;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetProfileCopyWith<_GetProfile> get copyWith => __$GetProfileCopyWithImpl<_GetProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,id,onSuccess);

@override
String toString() {
  return 'ProfileEvent.getProfile(id: $id, onSuccess: $onSuccess)';
}


}

/// @nodoc
abstract mixin class _$GetProfileCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$GetProfileCopyWith(_GetProfile value, $Res Function(_GetProfile) _then) = __$GetProfileCopyWithImpl;
@useResult
$Res call({
 String id,  Function(ProfileModel?)? onSuccess
});




}
/// @nodoc
class __$GetProfileCopyWithImpl<$Res>
    implements _$GetProfileCopyWith<$Res> {
  __$GetProfileCopyWithImpl(this._self, this._then);

  final _GetProfile _self;
  final $Res Function(_GetProfile) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? onSuccess = freezed,}) {
  return _then(_GetProfile(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as  Function(ProfileModel?)?,
  ));
}


}

/// @nodoc


class _GetProfileByUserName implements ProfileEvent {
  const _GetProfileByUserName(this.username, {this.onSuccess});
  

 final  String username;
 final   Function(ProfileModel?)? onSuccess;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetProfileByUserNameCopyWith<_GetProfileByUserName> get copyWith => __$GetProfileByUserNameCopyWithImpl<_GetProfileByUserName>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetProfileByUserName&&(identical(other.username, username) || other.username == username)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,username,onSuccess);

@override
String toString() {
  return 'ProfileEvent.getProfileByUserName(username: $username, onSuccess: $onSuccess)';
}


}

/// @nodoc
abstract mixin class _$GetProfileByUserNameCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$GetProfileByUserNameCopyWith(_GetProfileByUserName value, $Res Function(_GetProfileByUserName) _then) = __$GetProfileByUserNameCopyWithImpl;
@useResult
$Res call({
 String username,  Function(ProfileModel?)? onSuccess
});




}
/// @nodoc
class __$GetProfileByUserNameCopyWithImpl<$Res>
    implements _$GetProfileByUserNameCopyWith<$Res> {
  __$GetProfileByUserNameCopyWithImpl(this._self, this._then);

  final _GetProfileByUserName _self;
  final $Res Function(_GetProfileByUserName) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? username = null,Object? onSuccess = freezed,}) {
  return _then(_GetProfileByUserName(
null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as  Function(ProfileModel?)?,
  ));
}


}

/// @nodoc


class _FollowUser implements ProfileEvent {
  const _FollowUser(this.userId, {this.onSuccess, this.onFailure});
  

 final  String userId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FollowUserCopyWith<_FollowUser> get copyWith => __$FollowUserCopyWithImpl<_FollowUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FollowUser&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,userId,onSuccess,onFailure);

@override
String toString() {
  return 'ProfileEvent.followUser(userId: $userId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$FollowUserCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$FollowUserCopyWith(_FollowUser value, $Res Function(_FollowUser) _then) = __$FollowUserCopyWithImpl;
@useResult
$Res call({
 String userId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$FollowUserCopyWithImpl<$Res>
    implements _$FollowUserCopyWith<$Res> {
  __$FollowUserCopyWithImpl(this._self, this._then);

  final _FollowUser _self;
  final $Res Function(_FollowUser) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_FollowUser(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _UnfollowUser implements ProfileEvent {
  const _UnfollowUser(this.userId, {this.onSuccess, this.onFailure});
  

 final  String userId;
 final  VoidCallback? onSuccess;
 final  VoidCallback? onFailure;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnfollowUserCopyWith<_UnfollowUser> get copyWith => __$UnfollowUserCopyWithImpl<_UnfollowUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnfollowUser&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,userId,onSuccess,onFailure);

@override
String toString() {
  return 'ProfileEvent.unfollowUser(userId: $userId, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$UnfollowUserCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$UnfollowUserCopyWith(_UnfollowUser value, $Res Function(_UnfollowUser) _then) = __$UnfollowUserCopyWithImpl;
@useResult
$Res call({
 String userId, VoidCallback? onSuccess, VoidCallback? onFailure
});




}
/// @nodoc
class __$UnfollowUserCopyWithImpl<$Res>
    implements _$UnfollowUserCopyWith<$Res> {
  __$UnfollowUserCopyWithImpl(this._self, this._then);

  final _UnfollowUser _self;
  final $Res Function(_UnfollowUser) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_UnfollowUser(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as VoidCallback?,
  ));
}


}

/// @nodoc


class _BlockUser implements ProfileEvent {
  const _BlockUser(this.userId);
  

 final  String userId;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BlockUserCopyWith<_BlockUser> get copyWith => __$BlockUserCopyWithImpl<_BlockUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BlockUser&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'ProfileEvent.blockUser(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$BlockUserCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$BlockUserCopyWith(_BlockUser value, $Res Function(_BlockUser) _then) = __$BlockUserCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$BlockUserCopyWithImpl<$Res>
    implements _$BlockUserCopyWith<$Res> {
  __$BlockUserCopyWithImpl(this._self, this._then);

  final _BlockUser _self;
  final $Res Function(_BlockUser) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_BlockUser(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UnblockUser implements ProfileEvent {
  const _UnblockUser(this.userId);
  

 final  String userId;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnblockUserCopyWith<_UnblockUser> get copyWith => __$UnblockUserCopyWithImpl<_UnblockUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnblockUser&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'ProfileEvent.unblockUser(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$UnblockUserCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$UnblockUserCopyWith(_UnblockUser value, $Res Function(_UnblockUser) _then) = __$UnblockUserCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$UnblockUserCopyWithImpl<$Res>
    implements _$UnblockUserCopyWith<$Res> {
  __$UnblockUserCopyWithImpl(this._self, this._then);

  final _UnblockUser _self;
  final $Res Function(_UnblockUser) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_UnblockUser(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ProfileState {

// Current profile
 ProfileModel? get profile; CommonStateStatus get status; String? get failureMessage;// Action loading states
 bool get isFollowUnfollowLoading; bool get isBlockUnblockLoading;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.status, status) || other.status == status)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.isFollowUnfollowLoading, isFollowUnfollowLoading) || other.isFollowUnfollowLoading == isFollowUnfollowLoading)&&(identical(other.isBlockUnblockLoading, isBlockUnblockLoading) || other.isBlockUnblockLoading == isBlockUnblockLoading));
}


@override
int get hashCode => Object.hash(runtimeType,profile,status,failureMessage,isFollowUnfollowLoading,isBlockUnblockLoading);

@override
String toString() {
  return 'ProfileState(profile: $profile, status: $status, failureMessage: $failureMessage, isFollowUnfollowLoading: $isFollowUnfollowLoading, isBlockUnblockLoading: $isBlockUnblockLoading)';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 ProfileModel? profile, CommonStateStatus status, String? failureMessage, bool isFollowUnfollowLoading, bool isBlockUnblockLoading
});


$ProfileModelCopyWith<$Res>? get profile;

}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profile = freezed,Object? status = null,Object? failureMessage = freezed,Object? isFollowUnfollowLoading = null,Object? isBlockUnblockLoading = null,}) {
  return _then(_self.copyWith(
profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as ProfileModel?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,isFollowUnfollowLoading: null == isFollowUnfollowLoading ? _self.isFollowUnfollowLoading : isFollowUnfollowLoading // ignore: cast_nullable_to_non_nullable
as bool,isBlockUnblockLoading: null == isBlockUnblockLoading ? _self.isBlockUnblockLoading : isBlockUnblockLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileModelCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $ProfileModelCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProfileModel? profile,  CommonStateStatus status,  String? failureMessage,  bool isFollowUnfollowLoading,  bool isBlockUnblockLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.profile,_that.status,_that.failureMessage,_that.isFollowUnfollowLoading,_that.isBlockUnblockLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProfileModel? profile,  CommonStateStatus status,  String? failureMessage,  bool isFollowUnfollowLoading,  bool isBlockUnblockLoading)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.profile,_that.status,_that.failureMessage,_that.isFollowUnfollowLoading,_that.isBlockUnblockLoading);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProfileModel? profile,  CommonStateStatus status,  String? failureMessage,  bool isFollowUnfollowLoading,  bool isBlockUnblockLoading)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.profile,_that.status,_that.failureMessage,_that.isFollowUnfollowLoading,_that.isBlockUnblockLoading);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({this.profile = null, this.status = CommonStateStatus.initial, this.failureMessage = null, this.isFollowUnfollowLoading = false, this.isBlockUnblockLoading = false});
  

// Current profile
@override@JsonKey() final  ProfileModel? profile;
@override@JsonKey() final  CommonStateStatus status;
@override@JsonKey() final  String? failureMessage;
// Action loading states
@override@JsonKey() final  bool isFollowUnfollowLoading;
@override@JsonKey() final  bool isBlockUnblockLoading;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.status, status) || other.status == status)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.isFollowUnfollowLoading, isFollowUnfollowLoading) || other.isFollowUnfollowLoading == isFollowUnfollowLoading)&&(identical(other.isBlockUnblockLoading, isBlockUnblockLoading) || other.isBlockUnblockLoading == isBlockUnblockLoading));
}


@override
int get hashCode => Object.hash(runtimeType,profile,status,failureMessage,isFollowUnfollowLoading,isBlockUnblockLoading);

@override
String toString() {
  return 'ProfileState(profile: $profile, status: $status, failureMessage: $failureMessage, isFollowUnfollowLoading: $isFollowUnfollowLoading, isBlockUnblockLoading: $isBlockUnblockLoading)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 ProfileModel? profile, CommonStateStatus status, String? failureMessage, bool isFollowUnfollowLoading, bool isBlockUnblockLoading
});


@override $ProfileModelCopyWith<$Res>? get profile;

}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profile = freezed,Object? status = null,Object? failureMessage = freezed,Object? isFollowUnfollowLoading = null,Object? isBlockUnblockLoading = null,}) {
  return _then(_ProfileState(
profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as ProfileModel?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,failureMessage: freezed == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String?,isFollowUnfollowLoading: null == isFollowUnfollowLoading ? _self.isFollowUnfollowLoading : isFollowUnfollowLoading // ignore: cast_nullable_to_non_nullable
as bool,isBlockUnblockLoading: null == isBlockUnblockLoading ? _self.isBlockUnblockLoading : isBlockUnblockLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileModelCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $ProfileModelCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}

// dart format on
