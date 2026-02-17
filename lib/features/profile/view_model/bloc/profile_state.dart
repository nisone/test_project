part of 'profile_bloc.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState({
    // Current profile
    @Default(null) ProfileModel? profile,
    @Default(CommonStateStatus.initial) CommonStateStatus status,
    @Default(null) String? failureMessage,

    // Action loading states
    @Default(false) bool isFollowUnfollowLoading,
    @Default(false) bool isBlockUnblockLoading,
  }) = _ProfileState;
}
