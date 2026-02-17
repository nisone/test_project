// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SignInWithGoogle value)?  signInWithGoogle,TResult Function( _SignInWithEmail value)?  signInWithEmail,TResult Function( _SignUpWithEmail value)?  signUpWithEmail,TResult Function( _VerifyOtp value)?  verifyOtp,TResult Function( _VerifyUsername value)?  verifyUsername,TResult Function( _PasswordRecovery value)?  passwordRecovery,TResult Function( _ResendEmailVerification value)?  resendEmailVerification,TResult Function( _SetEmail value)?  setEmail,TResult Function( _SetPassword value)?  setPassword,TResult Function( _SetSignupPassword value)?  setSignupPassword,TResult Function( _SetUsername value)?  setUsername,TResult Function( _SetFullname value)?  setFullname,TResult Function( _SetProfession value)?  setProfession,TResult Function( _SignInWithApple value)?  signInWithApple,TResult Function( _UpdatePassword value)?  updatePassword,TResult Function( _UpdateProfilePicture value)?  updateProfilePicture,TResult Function( _SaveUserData value)?  saveUserData,TResult Function( _DeleteUserAccount value)?  deleteUserAccount,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignInWithGoogle() when signInWithGoogle != null:
return signInWithGoogle(_that);case _SignInWithEmail() when signInWithEmail != null:
return signInWithEmail(_that);case _SignUpWithEmail() when signUpWithEmail != null:
return signUpWithEmail(_that);case _VerifyOtp() when verifyOtp != null:
return verifyOtp(_that);case _VerifyUsername() when verifyUsername != null:
return verifyUsername(_that);case _PasswordRecovery() when passwordRecovery != null:
return passwordRecovery(_that);case _ResendEmailVerification() when resendEmailVerification != null:
return resendEmailVerification(_that);case _SetEmail() when setEmail != null:
return setEmail(_that);case _SetPassword() when setPassword != null:
return setPassword(_that);case _SetSignupPassword() when setSignupPassword != null:
return setSignupPassword(_that);case _SetUsername() when setUsername != null:
return setUsername(_that);case _SetFullname() when setFullname != null:
return setFullname(_that);case _SetProfession() when setProfession != null:
return setProfession(_that);case _SignInWithApple() when signInWithApple != null:
return signInWithApple(_that);case _UpdatePassword() when updatePassword != null:
return updatePassword(_that);case _UpdateProfilePicture() when updateProfilePicture != null:
return updateProfilePicture(_that);case _SaveUserData() when saveUserData != null:
return saveUserData(_that);case _DeleteUserAccount() when deleteUserAccount != null:
return deleteUserAccount(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SignInWithGoogle value)  signInWithGoogle,required TResult Function( _SignInWithEmail value)  signInWithEmail,required TResult Function( _SignUpWithEmail value)  signUpWithEmail,required TResult Function( _VerifyOtp value)  verifyOtp,required TResult Function( _VerifyUsername value)  verifyUsername,required TResult Function( _PasswordRecovery value)  passwordRecovery,required TResult Function( _ResendEmailVerification value)  resendEmailVerification,required TResult Function( _SetEmail value)  setEmail,required TResult Function( _SetPassword value)  setPassword,required TResult Function( _SetSignupPassword value)  setSignupPassword,required TResult Function( _SetUsername value)  setUsername,required TResult Function( _SetFullname value)  setFullname,required TResult Function( _SetProfession value)  setProfession,required TResult Function( _SignInWithApple value)  signInWithApple,required TResult Function( _UpdatePassword value)  updatePassword,required TResult Function( _UpdateProfilePicture value)  updateProfilePicture,required TResult Function( _SaveUserData value)  saveUserData,required TResult Function( _DeleteUserAccount value)  deleteUserAccount,}){
final _that = this;
switch (_that) {
case _SignInWithGoogle():
return signInWithGoogle(_that);case _SignInWithEmail():
return signInWithEmail(_that);case _SignUpWithEmail():
return signUpWithEmail(_that);case _VerifyOtp():
return verifyOtp(_that);case _VerifyUsername():
return verifyUsername(_that);case _PasswordRecovery():
return passwordRecovery(_that);case _ResendEmailVerification():
return resendEmailVerification(_that);case _SetEmail():
return setEmail(_that);case _SetPassword():
return setPassword(_that);case _SetSignupPassword():
return setSignupPassword(_that);case _SetUsername():
return setUsername(_that);case _SetFullname():
return setFullname(_that);case _SetProfession():
return setProfession(_that);case _SignInWithApple():
return signInWithApple(_that);case _UpdatePassword():
return updatePassword(_that);case _UpdateProfilePicture():
return updateProfilePicture(_that);case _SaveUserData():
return saveUserData(_that);case _DeleteUserAccount():
return deleteUserAccount(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SignInWithGoogle value)?  signInWithGoogle,TResult? Function( _SignInWithEmail value)?  signInWithEmail,TResult? Function( _SignUpWithEmail value)?  signUpWithEmail,TResult? Function( _VerifyOtp value)?  verifyOtp,TResult? Function( _VerifyUsername value)?  verifyUsername,TResult? Function( _PasswordRecovery value)?  passwordRecovery,TResult? Function( _ResendEmailVerification value)?  resendEmailVerification,TResult? Function( _SetEmail value)?  setEmail,TResult? Function( _SetPassword value)?  setPassword,TResult? Function( _SetSignupPassword value)?  setSignupPassword,TResult? Function( _SetUsername value)?  setUsername,TResult? Function( _SetFullname value)?  setFullname,TResult? Function( _SetProfession value)?  setProfession,TResult? Function( _SignInWithApple value)?  signInWithApple,TResult? Function( _UpdatePassword value)?  updatePassword,TResult? Function( _UpdateProfilePicture value)?  updateProfilePicture,TResult? Function( _SaveUserData value)?  saveUserData,TResult? Function( _DeleteUserAccount value)?  deleteUserAccount,}){
final _that = this;
switch (_that) {
case _SignInWithGoogle() when signInWithGoogle != null:
return signInWithGoogle(_that);case _SignInWithEmail() when signInWithEmail != null:
return signInWithEmail(_that);case _SignUpWithEmail() when signUpWithEmail != null:
return signUpWithEmail(_that);case _VerifyOtp() when verifyOtp != null:
return verifyOtp(_that);case _VerifyUsername() when verifyUsername != null:
return verifyUsername(_that);case _PasswordRecovery() when passwordRecovery != null:
return passwordRecovery(_that);case _ResendEmailVerification() when resendEmailVerification != null:
return resendEmailVerification(_that);case _SetEmail() when setEmail != null:
return setEmail(_that);case _SetPassword() when setPassword != null:
return setPassword(_that);case _SetSignupPassword() when setSignupPassword != null:
return setSignupPassword(_that);case _SetUsername() when setUsername != null:
return setUsername(_that);case _SetFullname() when setFullname != null:
return setFullname(_that);case _SetProfession() when setProfession != null:
return setProfession(_that);case _SignInWithApple() when signInWithApple != null:
return signInWithApple(_that);case _UpdatePassword() when updatePassword != null:
return updatePassword(_that);case _UpdateProfilePicture() when updateProfilePicture != null:
return updateProfilePicture(_that);case _SaveUserData() when saveUserData != null:
return saveUserData(_that);case _DeleteUserAccount() when deleteUserAccount != null:
return deleteUserAccount(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( void Function(Map<String, dynamic>? data) onSuccess,  void Function(String failure) onFailure)?  signInWithGoogle,TResult Function( void Function(String)? onSuccess,  void Function(String)? onFailure)?  signInWithEmail,TResult Function()?  signUpWithEmail,TResult Function( HashMap<String, dynamic> data,  VoidCallback? onSuccess,  void Function(String)? onFailure)?  verifyOtp,TResult Function( String username,  void Function(bool) onSuccess,  void Function(String)? onFailure)?  verifyUsername,TResult Function( String email,  VoidCallback onSuccess,  void Function(String) onFailure)?  passwordRecovery,TResult Function( String email,  bool isRecovery,  VoidCallback? onSuccess,  void Function(String)? onFailure)?  resendEmailVerification,TResult Function( String email)?  setEmail,TResult Function( String password)?  setPassword,TResult Function( String password)?  setSignupPassword,TResult Function( String userName)?  setUsername,TResult Function( String fullname)?  setFullname,TResult Function( String profession)?  setProfession,TResult Function( void Function(Map<String, dynamic>? data) onSuccess,  void Function(String failure) onFailure)?  signInWithApple,TResult Function( String newPassword,  String confirmPassword,  VoidCallback onSuccess,  void Function(String) onFailure)?  updatePassword,TResult Function( HashMap<String, dynamic> data)?  updateProfilePicture,TResult Function()?  saveUserData,TResult Function( VoidCallback onSuccess,  void Function(String) onFailure)?  deleteUserAccount,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignInWithGoogle() when signInWithGoogle != null:
return signInWithGoogle(_that.onSuccess,_that.onFailure);case _SignInWithEmail() when signInWithEmail != null:
return signInWithEmail(_that.onSuccess,_that.onFailure);case _SignUpWithEmail() when signUpWithEmail != null:
return signUpWithEmail();case _VerifyOtp() when verifyOtp != null:
return verifyOtp(_that.data,_that.onSuccess,_that.onFailure);case _VerifyUsername() when verifyUsername != null:
return verifyUsername(_that.username,_that.onSuccess,_that.onFailure);case _PasswordRecovery() when passwordRecovery != null:
return passwordRecovery(_that.email,_that.onSuccess,_that.onFailure);case _ResendEmailVerification() when resendEmailVerification != null:
return resendEmailVerification(_that.email,_that.isRecovery,_that.onSuccess,_that.onFailure);case _SetEmail() when setEmail != null:
return setEmail(_that.email);case _SetPassword() when setPassword != null:
return setPassword(_that.password);case _SetSignupPassword() when setSignupPassword != null:
return setSignupPassword(_that.password);case _SetUsername() when setUsername != null:
return setUsername(_that.userName);case _SetFullname() when setFullname != null:
return setFullname(_that.fullname);case _SetProfession() when setProfession != null:
return setProfession(_that.profession);case _SignInWithApple() when signInWithApple != null:
return signInWithApple(_that.onSuccess,_that.onFailure);case _UpdatePassword() when updatePassword != null:
return updatePassword(_that.newPassword,_that.confirmPassword,_that.onSuccess,_that.onFailure);case _UpdateProfilePicture() when updateProfilePicture != null:
return updateProfilePicture(_that.data);case _SaveUserData() when saveUserData != null:
return saveUserData();case _DeleteUserAccount() when deleteUserAccount != null:
return deleteUserAccount(_that.onSuccess,_that.onFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( void Function(Map<String, dynamic>? data) onSuccess,  void Function(String failure) onFailure)  signInWithGoogle,required TResult Function( void Function(String)? onSuccess,  void Function(String)? onFailure)  signInWithEmail,required TResult Function()  signUpWithEmail,required TResult Function( HashMap<String, dynamic> data,  VoidCallback? onSuccess,  void Function(String)? onFailure)  verifyOtp,required TResult Function( String username,  void Function(bool) onSuccess,  void Function(String)? onFailure)  verifyUsername,required TResult Function( String email,  VoidCallback onSuccess,  void Function(String) onFailure)  passwordRecovery,required TResult Function( String email,  bool isRecovery,  VoidCallback? onSuccess,  void Function(String)? onFailure)  resendEmailVerification,required TResult Function( String email)  setEmail,required TResult Function( String password)  setPassword,required TResult Function( String password)  setSignupPassword,required TResult Function( String userName)  setUsername,required TResult Function( String fullname)  setFullname,required TResult Function( String profession)  setProfession,required TResult Function( void Function(Map<String, dynamic>? data) onSuccess,  void Function(String failure) onFailure)  signInWithApple,required TResult Function( String newPassword,  String confirmPassword,  VoidCallback onSuccess,  void Function(String) onFailure)  updatePassword,required TResult Function( HashMap<String, dynamic> data)  updateProfilePicture,required TResult Function()  saveUserData,required TResult Function( VoidCallback onSuccess,  void Function(String) onFailure)  deleteUserAccount,}) {final _that = this;
switch (_that) {
case _SignInWithGoogle():
return signInWithGoogle(_that.onSuccess,_that.onFailure);case _SignInWithEmail():
return signInWithEmail(_that.onSuccess,_that.onFailure);case _SignUpWithEmail():
return signUpWithEmail();case _VerifyOtp():
return verifyOtp(_that.data,_that.onSuccess,_that.onFailure);case _VerifyUsername():
return verifyUsername(_that.username,_that.onSuccess,_that.onFailure);case _PasswordRecovery():
return passwordRecovery(_that.email,_that.onSuccess,_that.onFailure);case _ResendEmailVerification():
return resendEmailVerification(_that.email,_that.isRecovery,_that.onSuccess,_that.onFailure);case _SetEmail():
return setEmail(_that.email);case _SetPassword():
return setPassword(_that.password);case _SetSignupPassword():
return setSignupPassword(_that.password);case _SetUsername():
return setUsername(_that.userName);case _SetFullname():
return setFullname(_that.fullname);case _SetProfession():
return setProfession(_that.profession);case _SignInWithApple():
return signInWithApple(_that.onSuccess,_that.onFailure);case _UpdatePassword():
return updatePassword(_that.newPassword,_that.confirmPassword,_that.onSuccess,_that.onFailure);case _UpdateProfilePicture():
return updateProfilePicture(_that.data);case _SaveUserData():
return saveUserData();case _DeleteUserAccount():
return deleteUserAccount(_that.onSuccess,_that.onFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( void Function(Map<String, dynamic>? data) onSuccess,  void Function(String failure) onFailure)?  signInWithGoogle,TResult? Function( void Function(String)? onSuccess,  void Function(String)? onFailure)?  signInWithEmail,TResult? Function()?  signUpWithEmail,TResult? Function( HashMap<String, dynamic> data,  VoidCallback? onSuccess,  void Function(String)? onFailure)?  verifyOtp,TResult? Function( String username,  void Function(bool) onSuccess,  void Function(String)? onFailure)?  verifyUsername,TResult? Function( String email,  VoidCallback onSuccess,  void Function(String) onFailure)?  passwordRecovery,TResult? Function( String email,  bool isRecovery,  VoidCallback? onSuccess,  void Function(String)? onFailure)?  resendEmailVerification,TResult? Function( String email)?  setEmail,TResult? Function( String password)?  setPassword,TResult? Function( String password)?  setSignupPassword,TResult? Function( String userName)?  setUsername,TResult? Function( String fullname)?  setFullname,TResult? Function( String profession)?  setProfession,TResult? Function( void Function(Map<String, dynamic>? data) onSuccess,  void Function(String failure) onFailure)?  signInWithApple,TResult? Function( String newPassword,  String confirmPassword,  VoidCallback onSuccess,  void Function(String) onFailure)?  updatePassword,TResult? Function( HashMap<String, dynamic> data)?  updateProfilePicture,TResult? Function()?  saveUserData,TResult? Function( VoidCallback onSuccess,  void Function(String) onFailure)?  deleteUserAccount,}) {final _that = this;
switch (_that) {
case _SignInWithGoogle() when signInWithGoogle != null:
return signInWithGoogle(_that.onSuccess,_that.onFailure);case _SignInWithEmail() when signInWithEmail != null:
return signInWithEmail(_that.onSuccess,_that.onFailure);case _SignUpWithEmail() when signUpWithEmail != null:
return signUpWithEmail();case _VerifyOtp() when verifyOtp != null:
return verifyOtp(_that.data,_that.onSuccess,_that.onFailure);case _VerifyUsername() when verifyUsername != null:
return verifyUsername(_that.username,_that.onSuccess,_that.onFailure);case _PasswordRecovery() when passwordRecovery != null:
return passwordRecovery(_that.email,_that.onSuccess,_that.onFailure);case _ResendEmailVerification() when resendEmailVerification != null:
return resendEmailVerification(_that.email,_that.isRecovery,_that.onSuccess,_that.onFailure);case _SetEmail() when setEmail != null:
return setEmail(_that.email);case _SetPassword() when setPassword != null:
return setPassword(_that.password);case _SetSignupPassword() when setSignupPassword != null:
return setSignupPassword(_that.password);case _SetUsername() when setUsername != null:
return setUsername(_that.userName);case _SetFullname() when setFullname != null:
return setFullname(_that.fullname);case _SetProfession() when setProfession != null:
return setProfession(_that.profession);case _SignInWithApple() when signInWithApple != null:
return signInWithApple(_that.onSuccess,_that.onFailure);case _UpdatePassword() when updatePassword != null:
return updatePassword(_that.newPassword,_that.confirmPassword,_that.onSuccess,_that.onFailure);case _UpdateProfilePicture() when updateProfilePicture != null:
return updateProfilePicture(_that.data);case _SaveUserData() when saveUserData != null:
return saveUserData();case _DeleteUserAccount() when deleteUserAccount != null:
return deleteUserAccount(_that.onSuccess,_that.onFailure);case _:
  return null;

}
}

}

/// @nodoc


class _SignInWithGoogle implements AuthEvent {
  const _SignInWithGoogle(this.onSuccess, this.onFailure);
  

 final  void Function(Map<String, dynamic>? data) onSuccess;
 final  void Function(String failure) onFailure;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignInWithGoogleCopyWith<_SignInWithGoogle> get copyWith => __$SignInWithGoogleCopyWithImpl<_SignInWithGoogle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInWithGoogle&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,onSuccess,onFailure);

@override
String toString() {
  return 'AuthEvent.signInWithGoogle(onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$SignInWithGoogleCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SignInWithGoogleCopyWith(_SignInWithGoogle value, $Res Function(_SignInWithGoogle) _then) = __$SignInWithGoogleCopyWithImpl;
@useResult
$Res call({
 void Function(Map<String, dynamic>? data) onSuccess, void Function(String failure) onFailure
});




}
/// @nodoc
class __$SignInWithGoogleCopyWithImpl<$Res>
    implements _$SignInWithGoogleCopyWith<$Res> {
  __$SignInWithGoogleCopyWithImpl(this._self, this._then);

  final _SignInWithGoogle _self;
  final $Res Function(_SignInWithGoogle) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? onSuccess = null,Object? onFailure = null,}) {
  return _then(_SignInWithGoogle(
null == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as void Function(Map<String, dynamic>? data),null == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String failure),
  ));
}


}

