part of 'auth_bloc.dart';

@freezed
abstract class AuthState with _$AuthState {
  factory AuthState({
    @Default(CommonStateStatus.initial) CommonStateStatus status,
    @Default('') String failureMessage,
    @Default(null) Session? session,
    @Default(null) User? user,
    @Default(null) EmailAddress? email,
    @Default(null) Password? password,
    @Default(null) SignupPassword? signupPassword,
    @Default(null) UserName? userName,
    @Default(null) FullName? fullname,
    @Default(null) Profession? profession,
    @Default(false) bool showErrorMessage,
    @Default(false) bool isGoogleSigningIn,
    @Default(false) bool isAppleSigningIn,
    @Default(false) bool isUserNameChecking,
    @Default(false) bool isDeletingAccount,
  }) = _AuthState;
}
