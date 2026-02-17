part of 'profile_bloc.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  // Profile CRUD
  const factory ProfileEvent.createProfile(HashMap<String, dynamic> data) =
      _CreateProfile;
  const factory ProfileEvent.updateProfile(HashMap<String, dynamic> data) =
      _UpdateProfile;
  const factory ProfileEvent.deleteProfile() = _DeleteProfile;

  // Fetch profile
  const factory ProfileEvent.getProfile(
    String id, {
    Function(ProfileModel?)? onSuccess,
  }) = _GetProfile;
  const factory ProfileEvent.getProfileByUserName(
    String username, {
    Function(ProfileModel?)? onSuccess,
  }) = _GetProfileByUserName;

  // Follow/Unfollow
  const factory ProfileEvent.followUser(
    String userId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _FollowUser;
  const factory ProfileEvent.unfollowUser(
    String userId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _UnfollowUser;

  // Block/Unblock
  const factory ProfileEvent.blockUser(String userId) = _BlockUser;
  const factory ProfileEvent.unblockUser(String userId) = _UnblockUser;
}