/// @nodoc


class _SignInWithEmail implements AuthEvent {
  const _SignInWithEmail({this.onSuccess, this.onFailure});
  

 final  void Function(String)? onSuccess;
 final  void Function(String)? onFailure;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignInWithEmailCopyWith<_SignInWithEmail> get copyWith => __$SignInWithEmailCopyWithImpl<_SignInWithEmail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInWithEmail&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,onSuccess,onFailure);

@override
String toString() {
  return 'AuthEvent.signInWithEmail(onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$SignInWithEmailCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SignInWithEmailCopyWith(_SignInWithEmail value, $Res Function(_SignInWithEmail) _then) = __$SignInWithEmailCopyWithImpl;
@useResult
$Res call({
 void Function(String)? onSuccess, void Function(String)? onFailure
});




}
/// @nodoc
class __$SignInWithEmailCopyWithImpl<$Res>
    implements _$SignInWithEmailCopyWith<$Res> {
  __$SignInWithEmailCopyWithImpl(this._self, this._then);

  final _SignInWithEmail _self;
  final $Res Function(_SignInWithEmail) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_SignInWithEmail(
onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as void Function(String)?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String)?,
  ));
}


}

/// @nodoc


class _SignUpWithEmail implements AuthEvent {
  const _SignUpWithEmail();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignUpWithEmail);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.signUpWithEmail()';
}


}




