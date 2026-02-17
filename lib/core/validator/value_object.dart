import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:naija_impact/core/validator/error.dart';
import 'package:naija_impact/core/validator/value_failure.dart';


@immutable
abstract class ValueObject<T> {
  const ValueObject();

  Either<ValueFailure<T>, T> get value;

  T getOrCrash() =>
      value.fold((f) => throw UnexpectedValueError(f), (id) => id);

  Either<ValueFailure<dynamic>, Unit> get failureOrUnit => value.fold(
    left,
    (_) => right(unit),
  );

  bool isValid() => value.isRight();

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ValueObject<T> && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'ValueObject(value: $value)';
}
