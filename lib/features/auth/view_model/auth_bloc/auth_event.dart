part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.signInWithGoogle(
    void Function(Map<String, dynamic>? data) onSuccess,
    void Function(String failure) onFailure,
  ) = _SignInWithGoogle;
  const factory AuthEvent.signInWithEmail({
    void Function(String)? onSuccess,
    void Function(String)? onFailure,
  }) = _SignInWithEmail;
  const factory AuthEvent.signUpWithEmail() = _SignUpWithEmail;
  const factory AuthEvent.verifyOtp(
    HashMap<String, dynamic> data, {
    VoidCallback? onSuccess,
    void Function(String)? onFailure,
  }) = _VerifyOtp;
  const factory AuthEvent.verifyUsername(
    String username, {
    required void Function(bool) onSuccess,
    void Function(String)? onFailure,
  }) = _VerifyUsername;
  const factory AuthEvent.passwordRecovery({
    required String email,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) = _PasswordRecovery;
  const factory AuthEvent.resendEmailVerification(
    String email, {
    required bool isRecovery,
    VoidCallback? onSuccess,
    void Function(String)? onFailure,
  }) = _ResendEmailVerification;
  const factory AuthEvent.setEmail(String email) = _SetEmail;
  const factory AuthEvent.setPassword(String password) = _SetPassword;
  const factory AuthEvent.setSignupPassword(String password) = _SetSignupPassword;
  const factory AuthEvent.setUsername(String userName) = _SetUsername;
  const factory AuthEvent.setFullname(String fullname) = _SetFullname;
  const factory AuthEvent.setProfession(String profession) = _SetProfession;
  const factory AuthEvent.signInWithApple(
    void Function(Map<String, dynamic>? data) onSuccess,
    void Function(String failure) onFailure,
  ) = _SignInWithApple;
  const factory AuthEvent.updatePassword({
    required String newPassword,
    required String confirmPassword,
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) = _UpdatePassword;
  const factory AuthEvent.updateProfilePicture(HashMap<String, dynamic> data) =
      _UpdateProfilePicture;
  const factory AuthEvent.saveUserData() = _SaveUserData;
  const factory AuthEvent.deleteUserAccount({
    required VoidCallback onSuccess,
    required void Function(String) onFailure,
  }) = _DeleteUserAccount;
}