/// @nodoc


class _VerifyOtp implements AuthEvent {
  const _VerifyOtp(this.data, {this.onSuccess, this.onFailure});
  

 final  HashMap<String, dynamic> data;
 final  VoidCallback? onSuccess;
 final  void Function(String)? onFailure;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyOtpCopyWith<_VerifyOtp> get copyWith => __$VerifyOtpCopyWithImpl<_VerifyOtp>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyOtp&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),onSuccess,onFailure);

@override
String toString() {
  return 'AuthEvent.verifyOtp(data: $data, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$VerifyOtpCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$VerifyOtpCopyWith(_VerifyOtp value, $Res Function(_VerifyOtp) _then) = __$VerifyOtpCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data, VoidCallback? onSuccess, void Function(String)? onFailure
});




}
/// @nodoc
class __$VerifyOtpCopyWithImpl<$Res>
    implements _$VerifyOtpCopyWith<$Res> {
  __$VerifyOtpCopyWithImpl(this._self, this._then);

  final _VerifyOtp _self;
  final $Res Function(_VerifyOtp) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_VerifyOtp(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String)?,
  ));
}


}

/// @nodoc


class _VerifyUsername implements AuthEvent {
  const _VerifyUsername(this.username, {required this.onSuccess, this.onFailure});
  

