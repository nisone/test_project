// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'value_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValueFailure<T> {

 T get failedValue;
/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValueFailureCopyWith<T, ValueFailure<T>> get copyWith => _$ValueFailureCopyWithImpl<T, ValueFailure<T>>(this as ValueFailure<T>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValueFailure<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $ValueFailureCopyWith<T,$Res>  {
  factory $ValueFailureCopyWith(ValueFailure<T> value, $Res Function(ValueFailure<T>) _then) = _$ValueFailureCopyWithImpl;
@useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$ValueFailureCopyWithImpl<T,$Res>
    implements $ValueFailureCopyWith<T, $Res> {
  _$ValueFailureCopyWithImpl(this._self, this._then);

  final ValueFailure<T> _self;
  final $Res Function(ValueFailure<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failedValue = freezed,}) {
  return _then(_self.copyWith(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}

}


/// Adds pattern-matching-related methods to [ValueFailure].
extension ValueFailurePatterns<T> on ValueFailure<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EmptyField<T> value)?  emptyField,TResult Function( InvalidEmail<T> value)?  invalidEmail,TResult Function( ShortPassword<T> value)?  shortPassword,TResult Function( PasswordMissingUppercase<T> value)?  passwordMissingUppercase,TResult Function( PasswordMissingLowercase<T> value)?  passwordMissingLowercase,TResult Function( PasswordMissingNumber<T> value)?  passwordMissingNumber,TResult Function( PasswordMissingSpecialChar<T> value)?  passwordMissingSpecialChar,TResult Function( PasswordMismatch<T> value)?  passwordMismatch,TResult Function( InvalidUserName<T> value)?  invalidUserName,TResult Function( UsernameTooShort<T> value)?  usernameTooShort,TResult Function( UsernameHasSpecialChars<T> value)?  usernameHasSpecialChars,TResult Function( InvalidFullName<T> value)?  invalidFullName,TResult Function( InvalidProfession<T> value)?  invalidProfession,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EmptyField() when emptyField != null:
return emptyField(_that);case InvalidEmail() when invalidEmail != null:
return invalidEmail(_that);case ShortPassword() when shortPassword != null:
return shortPassword(_that);case PasswordMissingUppercase() when passwordMissingUppercase != null:
return passwordMissingUppercase(_that);case PasswordMissingLowercase() when passwordMissingLowercase != null:
return passwordMissingLowercase(_that);case PasswordMissingNumber() when passwordMissingNumber != null:
return passwordMissingNumber(_that);case PasswordMissingSpecialChar() when passwordMissingSpecialChar != null:
return passwordMissingSpecialChar(_that);case PasswordMismatch() when passwordMismatch != null:
return passwordMismatch(_that);case InvalidUserName() when invalidUserName != null:
return invalidUserName(_that);case UsernameTooShort() when usernameTooShort != null:
return usernameTooShort(_that);case UsernameHasSpecialChars() when usernameHasSpecialChars != null:
return usernameHasSpecialChars(_that);case InvalidFullName() when invalidFullName != null:
return invalidFullName(_that);case InvalidProfession() when invalidProfession != null:
return invalidProfession(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EmptyField<T> value)  emptyField,required TResult Function( InvalidEmail<T> value)  invalidEmail,required TResult Function( ShortPassword<T> value)  shortPassword,required TResult Function( PasswordMissingUppercase<T> value)  passwordMissingUppercase,required TResult Function( PasswordMissingLowercase<T> value)  passwordMissingLowercase,required TResult Function( PasswordMissingNumber<T> value)  passwordMissingNumber,required TResult Function( PasswordMissingSpecialChar<T> value)  passwordMissingSpecialChar,required TResult Function( PasswordMismatch<T> value)  passwordMismatch,required TResult Function( InvalidUserName<T> value)  invalidUserName,required TResult Function( UsernameTooShort<T> value)  usernameTooShort,required TResult Function( UsernameHasSpecialChars<T> value)  usernameHasSpecialChars,required TResult Function( InvalidFullName<T> value)  invalidFullName,required TResult Function( InvalidProfession<T> value)  invalidProfession,}){
final _that = this;
switch (_that) {
case EmptyField():
return emptyField(_that);case InvalidEmail():
return invalidEmail(_that);case ShortPassword():
return shortPassword(_that);case PasswordMissingUppercase():
return passwordMissingUppercase(_that);case PasswordMissingLowercase():
return passwordMissingLowercase(_that);case PasswordMissingNumber():
return passwordMissingNumber(_that);case PasswordMissingSpecialChar():
return passwordMissingSpecialChar(_that);case PasswordMismatch():
return passwordMismatch(_that);case InvalidUserName():
return invalidUserName(_that);case UsernameTooShort():
return usernameTooShort(_that);case UsernameHasSpecialChars():
return usernameHasSpecialChars(_that);case InvalidFullName():
return invalidFullName(_that);case InvalidProfession():
return invalidProfession(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EmptyField<T> value)?  emptyField,TResult? Function( InvalidEmail<T> value)?  invalidEmail,TResult? Function( ShortPassword<T> value)?  shortPassword,TResult? Function( PasswordMissingUppercase<T> value)?  passwordMissingUppercase,TResult? Function( PasswordMissingLowercase<T> value)?  passwordMissingLowercase,TResult? Function( PasswordMissingNumber<T> value)?  passwordMissingNumber,TResult? Function( PasswordMissingSpecialChar<T> value)?  passwordMissingSpecialChar,TResult? Function( PasswordMismatch<T> value)?  passwordMismatch,TResult? Function( InvalidUserName<T> value)?  invalidUserName,TResult? Function( UsernameTooShort<T> value)?  usernameTooShort,TResult? Function( UsernameHasSpecialChars<T> value)?  usernameHasSpecialChars,TResult? Function( InvalidFullName<T> value)?  invalidFullName,TResult? Function( InvalidProfession<T> value)?  invalidProfession,}){
final _that = this;
switch (_that) {
case EmptyField() when emptyField != null:
return emptyField(_that);case InvalidEmail() when invalidEmail != null:
return invalidEmail(_that);case ShortPassword() when shortPassword != null:
return shortPassword(_that);case PasswordMissingUppercase() when passwordMissingUppercase != null:
return passwordMissingUppercase(_that);case PasswordMissingLowercase() when passwordMissingLowercase != null:
return passwordMissingLowercase(_that);case PasswordMissingNumber() when passwordMissingNumber != null:
return passwordMissingNumber(_that);case PasswordMissingSpecialChar() when passwordMissingSpecialChar != null:
return passwordMissingSpecialChar(_that);case PasswordMismatch() when passwordMismatch != null:
return passwordMismatch(_that);case InvalidUserName() when invalidUserName != null:
return invalidUserName(_that);case UsernameTooShort() when usernameTooShort != null:
return usernameTooShort(_that);case UsernameHasSpecialChars() when usernameHasSpecialChars != null:
return usernameHasSpecialChars(_that);case InvalidFullName() when invalidFullName != null:
return invalidFullName(_that);case InvalidProfession() when invalidProfession != null:
return invalidProfession(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T failedValue)?  emptyField,TResult Function( T failedValue)?  invalidEmail,TResult Function( T failedValue)?  shortPassword,TResult Function( T failedValue)?  passwordMissingUppercase,TResult Function( T failedValue)?  passwordMissingLowercase,TResult Function( T failedValue)?  passwordMissingNumber,TResult Function( T failedValue)?  passwordMissingSpecialChar,TResult Function( T failedValue)?  passwordMismatch,TResult Function( T failedValue)?  invalidUserName,TResult Function( T failedValue)?  usernameTooShort,TResult Function( T failedValue)?  usernameHasSpecialChars,TResult Function( T failedValue)?  invalidFullName,TResult Function( T failedValue)?  invalidProfession,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EmptyField() when emptyField != null:
return emptyField(_that.failedValue);case InvalidEmail() when invalidEmail != null:
return invalidEmail(_that.failedValue);case ShortPassword() when shortPassword != null:
return shortPassword(_that.failedValue);case PasswordMissingUppercase() when passwordMissingUppercase != null:
return passwordMissingUppercase(_that.failedValue);case PasswordMissingLowercase() when passwordMissingLowercase != null:
return passwordMissingLowercase(_that.failedValue);case PasswordMissingNumber() when passwordMissingNumber != null:
return passwordMissingNumber(_that.failedValue);case PasswordMissingSpecialChar() when passwordMissingSpecialChar != null:
return passwordMissingSpecialChar(_that.failedValue);case PasswordMismatch() when passwordMismatch != null:
return passwordMismatch(_that.failedValue);case InvalidUserName() when invalidUserName != null:
return invalidUserName(_that.failedValue);case UsernameTooShort() when usernameTooShort != null:
return usernameTooShort(_that.failedValue);case UsernameHasSpecialChars() when usernameHasSpecialChars != null:
return usernameHasSpecialChars(_that.failedValue);case InvalidFullName() when invalidFullName != null:
return invalidFullName(_that.failedValue);case InvalidProfession() when invalidProfession != null:
return invalidProfession(_that.failedValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T failedValue)  emptyField,required TResult Function( T failedValue)  invalidEmail,required TResult Function( T failedValue)  shortPassword,required TResult Function( T failedValue)  passwordMissingUppercase,required TResult Function( T failedValue)  passwordMissingLowercase,required TResult Function( T failedValue)  passwordMissingNumber,required TResult Function( T failedValue)  passwordMissingSpecialChar,required TResult Function( T failedValue)  passwordMismatch,required TResult Function( T failedValue)  invalidUserName,required TResult Function( T failedValue)  usernameTooShort,required TResult Function( T failedValue)  usernameHasSpecialChars,required TResult Function( T failedValue)  invalidFullName,required TResult Function( T failedValue)  invalidProfession,}) {final _that = this;
switch (_that) {
case EmptyField():
return emptyField(_that.failedValue);case InvalidEmail():
return invalidEmail(_that.failedValue);case ShortPassword():
return shortPassword(_that.failedValue);case PasswordMissingUppercase():
return passwordMissingUppercase(_that.failedValue);case PasswordMissingLowercase():
return passwordMissingLowercase(_that.failedValue);case PasswordMissingNumber():
return passwordMissingNumber(_that.failedValue);case PasswordMissingSpecialChar():
return passwordMissingSpecialChar(_that.failedValue);case PasswordMismatch():
return passwordMismatch(_that.failedValue);case InvalidUserName():
return invalidUserName(_that.failedValue);case UsernameTooShort():
return usernameTooShort(_that.failedValue);case UsernameHasSpecialChars():
return usernameHasSpecialChars(_that.failedValue);case InvalidFullName():
return invalidFullName(_that.failedValue);case InvalidProfession():
return invalidProfession(_that.failedValue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T failedValue)?  emptyField,TResult? Function( T failedValue)?  invalidEmail,TResult? Function( T failedValue)?  shortPassword,TResult? Function( T failedValue)?  passwordMissingUppercase,TResult? Function( T failedValue)?  passwordMissingLowercase,TResult? Function( T failedValue)?  passwordMissingNumber,TResult? Function( T failedValue)?  passwordMissingSpecialChar,TResult? Function( T failedValue)?  passwordMismatch,TResult? Function( T failedValue)?  invalidUserName,TResult? Function( T failedValue)?  usernameTooShort,TResult? Function( T failedValue)?  usernameHasSpecialChars,TResult? Function( T failedValue)?  invalidFullName,TResult? Function( T failedValue)?  invalidProfession,}) {final _that = this;
switch (_that) {
case EmptyField() when emptyField != null:
return emptyField(_that.failedValue);case InvalidEmail() when invalidEmail != null:
return invalidEmail(_that.failedValue);case ShortPassword() when shortPassword != null:
return shortPassword(_that.failedValue);case PasswordMissingUppercase() when passwordMissingUppercase != null:
return passwordMissingUppercase(_that.failedValue);case PasswordMissingLowercase() when passwordMissingLowercase != null:
return passwordMissingLowercase(_that.failedValue);case PasswordMissingNumber() when passwordMissingNumber != null:
return passwordMissingNumber(_that.failedValue);case PasswordMissingSpecialChar() when passwordMissingSpecialChar != null:
return passwordMissingSpecialChar(_that.failedValue);case PasswordMismatch() when passwordMismatch != null:
return passwordMismatch(_that.failedValue);case InvalidUserName() when invalidUserName != null:
return invalidUserName(_that.failedValue);case UsernameTooShort() when usernameTooShort != null:
return usernameTooShort(_that.failedValue);case UsernameHasSpecialChars() when usernameHasSpecialChars != null:
return usernameHasSpecialChars(_that.failedValue);case InvalidFullName() when invalidFullName != null:
return invalidFullName(_that.failedValue);case InvalidProfession() when invalidProfession != null:
return invalidProfession(_that.failedValue);case _:
  return null;

}
}

}

