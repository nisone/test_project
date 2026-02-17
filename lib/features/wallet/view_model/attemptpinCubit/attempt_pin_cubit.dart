import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:flutter/foundation.dart';

part 'attempt_pin_state.dart';
part 'attempt_pin_cubit.freezed.dart';

class AttemptPinCubit extends HydratedCubit<AttemptPinState> {
  AttemptPinCubit() : super(const AttemptPinState()) {
    // Check lock status on initialization
    _checkLockStatus();
  }

  static const int maxAttempts = 5;
  static const Duration lockDuration = Duration(minutes: 5);

  @override
  AttemptPinState? fromJson(Map<String, dynamic> json) {
    return AttemptPinState(
      attempts: json['attempts'] as int? ?? 0,
      lockedTill: json['lockedTill'] != null
          ? DateTime.parse(json['lockedTill'] as String)
          : null,
      isLocked: json['isLocked'] as bool? ?? false,
      waitTime: json['waitTime'] as int? ?? 0,
    );
  }

  @override
  Map<String, dynamic>? toJson(AttemptPinState state) {
    return {
      'attempts': state.attempts,
      'lockedTill': state.lockedTill?.toIso8601String(),
      'isLocked': state.isLocked,
      'waitTime': state.waitTime,
    };
  }

  /// Check if the account is currently locked and update state accordingly
  void _checkLockStatus() {
    if (state.lockedTill != null) {
      if (state.lockedTill!.isAfter(DateTime.now())) {
        // Still locked - update wait time
        final waitTimeMinutes =
            state.lockedTill!.difference(DateTime.now()).inMinutes;
        emit(state.copyWith(
          isLocked: true,
          waitTime: waitTimeMinutes > 0
              ? waitTimeMinutes
              : 1, // Ensure at least 1 minute
        ));
      } else {
        // Lock expired, reset state
        resetAttempts();
      }
    }
  }

  /// Increment the number of failed attempts and lock if necessary
  void incrementAttempts() {
    // First check if we're still locked
    _checkLockStatus();

    if (state.isLocked) return; // Don't increment if locked

    final newAttempts = state.attempts + 1;

    // If we've reached max attempts, lock the account
    if (newAttempts >= maxAttempts) {
      lockAttempts();
    } else {
      // Otherwise just increment the counter
      emit(state.copyWith(attempts: newAttempts));
    }
  }

  /// Reset all attempt tracking to initial state
  void resetAttempts() {
    emit(const AttemptPinState());
  }

  /// Lock the account for the configured duration
  void lockAttempts() {
    final lockedTill = DateTime.now().add(lockDuration);

    emit(state.copyWith(
      lockedTill: lockedTill,
      isLocked: true,
      waitTime: lockDuration.inMinutes,
      attempts: maxAttempts,
    ));

    debugPrint(
        'PIN locked until: $lockedTill (${lockDuration.inMinutes} minutes)');
  }

  /// Check if account should be locked based on attempt count
  void checkAttempts() {
    _checkLockStatus();

    if (!state.isLocked && state.attempts >= maxAttempts) {
      lockAttempts();
    }
  }

  /// Update the wait time based on current lock status
  void updateWaitTime() {
    if (state.lockedTill != null && state.isLocked) {
      if (state.lockedTill!.isAfter(DateTime.now())) {
        final waitTimeMinutes =
            state.lockedTill!.difference(DateTime.now()).inMinutes;
        emit(state.copyWith(
            waitTime: waitTimeMinutes > 0 ? waitTimeMinutes : 1));
      } else {
        resetAttempts();
      }
    }
  }
}