 final  String username;
 final  void Function(bool) onSuccess;
 final  void Function(String)? onFailure;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifyUsernameCopyWith<_VerifyUsername> get copyWith => __$VerifyUsernameCopyWithImpl<_VerifyUsername>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifyUsername&&(identical(other.username, username) || other.username == username)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,username,onSuccess,onFailure);

@override
String toString() {
  return 'AuthEvent.verifyUsername(username: $username, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$VerifyUsernameCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$VerifyUsernameCopyWith(_VerifyUsername value, $Res Function(_VerifyUsername) _then) = __$VerifyUsernameCopyWithImpl;
@useResult
$Res call({
 String username, void Function(bool) onSuccess, void Function(String)? onFailure
});




}
/// @nodoc
class __$VerifyUsernameCopyWithImpl<$Res>
    implements _$VerifyUsernameCopyWith<$Res> {
  __$VerifyUsernameCopyWithImpl(this._self, this._then);

  final _VerifyUsername _self;
  final $Res Function(_VerifyUsername) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? username = null,Object? onSuccess = null,Object? onFailure = freezed,}) {
  return _then(_VerifyUsername(
null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,onSuccess: null == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as void Function(bool),onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String)?,
  ));
}


}

/// @nodoc


class _PasswordRecovery implements AuthEvent {
  const _PasswordRecovery({required this.email, required this.onSuccess, required this.onFailure});
  

 final  String email;
 final  VoidCallback onSuccess;
 final  void Function(String) onFailure;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PasswordRecoveryCopyWith<_PasswordRecovery> get copyWith => __$PasswordRecoveryCopyWithImpl<_PasswordRecovery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PasswordRecovery&&(identical(other.email, email) || other.email == email)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,email,onSuccess,onFailure);

@override
String toString() {
  return 'AuthEvent.passwordRecovery(email: $email, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$PasswordRecoveryCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$PasswordRecoveryCopyWith(_PasswordRecovery value, $Res Function(_PasswordRecovery) _then) = __$PasswordRecoveryCopyWithImpl;
@useResult
$Res call({
 String email, VoidCallback onSuccess, void Function(String) onFailure
});




}
/// @nodoc
class __$PasswordRecoveryCopyWithImpl<$Res>
    implements _$PasswordRecoveryCopyWith<$Res> {
  __$PasswordRecoveryCopyWithImpl(this._self, this._then);

  final _PasswordRecovery _self;
  final $Res Function(_PasswordRecovery) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? onSuccess = null,Object? onFailure = null,}) {
  return _then(_PasswordRecovery(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,onSuccess: null == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback,onFailure: null == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String),
  ));
}


}

/// @nodoc


class _ResendEmailVerification implements AuthEvent {
  const _ResendEmailVerification(this.email, {required this.isRecovery, this.onSuccess, this.onFailure});
  

