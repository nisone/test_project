
import 'package:naija_impact/core/validator/value_failure.dart';

class UnexpectedValueError extends Error {
  UnexpectedValueError(this.valueFailure);
  final ValueFailure<Object?> valueFailure;

  @override
  String toString() {
    const explanation =
        'Encountered a ValueFailure at an unrecoverable point. Terminating.';
    return Error.safeToString('$explanation  Failure was: $valueFailure');
  }
}

class NotAuthenticatedError extends Error {}
