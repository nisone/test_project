import 'dart:async';
import 'dart:collection';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/failure/value_failure.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/features/auth/auth_repo/auth_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._authRepo) : super(AuthState()) {
    on<_SignInWithEmail>(_onSignInWithEmail);
    on<_SignInWithGoogle>(_onSignInWithGoogle);
    on<_SignUpWithEmail>(_onSignUpWithEmail);
    on<_VerifyOtp>(_onVerifyOtp);
    on<_VerifyUsername>(_onVerifyUsername);
    on<_PasswordRecovery>(_onPasswordRecovery);
    on<_ResendEmailVerification>(_onResendEmailVerification);
    on<_SetEmail>(_onSetEmail);
    on<_SetPassword>(_onSetPassword);
    on<_SetSignupPassword>(_onSetSignupPassword);
    on<_SetUsername>(_onSetUsername);
    on<_SetFullname>(_onSetFullname);
    on<_SetProfession>(_onSetProfession);
    on<_SignInWithApple>(_onSignInWithApple);
    on<_UpdatePassword>(_onUpdatePassword);
    on<_SaveUserData>(_saveUserData);
    on<_UpdateProfilePicture>(_updateProfilePicture);
    on<_DeleteUserAccount>(_onDeleteUserAccount);
  }
  final AuthRepo _authRepo;

  Future<void> _onSetEmail(_SetEmail event, Emitter<AuthState> emit) async {
    emit(
      state.copyWith(
        email: EmailAddress(input: event.email),
        status: CommonStateStatus.initial,
      ),
    );
  }

  Future<void> _onSetPassword(
    _SetPassword event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        password: Password(input: event.password),
        status: CommonStateStatus.initial,
      ),
    );
  }

  Future<void> _onSetSignupPassword(
    _SetSignupPassword event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        signupPassword: SignupPassword(input: event.password),
        status: CommonStateStatus.initial,
      ),
    );
  }

  Future<void> _onSetUsername(
    _SetUsername event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        userName: UserName(input: event.userName),
        status: CommonStateStatus.initial,
      ),
    );
  }

  Future<void> _onSetFullname(
    _SetFullname event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        fullname: FullName(input: event.fullname),
        status: CommonStateStatus.initial,
      ),
    );
  }

  Future<void> _onSetProfession(
    _SetProfession event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        profession: Profession(input: event.profession),
        status: CommonStateStatus.initial,
      ),
    );
  }

  Future<void> _onSignInWithEmail(
    _SignInWithEmail event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(showErrorMessage: false));
    if (state.email == null || state.password == null) {
      emit(
        state.copyWith(
          showErrorMessage: true,
        ),
      );
      return;
    }
    final validEmail = state.email!.isValid();
    final validPassword = state.password!.isValid();
    if (!validEmail || !validPassword) {
      emit(
        state.copyWith(
          showErrorMessage: true,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        status: CommonStateStatus.loading,
        showErrorMessage: false,
      ),
    );
    final result = _authRepo.signInWithEmail(
      HashMap.from(
        {
          'email': state.email!.getOrCrash(),
          'password': state.password!.getOrCrash(),
        },
      ),
    );
    await result
        .match(
          (failure) {
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
              ),
            );
            event.onFailure?.call(failure.message);
          },
          (session) {
            sessionNotifier.value = session;
            emit(
              state.copyWith(
                status: CommonStateStatus.success,
                session: session,
              ),
            );
            event.onSuccess?.call(session!.user.id);
          },
        )
        .run();
  }

  Future<void> _onSignInWithGoogle(
    _SignInWithGoogle event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isGoogleSigningIn: true));
    final result = _authRepo.signInWithGoogle();
    await result
        .match(
          (failure) {
            log(failure.message);
            event.onFailure(failure.message);
            emit(
              state.copyWith(
                isGoogleSigningIn: false,
                failureMessage: failure.message,
              ),
            );
          },
          (value) {
            event.onSuccess(value);
            emit(
              state.copyWith(
                isGoogleSigningIn: false,
                status: CommonStateStatus.success,
              ),
            );
          },
        )
        .run();
  }

  Future<void> _onSignUpWithEmail(
    _SignUpWithEmail event,
    Emitter<AuthState> emit,
  ) async {
    if (state.email == null || state.signupPassword == null) {
      emit(
        state.copyWith(
          showErrorMessage: true,
        ),
      );
      return;
    }
    final validEmail = state.email!.isValid();
    final validPassword = state.signupPassword!.isValid();
    if (!validEmail || !validPassword) {
      emit(
        state.copyWith(
          showErrorMessage: true,
        ),
      );
      return;
    }
    emit(state.copyWith(status: CommonStateStatus.loading));
    final result = _authRepo.signUpWithEmail(
      HashMap.from(
        {
          'email': state.email!.getOrCrash().toLowerCase(),
          'password': state.signupPassword!.getOrCrash(),
        },
      ),
    );
    await result
        .match(
          (failure) {
            debugPrint('failure: $failure');
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
              ),
            );
          },
          (user) {
            emit(state.copyWith(status: CommonStateStatus.success, user: user));
          },
        )
        .run();
  }

  Future<void> _onVerifyOtp(_VerifyOtp event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: CommonStateStatus.loading));
    event.data['email'] = event.data['email'].toString().toLowerCase();
    final result = _authRepo.verifyOtp(event.data);
    await result
        .match(
          (failure) {
            event.onFailure?.call(failure.message);
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
              ),
            );
          },
          (session) {
            sessionNotifier.value = session;
            event.onSuccess?.call();
            emit(
              state.copyWith(
                status: CommonStateStatus.success,
                session: session,
              ),
            );
          },
        )
        .run();
  }

  Future<void> _onVerifyUsername(
    _VerifyUsername event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        isUserNameChecking: true,
      ),
    );
    final result = _authRepo.checkUsernameAvailability(event.username);
    await result
        .match(
          (failure) {
            log(failure.message);
            event.onFailure?.call(failure.message);
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
                isUserNameChecking: false,
              ),
            );
          },
          (exists) {
            log(exists.toString());
            event.onSuccess.call(exists);
            emit(
              state.copyWith(
                isUserNameChecking: false,
              ),
            );
          },
        )
        .run();
  }

  Future<void> _onPasswordRecovery(
    _PasswordRecovery event,
    Emitter<AuthState> emit,
  ) async {
    if (event.email.isEmpty) {
      event.onFailure.call('Please enter your email');
      return;
    }

    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _authRepo.passwordRecovery(event.email);

    await result
        .match(
          (failure) {
            event.onFailure.call(failure.message);
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
              ),
            );
          },
          (_) {
            event.onSuccess.call();
            emit(
              state.copyWith(
                status: CommonStateStatus.initial,
                email: EmailAddress(input: event.email),
              ),
            );
          },
        )
        .run();
  }

  Future<void> _onResendEmailVerification(
    _ResendEmailVerification event,
    Emitter<AuthState> emit,
  ) async {
    // emit(state.copyWith(status: CommonStateStatus.loading));
    final result = _authRepo.resendEmailVerification(
      HashMap.from({
        'email': event.email.toLowerCase(),
        'is_recovery': event.isRecovery,
      }),
    );
    await result
        .match(
          (failure) {
            event.onFailure?.call(failure.message);
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
              ),
            );
          },
          (messageId) {
            event.onSuccess?.call();
            emit(
              state.copyWith(
                status: CommonStateStatus.initial,
              ),
            );
          },
        )
        .run();
  }

  FutureOr<void> _onSignInWithApple(event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isAppleSigningIn: true));
    final result = _authRepo.signInWithApple();
    await result
        .match(
          (failure) {
            event.onFailure(failure.message);
            emit(
              state.copyWith(
                isAppleSigningIn: false,
                failureMessage: failure.message,
              ),
            );
          },
          (value) {
            event.onSuccess(value);
            emit(
              state.copyWith(
                isAppleSigningIn: false,
                status: CommonStateStatus.success,
              ),
            );
          },
        )
        .run();
  }

  Future<void> _onUpdatePassword(
    _UpdatePassword event,
    Emitter<AuthState> emit,
  ) async {
    // Validate passwords match and length
    if (event.newPassword != event.confirmPassword) {
      event.onFailure('Passwords do not match');
      return;
    }

    if (event.newPassword.length < 6) {
      event.onFailure('Password must be at least 6 characters');
      return;
    }

    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _authRepo.updatePassword(event.newPassword);

    await result
        .match(
          (failure) {
            event.onFailure(failure.message);
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
              ),
            );
          },
          (_) {
            event.onSuccess();
            emit(state.copyWith(status: CommonStateStatus.success));
          },
        )
        .run();
  }

  // Svae user data
  Future<void> _saveUserData(
    _SaveUserData event,
    Emitter<dynamic> emit,
  ) async {
    emit(state.copyWith(showErrorMessage: false));
    if (state.email == null ||
        state.userName == null ||
        state.fullname == null ||
        state.profession == null) {
      emit(
        state.copyWith(
          showErrorMessage: true,
        ),
      );
      return;
    }
    final validEmail = state.email!.isValid();
    final validUsername = state.userName!.isValid();
    final validFullname = state.fullname!.isValid();
    final validProfession = state.profession!.isValid();
    if (!validEmail || !validUsername || !validFullname || !validProfession) {
      emit(
        state.copyWith(
          showErrorMessage: true,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        status: CommonStateStatus.loading,
        showErrorMessage: false,
      ),
    );

    final result = await _authRepo
        .saveUserData(
          HashMap.from(
            {
              'email': state.email!.getOrCrash(),
              'fullname': state.fullname!.getOrCrash(),
              'profession': state.profession!.getOrCrash(),
              'username': state.userName!.getOrCrash(),
            },
          ),
        )
        .run();

    result.match(
      (failure) => emit(
        state.copyWith(
          status: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (success) => emit(
        state.copyWith(failureMessage: '', status: CommonStateStatus.success),
      ),
    );
  }

  // Update profile picture
  Future<void> _updateProfilePicture(
    _UpdateProfilePicture event,
    Emitter<dynamic> emit,
  ) async {
    emit(
      state.copyWith(
        status: CommonStateStatus.loading,
      ),
    );

    final result = await _authRepo
        .updateProfilePicture(event.data['image_url'] as String)
        .run();

    result.match(
      (failure) => emit(
        state.copyWith(
          status: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (success) => emit(
        state.copyWith(failureMessage: '', status: CommonStateStatus.success),
      ),
    );
  }

  // Delete user account
  Future<void> _onDeleteUserAccount(
    _DeleteUserAccount event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isDeletingAccount: true));

    final result = await _authRepo.deleteAccount().run();

    result.match(
      (failure) {
        event.onFailure(failure.message);
        emit(
          state.copyWith(
            isDeletingAccount: false,
            status: CommonStateStatus.failure,
            failureMessage: failure.message,
          ),
        );
      },
      (_) {
        emit(
          state.copyWith(
            isDeletingAccount: false,
            status: CommonStateStatus.success,
          ),
        );
        // Call onSuccess before clearing session so the UI callback
        // can show dialogs while the widget is still mounted
        event.onSuccess();
        sessionNotifier.value = null;
      },
    );
  }
}