 final  String email;
 final  bool isRecovery;
 final  VoidCallback? onSuccess;
 final  void Function(String)? onFailure;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResendEmailVerificationCopyWith<_ResendEmailVerification> get copyWith => __$ResendEmailVerificationCopyWithImpl<_ResendEmailVerification>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResendEmailVerification&&(identical(other.email, email) || other.email == email)&&(identical(other.isRecovery, isRecovery) || other.isRecovery == isRecovery)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,email,isRecovery,onSuccess,onFailure);

@override
String toString() {
  return 'AuthEvent.resendEmailVerification(email: $email, isRecovery: $isRecovery, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$ResendEmailVerificationCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$ResendEmailVerificationCopyWith(_ResendEmailVerification value, $Res Function(_ResendEmailVerification) _then) = __$ResendEmailVerificationCopyWithImpl;
@useResult
$Res call({
 String email, bool isRecovery, VoidCallback? onSuccess, void Function(String)? onFailure
});




}
/// @nodoc
class __$ResendEmailVerificationCopyWithImpl<$Res>
    implements _$ResendEmailVerificationCopyWith<$Res> {
  __$ResendEmailVerificationCopyWithImpl(this._self, this._then);

  final _ResendEmailVerification _self;
  final $Res Function(_ResendEmailVerification) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? isRecovery = null,Object? onSuccess = freezed,Object? onFailure = freezed,}) {
  return _then(_ResendEmailVerification(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isRecovery: null == isRecovery ? _self.isRecovery : isRecovery // ignore: cast_nullable_to_non_nullable
as bool,onSuccess: freezed == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback?,onFailure: freezed == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String)?,
  ));
}


}

/// @nodoc


class _SetEmail implements AuthEvent {
  const _SetEmail(this.email);
  

 final  String email;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetEmailCopyWith<_SetEmail> get copyWith => __$SetEmailCopyWithImpl<_SetEmail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetEmail&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'AuthEvent.setEmail(email: $email)';
}


}

/// @nodoc
abstract mixin class _$SetEmailCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SetEmailCopyWith(_SetEmail value, $Res Function(_SetEmail) _then) = __$SetEmailCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class __$SetEmailCopyWithImpl<$Res>
    implements _$SetEmailCopyWith<$Res> {
  __$SetEmailCopyWithImpl(this._self, this._then);

  final _SetEmail _self;
  final $Res Function(_SetEmail) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_SetEmail(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SetPassword implements AuthEvent {
  const _SetPassword(this.password);
  

 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetPasswordCopyWith<_SetPassword> get copyWith => __$SetPasswordCopyWithImpl<_SetPassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetPassword&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,password);

@override
String toString() {
  return 'AuthEvent.setPassword(password: $password)';
}


}

/// @nodoc
abstract mixin class _$SetPasswordCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SetPasswordCopyWith(_SetPassword value, $Res Function(_SetPassword) _then) = __$SetPasswordCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class __$SetPasswordCopyWithImpl<$Res>
    implements _$SetPasswordCopyWith<$Res> {
  __$SetPasswordCopyWithImpl(this._self, this._then);

  final _SetPassword _self;
  final $Res Function(_SetPassword) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(_SetPassword(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SetSignupPassword implements AuthEvent {
  const _SetSignupPassword(this.password);
  

 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetSignupPasswordCopyWith<_SetSignupPassword> get copyWith => __$SetSignupPasswordCopyWithImpl<_SetSignupPassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetSignupPassword&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,password);

@override
String toString() {
  return 'AuthEvent.setSignupPassword(password: $password)';
}


}

/// @nodoc
abstract mixin class _$SetSignupPasswordCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SetSignupPasswordCopyWith(_SetSignupPassword value, $Res Function(_SetSignupPassword) _then) = __$SetSignupPasswordCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class __$SetSignupPasswordCopyWithImpl<$Res>
    implements _$SetSignupPasswordCopyWith<$Res> {
  __$SetSignupPasswordCopyWithImpl(this._self, this._then);

  final _SetSignupPassword _self;
  final $Res Function(_SetSignupPassword) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(_SetSignupPassword(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SetUsername implements AuthEvent {
  const _SetUsername(this.userName);
  

 final  String userName;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetUsernameCopyWith<_SetUsername> get copyWith => __$SetUsernameCopyWithImpl<_SetUsername>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetUsername&&(identical(other.userName, userName) || other.userName == userName));
}


@override
int get hashCode => Object.hash(runtimeType,userName);

@override
String toString() {
  return 'AuthEvent.setUsername(userName: $userName)';
}


}

/// @nodoc
abstract mixin class _$SetUsernameCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SetUsernameCopyWith(_SetUsername value, $Res Function(_SetUsername) _then) = __$SetUsernameCopyWithImpl;
@useResult
$Res call({
 String userName
});




}
/// @nodoc
class __$SetUsernameCopyWithImpl<$Res>
    implements _$SetUsernameCopyWith<$Res> {
  __$SetUsernameCopyWithImpl(this._self, this._then);

  final _SetUsername _self;
  final $Res Function(_SetUsername) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userName = null,}) {
  return _then(_SetUsername(
null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SetFullname implements AuthEvent {
  const _SetFullname(this.fullname);
  

 final  String fullname;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetFullnameCopyWith<_SetFullname> get copyWith => __$SetFullnameCopyWithImpl<_SetFullname>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetFullname&&(identical(other.fullname, fullname) || other.fullname == fullname));
}


@override
int get hashCode => Object.hash(runtimeType,fullname);

@override
String toString() {
  return 'AuthEvent.setFullname(fullname: $fullname)';
}


}

/// @nodoc
abstract mixin class _$SetFullnameCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SetFullnameCopyWith(_SetFullname value, $Res Function(_SetFullname) _then) = __$SetFullnameCopyWithImpl;
@useResult
$Res call({
 String fullname
});




}
/// @nodoc
class __$SetFullnameCopyWithImpl<$Res>
    implements _$SetFullnameCopyWith<$Res> {
  __$SetFullnameCopyWithImpl(this._self, this._then);

  final _SetFullname _self;
  final $Res Function(_SetFullname) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fullname = null,}) {
  return _then(_SetFullname(
null == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SetProfession implements AuthEvent {
  const _SetProfession(this.profession);
  

 final  String profession;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetProfessionCopyWith<_SetProfession> get copyWith => __$SetProfessionCopyWithImpl<_SetProfession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetProfession&&(identical(other.profession, profession) || other.profession == profession));
}


@override
int get hashCode => Object.hash(runtimeType,profession);

@override
String toString() {
  return 'AuthEvent.setProfession(profession: $profession)';
}


}

/// @nodoc
abstract mixin class _$SetProfessionCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SetProfessionCopyWith(_SetProfession value, $Res Function(_SetProfession) _then) = __$SetProfessionCopyWithImpl;
@useResult
$Res call({
 String profession
});




}
/// @nodoc
class __$SetProfessionCopyWithImpl<$Res>
    implements _$SetProfessionCopyWith<$Res> {
  __$SetProfessionCopyWithImpl(this._self, this._then);

  final _SetProfession _self;
  final $Res Function(_SetProfession) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profession = null,}) {
  return _then(_SetProfession(
null == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SignInWithApple implements AuthEvent {
  const _SignInWithApple(this.onSuccess, this.onFailure);
  

 final  void Function(Map<String, dynamic>? data) onSuccess;
 final  void Function(String failure) onFailure;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignInWithAppleCopyWith<_SignInWithApple> get copyWith => __$SignInWithAppleCopyWithImpl<_SignInWithApple>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInWithApple&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,onSuccess,onFailure);

@override
String toString() {
  return 'AuthEvent.signInWithApple(onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$SignInWithAppleCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SignInWithAppleCopyWith(_SignInWithApple value, $Res Function(_SignInWithApple) _then) = __$SignInWithAppleCopyWithImpl;
@useResult
$Res call({
 void Function(Map<String, dynamic>? data) onSuccess, void Function(String failure) onFailure
});




}
/// @nodoc
class __$SignInWithAppleCopyWithImpl<$Res>
    implements _$SignInWithAppleCopyWith<$Res> {
  __$SignInWithAppleCopyWithImpl(this._self, this._then);

  final _SignInWithApple _self;
  final $Res Function(_SignInWithApple) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? onSuccess = null,Object? onFailure = null,}) {
  return _then(_SignInWithApple(
null == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as void Function(Map<String, dynamic>? data),null == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String failure),
  ));
}


}

