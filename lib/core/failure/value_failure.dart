import 'package:fpdart/fpdart.dart';
import 'package:naija_impact/core/validator/value_failure.dart';
import 'package:naija_impact/core/validator/value_object.dart';
import 'package:naija_impact/core/validator/value_validator.dart';


class EmailAddress extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory EmailAddress({required String input}) =>
      EmailAddress._(validateEmailAddress(input));

  const EmailAddress._(this.value);
}

class Password extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory Password({required String input}) =>
      Password._(validatePassword(input));

  const Password._(this.value);
}

class UserName extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory UserName({required String input}) =>
      UserName._(validateUserName(input));

  const UserName._(this.value);
}

class ConfirmPassword extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory ConfirmPassword({required String input, required String password}) =>
      ConfirmPassword._(validateConfirmPassword(input, password));

  const ConfirmPassword._(this.value);
}

class SignupPassword extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory SignupPassword({required String input}) =>
      SignupPassword._(validateSignupPassword(input));

  const SignupPassword._(this.value);
}

class FullName extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory FullName({required String input}) =>
      FullName._(validateFullName(input));

  const FullName._(this.value);
}

class Profession extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory Profession({required String input}) =>
      Profession._(validateProfession(input));

  const Profession._(this.value);
}
