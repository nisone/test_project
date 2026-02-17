import 'package:fpdart/fpdart.dart';
import 'package:naija_impact/core/validator/value_failure.dart';

Either<ValueFailure<String>, String> validateEmailAddress(String input) {
  if (input.trim().isEmpty) {
    return left(ValueFailure.emptyField(failedValue: input));
  }

  const emailRegex =
      r"""^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+""";

  if (RegExp(emailRegex).hasMatch(input)) {
    return right(input);
  } else {
    return left(ValueFailure.invalidEmail(failedValue: input));
  }
}

Either<ValueFailure<String>, String> validatePassword(String input) {
  if (input.isEmpty) {
    return left(ValueFailure.emptyField(failedValue: input));
  }
  if (input.length >= 8) {
    return right(input);
  } else {
    return left(ValueFailure.shortPassword(failedValue: input));
  }
}

Either<ValueFailure<String>, String> validateSignupPassword(String input) {
  if (input.isEmpty) {
    return left(ValueFailure.emptyField(failedValue: input));
  }
  if (input.length < 8) {
    return left(ValueFailure.shortPassword(failedValue: input));
  }
  if (!RegExp('[A-Z]').hasMatch(input)) {
    return left(ValueFailure.passwordMissingUppercase(failedValue: input));
  }
  if (!RegExp('[a-z]').hasMatch(input)) {
    return left(ValueFailure.passwordMissingLowercase(failedValue: input));
  }
  if (!RegExp('[0-9]').hasMatch(input)) {
    return left(ValueFailure.passwordMissingNumber(failedValue: input));
  }
  if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(input)) {
    return left(ValueFailure.passwordMissingSpecialChar(failedValue: input));
  }
  return right(input);
}

Either<ValueFailure<String>, String> validateUserName(String input) {
  if (input.trim().isEmpty) {
    return left(ValueFailure.emptyField(failedValue: input));
  }
  if (input.length < 6) {
    return left(ValueFailure.usernameTooShort(failedValue: input));
  }
  if (RegExp(r'[\s@!#$%^&*(),.?":{}|<>]').hasMatch(input)) {
    return left(ValueFailure.usernameHasSpecialChars(failedValue: input));
  }
  return right(input);
}

Either<ValueFailure<String>, String> validateConfirmPassword(
  String input,
  String password,
) {
  if (input.isEmpty) {
    return left(ValueFailure.emptyField(failedValue: input));
  }
  if (input == password) {
    return right(input);
  } else {
    return left(ValueFailure.passwordMismatch(failedValue: input));
  }
}

Either<ValueFailure<String>, String> validateFullName(String input) {
  if (input.trim().isEmpty) {
    return left(ValueFailure.emptyField(failedValue: input));
  }
  return right(input);
}

Either<ValueFailure<String>, String> validateProfession(String input) {
  if (input.trim().isEmpty) {
    return left(ValueFailure.emptyField(failedValue: input));
  }
  return right(input);
}