/// @nodoc


class _UpdatePassword implements AuthEvent {
  const _UpdatePassword({required this.newPassword, required this.confirmPassword, required this.onSuccess, required this.onFailure});
  

 final  String newPassword;
 final  String confirmPassword;
 final  VoidCallback onSuccess;
 final  void Function(String) onFailure;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePasswordCopyWith<_UpdatePassword> get copyWith => __$UpdatePasswordCopyWithImpl<_UpdatePassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePassword&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword)&&(identical(other.confirmPassword, confirmPassword) || other.confirmPassword == confirmPassword)&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,newPassword,confirmPassword,onSuccess,onFailure);

@override
String toString() {
  return 'AuthEvent.updatePassword(newPassword: $newPassword, confirmPassword: $confirmPassword, onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$UpdatePasswordCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$UpdatePasswordCopyWith(_UpdatePassword value, $Res Function(_UpdatePassword) _then) = __$UpdatePasswordCopyWithImpl;
@useResult
$Res call({
 String newPassword, String confirmPassword, VoidCallback onSuccess, void Function(String) onFailure
});




}
/// @nodoc
class __$UpdatePasswordCopyWithImpl<$Res>
    implements _$UpdatePasswordCopyWith<$Res> {
  __$UpdatePasswordCopyWithImpl(this._self, this._then);

  final _UpdatePassword _self;
  final $Res Function(_UpdatePassword) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newPassword = null,Object? confirmPassword = null,Object? onSuccess = null,Object? onFailure = null,}) {
  return _then(_UpdatePassword(
newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,confirmPassword: null == confirmPassword ? _self.confirmPassword : confirmPassword // ignore: cast_nullable_to_non_nullable
as String,onSuccess: null == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback,onFailure: null == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String),
  ));
}


}

/// @nodoc


class _UpdateProfilePicture implements AuthEvent {
  const _UpdateProfilePicture(this.data);
  

 final  HashMap<String, dynamic> data;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProfilePictureCopyWith<_UpdateProfilePicture> get copyWith => __$UpdateProfilePictureCopyWithImpl<_UpdateProfilePicture>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfilePicture&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AuthEvent.updateProfilePicture(data: $data)';
}


}

/// @nodoc
abstract mixin class _$UpdateProfilePictureCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$UpdateProfilePictureCopyWith(_UpdateProfilePicture value, $Res Function(_UpdateProfilePicture) _then) = __$UpdateProfilePictureCopyWithImpl;
@useResult
$Res call({
 HashMap<String, dynamic> data
});




}
/// @nodoc
class __$UpdateProfilePictureCopyWithImpl<$Res>
    implements _$UpdateProfilePictureCopyWith<$Res> {
  __$UpdateProfilePictureCopyWithImpl(this._self, this._then);

  final _UpdateProfilePicture _self;
  final $Res Function(_UpdateProfilePicture) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_UpdateProfilePicture(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as HashMap<String, dynamic>,
  ));
}


}

/// @nodoc


class _SaveUserData implements AuthEvent {
  const _SaveUserData();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveUserData);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.saveUserData()';
}


}




/// @nodoc


class _DeleteUserAccount implements AuthEvent {
  const _DeleteUserAccount({required this.onSuccess, required this.onFailure});
  

 final  VoidCallback onSuccess;
 final  void Function(String) onFailure;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteUserAccountCopyWith<_DeleteUserAccount> get copyWith => __$DeleteUserAccountCopyWithImpl<_DeleteUserAccount>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteUserAccount&&(identical(other.onSuccess, onSuccess) || other.onSuccess == onSuccess)&&(identical(other.onFailure, onFailure) || other.onFailure == onFailure));
}


