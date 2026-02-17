part of 'auth_check_bloc.dart';

@freezed
class AuthCheckEvent with _$AuthCheckEvent {
  const factory AuthCheckEvent.checkAuth() = _CheckAuth;
  const factory AuthCheckEvent.signedOut() = _SignedOut;
}
