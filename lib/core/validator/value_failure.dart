import 'package:freezed_annotation/freezed_annotation.dart';
part 'value_failure.freezed.dart';

@freezed
abstract class ValueFailure<T> with _$ValueFailure<T> {
  // Generic
  const factory ValueFailure.emptyField({
    required T failedValue,
  }) = EmptyField<T>;

  // Email
  const factory ValueFailure.invalidEmail({
    required T failedValue,
  }) = InvalidEmail<T>;

  // Password
  const factory ValueFailure.shortPassword({
    required T failedValue,
  }) = ShortPassword<T>;

  const factory ValueFailure.passwordMissingUppercase({
    required T failedValue,
  }) = PasswordMissingUppercase<T>;

  const factory ValueFailure.passwordMissingLowercase({
    required T failedValue,
  }) = PasswordMissingLowercase<T>;

  const factory ValueFailure.passwordMissingNumber({
    required T failedValue,
  }) = PasswordMissingNumber<T>;

  const factory ValueFailure.passwordMissingSpecialChar({
    required T failedValue,
  }) = PasswordMissingSpecialChar<T>;

  const factory ValueFailure.passwordMismatch({
    required T failedValue,
  }) = PasswordMismatch<T>;

  // Username
  const factory ValueFailure.invalidUserName({
    required T failedValue,
  }) = InvalidUserName<T>;

  const factory ValueFailure.usernameTooShort({
    required T failedValue,
  }) = UsernameTooShort<T>;

  const factory ValueFailure.usernameHasSpecialChars({
    required T failedValue,
  }) = UsernameHasSpecialChars<T>;

  // FullName
  const factory ValueFailure.invalidFullName({
    required T failedValue,
  }) = InvalidFullName<T>;

  // Profession
  const factory ValueFailure.invalidProfession({
    required T failedValue,
  }) = InvalidProfession<T>;
}