@override
int get hashCode => Object.hash(runtimeType,onSuccess,onFailure);

@override
String toString() {
  return 'AuthEvent.deleteUserAccount(onSuccess: $onSuccess, onFailure: $onFailure)';
}


}

/// @nodoc
abstract mixin class _$DeleteUserAccountCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$DeleteUserAccountCopyWith(_DeleteUserAccount value, $Res Function(_DeleteUserAccount) _then) = __$DeleteUserAccountCopyWithImpl;
@useResult
$Res call({
 VoidCallback onSuccess, void Function(String) onFailure
});




}
/// @nodoc
class __$DeleteUserAccountCopyWithImpl<$Res>
    implements _$DeleteUserAccountCopyWith<$Res> {
  __$DeleteUserAccountCopyWithImpl(this._self, this._then);

  final _DeleteUserAccount _self;
  final $Res Function(_DeleteUserAccount) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? onSuccess = null,Object? onFailure = null,}) {
  return _then(_DeleteUserAccount(
onSuccess: null == onSuccess ? _self.onSuccess : onSuccess // ignore: cast_nullable_to_non_nullable
as VoidCallback,onFailure: null == onFailure ? _self.onFailure : onFailure // ignore: cast_nullable_to_non_nullable
as void Function(String),
  ));
}


}

/// @nodoc
mixin _$AuthState {

 CommonStateStatus get status; String get failureMessage; Session? get session; User? get user; EmailAddress? get email; Password? get password; SignupPassword? get signupPassword; UserName? get userName; FullName? get fullname; Profession? get profession; bool get showErrorMessage; bool get isGoogleSigningIn; bool get isAppleSigningIn; bool get isUserNameChecking; bool get isDeletingAccount;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.status, status) || other.status == status)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.session, session) || other.session == session)&&(identical(other.user, user) || other.user == user)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.signupPassword, signupPassword) || other.signupPassword == signupPassword)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.showErrorMessage, showErrorMessage) || other.showErrorMessage == showErrorMessage)&&(identical(other.isGoogleSigningIn, isGoogleSigningIn) || other.isGoogleSigningIn == isGoogleSigningIn)&&(identical(other.isAppleSigningIn, isAppleSigningIn) || other.isAppleSigningIn == isAppleSigningIn)&&(identical(other.isUserNameChecking, isUserNameChecking) || other.isUserNameChecking == isUserNameChecking)&&(identical(other.isDeletingAccount, isDeletingAccount) || other.isDeletingAccount == isDeletingAccount));
}


@override
int get hashCode => Object.hash(runtimeType,status,failureMessage,session,user,email,password,signupPassword,userName,fullname,profession,showErrorMessage,isGoogleSigningIn,isAppleSigningIn,isUserNameChecking,isDeletingAccount);

@override
String toString() {
  return 'AuthState(status: $status, failureMessage: $failureMessage, session: $session, user: $user, email: $email, password: $password, signupPassword: $signupPassword, userName: $userName, fullname: $fullname, profession: $profession, showErrorMessage: $showErrorMessage, isGoogleSigningIn: $isGoogleSigningIn, isAppleSigningIn: $isAppleSigningIn, isUserNameChecking: $isUserNameChecking, isDeletingAccount: $isDeletingAccount)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 CommonStateStatus status, String failureMessage, Session? session, User? user, EmailAddress? email, Password? password, SignupPassword? signupPassword, UserName? userName, FullName? fullname, Profession? profession, bool showErrorMessage, bool isGoogleSigningIn, bool isAppleSigningIn, bool isUserNameChecking, bool isDeletingAccount
});




}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? failureMessage = null,Object? session = freezed,Object? user = freezed,Object? email = freezed,Object? password = freezed,Object? signupPassword = freezed,Object? userName = freezed,Object? fullname = freezed,Object? profession = freezed,Object? showErrorMessage = null,Object? isGoogleSigningIn = null,Object? isAppleSigningIn = null,Object? isUserNameChecking = null,Object? isDeletingAccount = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,failureMessage: null == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as Session?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailAddress?,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as Password?,signupPassword: freezed == signupPassword ? _self.signupPassword : signupPassword // ignore: cast_nullable_to_non_nullable
as SignupPassword?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as UserName?,fullname: freezed == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as FullName?,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as Profession?,showErrorMessage: null == showErrorMessage ? _self.showErrorMessage : showErrorMessage // ignore: cast_nullable_to_non_nullable
as bool,isGoogleSigningIn: null == isGoogleSigningIn ? _self.isGoogleSigningIn : isGoogleSigningIn // ignore: cast_nullable_to_non_nullable
as bool,isAppleSigningIn: null == isAppleSigningIn ? _self.isAppleSigningIn : isAppleSigningIn // ignore: cast_nullable_to_non_nullable
as bool,isUserNameChecking: null == isUserNameChecking ? _self.isUserNameChecking : isUserNameChecking // ignore: cast_nullable_to_non_nullable
as bool,isDeletingAccount: null == isDeletingAccount ? _self.isDeletingAccount : isDeletingAccount // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommonStateStatus status,  String failureMessage,  Session? session,  User? user,  EmailAddress? email,  Password? password,  SignupPassword? signupPassword,  UserName? userName,  FullName? fullname,  Profession? profession,  bool showErrorMessage,  bool isGoogleSigningIn,  bool isAppleSigningIn,  bool isUserNameChecking,  bool isDeletingAccount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.status,_that.failureMessage,_that.session,_that.user,_that.email,_that.password,_that.signupPassword,_that.userName,_that.fullname,_that.profession,_that.showErrorMessage,_that.isGoogleSigningIn,_that.isAppleSigningIn,_that.isUserNameChecking,_that.isDeletingAccount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommonStateStatus status,  String failureMessage,  Session? session,  User? user,  EmailAddress? email,  Password? password,  SignupPassword? signupPassword,  UserName? userName,  FullName? fullname,  Profession? profession,  bool showErrorMessage,  bool isGoogleSigningIn,  bool isAppleSigningIn,  bool isUserNameChecking,  bool isDeletingAccount)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.status,_that.failureMessage,_that.session,_that.user,_that.email,_that.password,_that.signupPassword,_that.userName,_that.fullname,_that.profession,_that.showErrorMessage,_that.isGoogleSigningIn,_that.isAppleSigningIn,_that.isUserNameChecking,_that.isDeletingAccount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommonStateStatus status,  String failureMessage,  Session? session,  User? user,  EmailAddress? email,  Password? password,  SignupPassword? signupPassword,  UserName? userName,  FullName? fullname,  Profession? profession,  bool showErrorMessage,  bool isGoogleSigningIn,  bool isAppleSigningIn,  bool isUserNameChecking,  bool isDeletingAccount)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.status,_that.failureMessage,_that.session,_that.user,_that.email,_that.password,_that.signupPassword,_that.userName,_that.fullname,_that.profession,_that.showErrorMessage,_that.isGoogleSigningIn,_that.isAppleSigningIn,_that.isUserNameChecking,_that.isDeletingAccount);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState implements AuthState {
   _AuthState({this.status = CommonStateStatus.initial, this.failureMessage = '', this.session = null, this.user = null, this.email = null, this.password = null, this.signupPassword = null, this.userName = null, this.fullname = null, this.profession = null, this.showErrorMessage = false, this.isGoogleSigningIn = false, this.isAppleSigningIn = false, this.isUserNameChecking = false, this.isDeletingAccount = false});
  

