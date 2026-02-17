import 'dart:collection';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/profile/repo/profile_repo.dart';
import 'package:naija_impact/features/profile/view/pagination/followed_profiles_pagination.dart';
import 'package:naija_impact/features/profile/view/pagination/following_profiles_pagination.dart';
import 'package:naija_impact/features/profile/view/pagination/profiles_by_name_pagination.dart';
import 'package:naija_impact/features/profile/view/pagination/user_post_media_pagination.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc(
    this._profileRepo,
    this.userPostMediaPagination,
    this.profilesByNamePagination, {
    required this.followedProfilesPagination,
    required this.followingProfilesPagination,
  }) : super(const ProfileState()) {
    _registerEventHandlers();
  }
  final UserPostMediaPagination userPostMediaPagination;
  final ProfilesByNamePagination profilesByNamePagination;
  final FollowingProfilesPagination followingProfilesPagination;
  final FollowedProfilesPagination followedProfilesPagination;

  final ProfileRepo _profileRepo;

  void _registerEventHandlers() {
    // Profile CRUD
    on<_CreateProfile>(_onCreateProfile, transformer: droppable());
    on<_UpdateProfile>(_onUpdateProfile, transformer: droppable());
    on<_DeleteProfile>(_onDeleteProfile, transformer: droppable());

    // Fetch profile
    on<_GetProfile>(_onGetProfile, transformer: restartable());
    on<_GetProfileByUserName>(
      _onGetProfileByUserName,
      transformer: restartable(),
    );

    // Follow/Unfollow
    on<_FollowUser>(_onFollowUser, transformer: droppable());
    on<_UnfollowUser>(_onUnfollowUser, transformer: droppable());

    // Block/Unblock
    on<_BlockUser>(_onBlockUser, transformer: droppable());
    on<_UnblockUser>(_onUnblockUser, transformer: droppable());
  }

  // ==================== Profile CRUD ====================

  Future<void> _onCreateProfile(
    _CreateProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _profileRepo.createProfile(event.data);
    await result
        .match(
          (failure) => emit(
            state.copyWith(
              status: CommonStateStatus.failure,
              failureMessage: failure.message,
            ),
          ),
          (_) => emit(state.copyWith(status: CommonStateStatus.success)),
        )
        .run();
  }

  Future<void> _onUpdateProfile(
    _UpdateProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _profileRepo.updateProfile(event.data);
    await result.match(
      (failure) => emit(
        state.copyWith(
          status: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (profile) {
        _updateAuthProfileIfNeeded(profile);
        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            profile: profile,
          ),
        );
      },
    ).run();
  }

  Future<void> _onDeleteProfile(
    _DeleteProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _profileRepo.deleteProfile();
    await result
        .match(
          (failure) => emit(
            state.copyWith(
              status: CommonStateStatus.failure,
              failureMessage: failure.message,
            ),
          ),
          (_) => emit(
            state.copyWith(
              status: CommonStateStatus.success,
              profile: null,
            ),
          ),
        )
        .run();
  }

  // ==================== Fetch Profile ====================

  Future<void> _onGetProfile(
    _GetProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _profileRepo.getProfile(event.id);
    await result.match(
      (failure) => emit(
        state.copyWith(
          status: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (profile) {
        _updateAuthProfileIfNeeded(profile);
        event.onSuccess?.call(profile);
        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            profile: profile,
          ),
        );
      },
    ).run();
  }

  Future<void> _onGetProfileByUserName(
    _GetProfileByUserName event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _profileRepo.getProfileByUserName(event.username);

    await result.match(
      (failure) => emit(
        state.copyWith(
          status: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (profile) {
        _updateAuthProfileIfNeeded(profile);
        event.onSuccess?.call(profile);
        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            profile: profile,
          ),
        );
      },
    ).run();
  }

  /// Updates a profile field across all relevant paginations optimistically.
  void _updateProfileInPaginations(
    String userId,
    ProfileModel Function(ProfileModel) updateFn,
  ) {
    followedProfilesPagination.updateFast(
      (profile) => profile.id == userId,
      updateFn,
    );
    followingProfilesPagination.updateFast(
      (profile) => profile.id == userId,
      updateFn,
    );
    profilesByNamePagination.updateFast(
      (profile) => profile.id == userId,
      updateFn,
    );
  }

  // ==================== Follow/Unfollow ====================

  Future<void> _onFollowUser(
    _FollowUser event,
    Emitter<ProfileState> emit,
  ) async {
    // Optimistic Update
    final previousProfile = state.profile;
    final isViewingTargetUser = state.profile?.id == event.userId;

    if (isViewingTargetUser) {
      final updatedProfile = state.profile?.copyWith(
        authUserIsFollowing: true,
        followersCount: (state.profile?.followersCount ?? 0) + 1,
      );
      emit(state.copyWith(profile: updatedProfile));
    }

    _updateProfileInPaginations(
      event.userId,
      (profile) => profile.copyWith(
        authUserIsFollowing: true,
        followersCount: profile.followersCount + 1,
      ),
    );

    emit(state.copyWith(isFollowUnfollowLoading: true));

    final result = _profileRepo.followUser(event.userId);
    await result
        .match(
          (failure) {
            emit(
              state.copyWith(
                isFollowUnfollowLoading: false,
                profile: previousProfile,
                failureMessage: failure.message,
              ),
            );
            // Rollback pagination
            _updateProfileInPaginations(
              event.userId,
              (profile) => profile.copyWith(
                authUserIsFollowing: false,
                followersCount: profile.followersCount - 1,
              ),
            );
            event.onFailure?.call();
          },
          (_) {
            emit(state.copyWith(isFollowUnfollowLoading: false));
            event.onSuccess?.call();
          },
        )
        .run();
  }

  Future<void> _onUnfollowUser(
    _UnfollowUser event,
    Emitter<ProfileState> emit,
  ) async {
    // Optimistic Update
    final previousProfile = state.profile;
    final isViewingTargetUser = state.profile?.id == event.userId;

    if (isViewingTargetUser) {
      final updatedProfile = state.profile?.copyWith(
        authUserIsFollowing: false,
        followersCount: (state.profile?.followersCount ?? 0) - 1,
      );
      emit(state.copyWith(profile: updatedProfile));
    }

    _updateProfileInPaginations(
      event.userId,
      (profile) => profile.copyWith(
        authUserIsFollowing: false,
        followersCount: profile.followersCount - 1,
      ),
    );

    emit(state.copyWith(isFollowUnfollowLoading: true));

    final result = _profileRepo.unfollowUser(event.userId);
    await result
        .match(
          (failure) {
            emit(
              state.copyWith(
                isFollowUnfollowLoading: false,
                profile: previousProfile,
                failureMessage: failure.message,
              ),
            );
            // Rollback pagination
            _updateProfileInPaginations(
              event.userId,
              (profile) => profile.copyWith(
                authUserIsFollowing: true,
                followersCount: profile.followersCount + 1,
              ),
            );
            event.onFailure?.call();
          },
          (_) {
            emit(state.copyWith(isFollowUnfollowLoading: false));
            event.onSuccess?.call();
          },
        )
        .run();
  }

  // ==================== Block/Unblock ====================

  Future<void> _onBlockUser(
    _BlockUser event,
    Emitter<ProfileState> emit,
  ) async {
    // Optimistic Update
    final previousProfile = state.profile;
    final isViewingTargetUser = state.profile?.id == event.userId;

    if (isViewingTargetUser) {
      final updatedProfile = state.profile?.copyWith(authUserBlocked: true);
      emit(state.copyWith(profile: updatedProfile));
    }

    _updateProfileInPaginations(
      event.userId,
      (profile) => profile.copyWith(authUserBlocked: true),
    );

    emit(state.copyWith(isBlockUnblockLoading: true));

    final result = _profileRepo.blockUser(event.userId);
    await result
        .match(
          (failure) {
            emit(
              state.copyWith(
                isBlockUnblockLoading: false,
                profile: previousProfile,
                failureMessage: failure.message,
              ),
            );
            // Rollback pagination
            _updateProfileInPaginations(
              event.userId,
              (profile) => profile.copyWith(authUserBlocked: false),
            );
          },
          (_) {
            emit(state.copyWith(isBlockUnblockLoading: false));
          },
        )
        .run();
  }

  Future<void> _onUnblockUser(
    _UnblockUser event,
    Emitter<ProfileState> emit,
  ) async {
    // Optimistic Update
    final previousProfile = state.profile;
    final isViewingTargetUser = state.profile?.id == event.userId;

    if (isViewingTargetUser) {
      final updatedProfile = state.profile?.copyWith(authUserBlocked: false);
      emit(state.copyWith(profile: updatedProfile));
    }

    _updateProfileInPaginations(
      event.userId,
      (profile) => profile.copyWith(authUserBlocked: false),
    );

    emit(state.copyWith(isBlockUnblockLoading: true));

    final result = _profileRepo.unblockUser(event.userId);
    await result
        .match(
          (failure) {
            emit(
              state.copyWith(
                isBlockUnblockLoading: false,
                profile: previousProfile,
                failureMessage: failure.message,
              ),
            );
            // Rollback pagination
            _updateProfileInPaginations(
              event.userId,
              (profile) => profile.copyWith(authUserBlocked: true),
            );
          },
          (_) {
            emit(state.copyWith(isBlockUnblockLoading: false));
          },
        )
        .run();
  }

  /// Updates auth profile notifier if the profile belongs to the current user
  void _updateAuthProfileIfNeeded(ProfileModel? profile) {
    if (profile == null) return;
    final currentUserId = sessionNotifier.value?.user.id;
    if (currentUserId != null && profile.id == currentUserId) {
      authProfileNotifier.value = profile;
    }
  }
}
