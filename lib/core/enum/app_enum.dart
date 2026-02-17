enum CommonStateStatus { initial, loading, success, failure }

enum CommonStateOperation {
  initial,
  signInWithEmail,
  signUpWithEmail,
  verifyOtp,
  resendEmailVerification,
  signOut,
  passwordRecovery,
  updatePassword,
  saveUserData,
  updateProfilePicture,
  checkUsernameAvailability,
}