@override@JsonKey() final  CommonStateStatus status;
@override@JsonKey() final  String failureMessage;
@override@JsonKey() final  Session? session;
@override@JsonKey() final  User? user;
@override@JsonKey() final  EmailAddress? email;
@override@JsonKey() final  Password? password;
@override@JsonKey() final  SignupPassword? signupPassword;
@override@JsonKey() final  UserName? userName;
@override@JsonKey() final  FullName? fullname;
@override@JsonKey() final  Profession? profession;
@override@JsonKey() final  bool showErrorMessage;
@override@JsonKey() final  bool isGoogleSigningIn;
@override@JsonKey() final  bool isAppleSigningIn;
@override@JsonKey() final  bool isUserNameChecking;
@override@JsonKey() final  bool isDeletingAccount;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.status, status) || other.status == status)&&(identical(other.failureMessage, failureMessage) || other.failureMessage == failureMessage)&&(identical(other.session, session) || other.session == session)&&(identical(other.user, user) || other.user == user)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.signupPassword, signupPassword) || other.signupPassword == signupPassword)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.profession, profession) || other.profession == profession)&&(identical(other.showErrorMessage, showErrorMessage) || other.showErrorMessage == showErrorMessage)&&(identical(other.isGoogleSigningIn, isGoogleSigningIn) || other.isGoogleSigningIn == isGoogleSigningIn)&&(identical(other.isAppleSigningIn, isAppleSigningIn) || other.isAppleSigningIn == isAppleSigningIn)&&(identical(other.isUserNameChecking, isUserNameChecking) || other.isUserNameChecking == isUserNameChecking)&&(identical(other.isDeletingAccount, isDeletingAccount) || other.isDeletingAccount == isDeletingAccount));
}


@override
int get hashCode => Object.hash(runtimeType,status,failureMessage,session,user,email,password,signupPassword,userName,fullname,profession,showErrorMessage,isGoogleSigningIn,isAppleSigningIn,isUserNameChecking,isDeletingAccount);

@override
String toString() {
  return 'AuthState(status: $status, failureMessage: $failureMessage, session: $session, user: $user, email: $email, password: $password, signupPassword: $signupPassword, userName: $userName, fullname: $fullname, profession: $profession, showErrorMessage: $showErrorMessage, isGoogleSigningIn: $isGoogleSigningIn, isAppleSigningIn: $isAppleSigningIn, isUserNameChecking: $isUserNameChecking, isDeletingAccount: $isDeletingAccount)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 CommonStateStatus status, String failureMessage, Session? session, User? user, EmailAddress? email, Password? password, SignupPassword? signupPassword, UserName? userName, FullName? fullname, Profession? profession, bool showErrorMessage, bool isGoogleSigningIn, bool isAppleSigningIn, bool isUserNameChecking, bool isDeletingAccount
});




}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? failureMessage = null,Object? session = freezed,Object? user = freezed,Object? email = freezed,Object? password = freezed,Object? signupPassword = freezed,Object? userName = freezed,Object? fullname = freezed,Object? profession = freezed,Object? showErrorMessage = null,Object? isGoogleSigningIn = null,Object? isAppleSigningIn = null,Object? isUserNameChecking = null,Object? isDeletingAccount = null,}) {
  return _then(_AuthState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommonStateStatus,failureMessage: null == failureMessage ? _self.failureMessage : failureMessage // ignore: cast_nullable_to_non_nullable
as String,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as Session?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailAddress?,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as Password?,signupPassword: freezed == signupPassword ? _self.signupPassword : signupPassword // ignore: cast_nullable_to_non_nullable
as SignupPassword?,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as UserName?,fullname: freezed == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as FullName?,profession: freezed == profession ? _self.profession : profession // ignore: cast_nullable_to_non_nullable
as Profession?,showErrorMessage: null == showErrorMessage ? _self.showErrorMessage : showErrorMessage // ignore: cast_nullable_to_non_nullable
as bool,isGoogleSigningIn: null == isGoogleSigningIn ? _self.isGoogleSigningIn : isGoogleSigningIn // ignore: cast_nullable_to_non_nullable
as bool,isAppleSigningIn: null == isAppleSigningIn ? _self.isAppleSigningIn : isAppleSigningIn // ignore: cast_nullable_to_non_nullable
as bool,isUserNameChecking: null == isUserNameChecking ? _self.isUserNameChecking : isUserNameChecking // ignore: cast_nullable_to_non_nullable
as bool,isDeletingAccount: null == isDeletingAccount ? _self.isDeletingAccount : isDeletingAccount // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