/// @nodoc


class EmptyField<T> implements ValueFailure<T> {
  const EmptyField({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmptyFieldCopyWith<T, EmptyField<T>> get copyWith => _$EmptyFieldCopyWithImpl<T, EmptyField<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyField<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.emptyField(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $EmptyFieldCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $EmptyFieldCopyWith(EmptyField<T> value, $Res Function(EmptyField<T>) _then) = _$EmptyFieldCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$EmptyFieldCopyWithImpl<T,$Res>
    implements $EmptyFieldCopyWith<T, $Res> {
  _$EmptyFieldCopyWithImpl(this._self, this._then);

  final EmptyField<T> _self;
  final $Res Function(EmptyField<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(EmptyField<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class InvalidEmail<T> implements ValueFailure<T> {
  const InvalidEmail({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvalidEmailCopyWith<T, InvalidEmail<T>> get copyWith => _$InvalidEmailCopyWithImpl<T, InvalidEmail<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidEmail<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.invalidEmail(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $InvalidEmailCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $InvalidEmailCopyWith(InvalidEmail<T> value, $Res Function(InvalidEmail<T>) _then) = _$InvalidEmailCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$InvalidEmailCopyWithImpl<T,$Res>
    implements $InvalidEmailCopyWith<T, $Res> {
  _$InvalidEmailCopyWithImpl(this._self, this._then);

  final InvalidEmail<T> _self;
  final $Res Function(InvalidEmail<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(InvalidEmail<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ShortPassword<T> implements ValueFailure<T> {
  const ShortPassword({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortPasswordCopyWith<T, ShortPassword<T>> get copyWith => _$ShortPasswordCopyWithImpl<T, ShortPassword<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortPassword<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.shortPassword(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $ShortPasswordCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $ShortPasswordCopyWith(ShortPassword<T> value, $Res Function(ShortPassword<T>) _then) = _$ShortPasswordCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$ShortPasswordCopyWithImpl<T,$Res>
    implements $ShortPasswordCopyWith<T, $Res> {
  _$ShortPasswordCopyWithImpl(this._self, this._then);

  final ShortPassword<T> _self;
  final $Res Function(ShortPassword<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(ShortPassword<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class PasswordMissingUppercase<T> implements ValueFailure<T> {
  const PasswordMissingUppercase({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordMissingUppercaseCopyWith<T, PasswordMissingUppercase<T>> get copyWith => _$PasswordMissingUppercaseCopyWithImpl<T, PasswordMissingUppercase<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordMissingUppercase<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.passwordMissingUppercase(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $PasswordMissingUppercaseCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $PasswordMissingUppercaseCopyWith(PasswordMissingUppercase<T> value, $Res Function(PasswordMissingUppercase<T>) _then) = _$PasswordMissingUppercaseCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$PasswordMissingUppercaseCopyWithImpl<T,$Res>
    implements $PasswordMissingUppercaseCopyWith<T, $Res> {
  _$PasswordMissingUppercaseCopyWithImpl(this._self, this._then);

  final PasswordMissingUppercase<T> _self;
  final $Res Function(PasswordMissingUppercase<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(PasswordMissingUppercase<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class PasswordMissingLowercase<T> implements ValueFailure<T> {
  const PasswordMissingLowercase({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordMissingLowercaseCopyWith<T, PasswordMissingLowercase<T>> get copyWith => _$PasswordMissingLowercaseCopyWithImpl<T, PasswordMissingLowercase<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordMissingLowercase<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.passwordMissingLowercase(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $PasswordMissingLowercaseCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $PasswordMissingLowercaseCopyWith(PasswordMissingLowercase<T> value, $Res Function(PasswordMissingLowercase<T>) _then) = _$PasswordMissingLowercaseCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$PasswordMissingLowercaseCopyWithImpl<T,$Res>
    implements $PasswordMissingLowercaseCopyWith<T, $Res> {
  _$PasswordMissingLowercaseCopyWithImpl(this._self, this._then);

  final PasswordMissingLowercase<T> _self;
  final $Res Function(PasswordMissingLowercase<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(PasswordMissingLowercase<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class PasswordMissingNumber<T> implements ValueFailure<T> {
  const PasswordMissingNumber({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordMissingNumberCopyWith<T, PasswordMissingNumber<T>> get copyWith => _$PasswordMissingNumberCopyWithImpl<T, PasswordMissingNumber<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordMissingNumber<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.passwordMissingNumber(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $PasswordMissingNumberCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $PasswordMissingNumberCopyWith(PasswordMissingNumber<T> value, $Res Function(PasswordMissingNumber<T>) _then) = _$PasswordMissingNumberCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$PasswordMissingNumberCopyWithImpl<T,$Res>
    implements $PasswordMissingNumberCopyWith<T, $Res> {
  _$PasswordMissingNumberCopyWithImpl(this._self, this._then);

  final PasswordMissingNumber<T> _self;
  final $Res Function(PasswordMissingNumber<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(PasswordMissingNumber<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class PasswordMissingSpecialChar<T> implements ValueFailure<T> {
  const PasswordMissingSpecialChar({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordMissingSpecialCharCopyWith<T, PasswordMissingSpecialChar<T>> get copyWith => _$PasswordMissingSpecialCharCopyWithImpl<T, PasswordMissingSpecialChar<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordMissingSpecialChar<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.passwordMissingSpecialChar(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $PasswordMissingSpecialCharCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $PasswordMissingSpecialCharCopyWith(PasswordMissingSpecialChar<T> value, $Res Function(PasswordMissingSpecialChar<T>) _then) = _$PasswordMissingSpecialCharCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$PasswordMissingSpecialCharCopyWithImpl<T,$Res>
    implements $PasswordMissingSpecialCharCopyWith<T, $Res> {
  _$PasswordMissingSpecialCharCopyWithImpl(this._self, this._then);

  final PasswordMissingSpecialChar<T> _self;
  final $Res Function(PasswordMissingSpecialChar<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(PasswordMissingSpecialChar<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class PasswordMismatch<T> implements ValueFailure<T> {
  const PasswordMismatch({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PasswordMismatchCopyWith<T, PasswordMismatch<T>> get copyWith => _$PasswordMismatchCopyWithImpl<T, PasswordMismatch<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordMismatch<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.passwordMismatch(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $PasswordMismatchCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $PasswordMismatchCopyWith(PasswordMismatch<T> value, $Res Function(PasswordMismatch<T>) _then) = _$PasswordMismatchCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$PasswordMismatchCopyWithImpl<T,$Res>
    implements $PasswordMismatchCopyWith<T, $Res> {
  _$PasswordMismatchCopyWithImpl(this._self, this._then);

  final PasswordMismatch<T> _self;
  final $Res Function(PasswordMismatch<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(PasswordMismatch<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class InvalidUserName<T> implements ValueFailure<T> {
  const InvalidUserName({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvalidUserNameCopyWith<T, InvalidUserName<T>> get copyWith => _$InvalidUserNameCopyWithImpl<T, InvalidUserName<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidUserName<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.invalidUserName(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $InvalidUserNameCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $InvalidUserNameCopyWith(InvalidUserName<T> value, $Res Function(InvalidUserName<T>) _then) = _$InvalidUserNameCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$InvalidUserNameCopyWithImpl<T,$Res>
    implements $InvalidUserNameCopyWith<T, $Res> {
  _$InvalidUserNameCopyWithImpl(this._self, this._then);

  final InvalidUserName<T> _self;
  final $Res Function(InvalidUserName<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(InvalidUserName<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class UsernameTooShort<T> implements ValueFailure<T> {
  const UsernameTooShort({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsernameTooShortCopyWith<T, UsernameTooShort<T>> get copyWith => _$UsernameTooShortCopyWithImpl<T, UsernameTooShort<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsernameTooShort<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.usernameTooShort(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $UsernameTooShortCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $UsernameTooShortCopyWith(UsernameTooShort<T> value, $Res Function(UsernameTooShort<T>) _then) = _$UsernameTooShortCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$UsernameTooShortCopyWithImpl<T,$Res>
    implements $UsernameTooShortCopyWith<T, $Res> {
  _$UsernameTooShortCopyWithImpl(this._self, this._then);

  final UsernameTooShort<T> _self;
  final $Res Function(UsernameTooShort<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(UsernameTooShort<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class UsernameHasSpecialChars<T> implements ValueFailure<T> {
  const UsernameHasSpecialChars({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsernameHasSpecialCharsCopyWith<T, UsernameHasSpecialChars<T>> get copyWith => _$UsernameHasSpecialCharsCopyWithImpl<T, UsernameHasSpecialChars<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsernameHasSpecialChars<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.usernameHasSpecialChars(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $UsernameHasSpecialCharsCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $UsernameHasSpecialCharsCopyWith(UsernameHasSpecialChars<T> value, $Res Function(UsernameHasSpecialChars<T>) _then) = _$UsernameHasSpecialCharsCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$UsernameHasSpecialCharsCopyWithImpl<T,$Res>
    implements $UsernameHasSpecialCharsCopyWith<T, $Res> {
  _$UsernameHasSpecialCharsCopyWithImpl(this._self, this._then);

  final UsernameHasSpecialChars<T> _self;
  final $Res Function(UsernameHasSpecialChars<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(UsernameHasSpecialChars<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class InvalidFullName<T> implements ValueFailure<T> {
  const InvalidFullName({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvalidFullNameCopyWith<T, InvalidFullName<T>> get copyWith => _$InvalidFullNameCopyWithImpl<T, InvalidFullName<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidFullName<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.invalidFullName(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $InvalidFullNameCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $InvalidFullNameCopyWith(InvalidFullName<T> value, $Res Function(InvalidFullName<T>) _then) = _$InvalidFullNameCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$InvalidFullNameCopyWithImpl<T,$Res>
    implements $InvalidFullNameCopyWith<T, $Res> {
  _$InvalidFullNameCopyWithImpl(this._self, this._then);

  final InvalidFullName<T> _self;
  final $Res Function(InvalidFullName<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(InvalidFullName<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class InvalidProfession<T> implements ValueFailure<T> {
  const InvalidProfession({required this.failedValue});
  

@override final  T failedValue;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvalidProfessionCopyWith<T, InvalidProfession<T>> get copyWith => _$InvalidProfessionCopyWithImpl<T, InvalidProfession<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidProfession<T>&&const DeepCollectionEquality().equals(other.failedValue, failedValue));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failedValue));

@override
String toString() {
  return 'ValueFailure<$T>.invalidProfession(failedValue: $failedValue)';
}


}

/// @nodoc
abstract mixin class $InvalidProfessionCopyWith<T,$Res> implements $ValueFailureCopyWith<T, $Res> {
  factory $InvalidProfessionCopyWith(InvalidProfession<T> value, $Res Function(InvalidProfession<T>) _then) = _$InvalidProfessionCopyWithImpl;
@override @useResult
$Res call({
 T failedValue
});




}
/// @nodoc
class _$InvalidProfessionCopyWithImpl<T,$Res>
    implements $InvalidProfessionCopyWith<T, $Res> {
  _$InvalidProfessionCopyWithImpl(this._self, this._then);

  final InvalidProfession<T> _self;
  final $Res Function(InvalidProfession<T>) _then;

/// Create a copy of ValueFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failedValue = freezed,}) {
  return _then(InvalidProfession<T>(
failedValue: freezed == failedValue ? _self.failedValue : failedValue // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

// dart format on
