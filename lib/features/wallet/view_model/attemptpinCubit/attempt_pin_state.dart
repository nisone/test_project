part of 'attempt_pin_cubit.dart';

@freezed
sealed class AttemptPinState with _$AttemptPinState {
  const factory AttemptPinState({
    @Default(0) int attempts,
    @Default(null) DateTime? lockedTill,
    @Default(false) bool isLocked,
    @Default(0) int waitTime,
  }) = _AttemptPinState;
}
