import 'dart:collection';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/error/failure.dart';
import 'package:naija_impact/features/post/model/post_media_model.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class ProfileRepo {
  TaskEither<Failure, Unit> createProfile(HashMap<String, dynamic> data);
  TaskEither<Failure, ProfileModel> updateProfile(
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, Unit> deleteProfile();
  TaskEither<Failure, ProfileModel?> getProfile(String id);
  TaskEither<Failure, ProfileModel> getProfileByUserName(String username);
  TaskEither<Failure, List<ProfileModel>> getFollowingProfiles(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, List<ProfileModel>> getFollowedProfiles(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, List<ProfileModel>> getVerifiedProfiles(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, List<ProfileModel>> getProfilesByName(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, Unit> followUser(String userId);
  TaskEither<Failure, Unit> unfollowUser(String userId);
  TaskEither<Failure, Unit> blockUser(String userId);
  TaskEither<Failure, Unit> unblockUser(String userId);
  TaskEither<Failure, List<PostMediaModel>> getUserPostMedias(
    HashMap<String, dynamic> params,
  );
}

@Injectable(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  ProfileRepoImpl({required SupabaseClient client}) : _client = client;

  final SupabaseClient _client;

  String? get _currentUserId => _client.auth.currentUser?.id;

  @override
  TaskEither<Failure, Unit> createProfile(HashMap<String, dynamic> data) {
    return TaskEither.tryCatch(
      () async {
        await _client.from(DatabaseConstants.usersTable).insert(data);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, ProfileModel> updateProfile(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.usersTable)
            .update(data)
            .eq('id', _currentUserId!);

        final response = await _client
            .from(DatabaseConstants.userDetailView)
            .select()
            .eq('id', _currentUserId!)
            .single();

        return ProfileModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> deleteProfile() {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.usersTable)
            .delete()
            .eq('id', _currentUserId!);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, ProfileModel?> getProfile(String id) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.userDetailView)
            .select()
            .eq('id', id)
            .maybeSingle();

        if (response == null) {
          return null;
        }

        return ProfileModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, ProfileModel> getProfileByUserName(String username) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.userDetailView)
            .select()
            .eq('username', username)
            .single();

        return ProfileModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<ProfileModel>> getFollowingProfiles(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final userId = params['user_id'] as String;
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;

        // If fetching current user's following, use the view directly
        if (userId == _currentUserId) {
          final response = await _client
              .from(DatabaseConstants.userDetailView)
              .select()
              .eq('auth_user_is_following', true)
              .range(offset, offset + limit - 1);

          return response.map(ProfileModel.fromJson).toList();
        }

        // For other users, fetch via user_follows table
        final followsResponse = await _client
            .from(DatabaseConstants.userFollowsTable)
            .select('following_id')
            .eq('follower_id', userId)
            .range(offset, offset + limit - 1);

        final followingIds = followsResponse
            .map((e) => e['following_id'] as String)
            .toList();

        if (followingIds.isEmpty) {
          return <ProfileModel>[];
        }

        final profilesResponse = await _client
            .from(DatabaseConstants.userDetailView)
            .select()
            .inFilter('id', followingIds);

        return profilesResponse.map(ProfileModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<ProfileModel>> getFollowedProfiles(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final userId = params['user_id'] as String;
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;

        // Get user IDs that follow the given user
        final followsResponse = await _client
            .from(DatabaseConstants.userFollowsTable)
            .select('follower_id')
            .eq('following_id', userId)
            .range(offset, offset + limit - 1);

        final followerIds = followsResponse
            .map((e) => e['follower_id'] as String)
            .toList();

        if (followerIds.isEmpty) {
          return <ProfileModel>[];
        }

        // Get profiles of followers
        final profilesResponse = await _client
            .from(DatabaseConstants.userDetailView)
            .select()
            .inFilter('id', followerIds);

        return profilesResponse.map(ProfileModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<ProfileModel>> getVerifiedProfiles(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;

        final response = await _client
            .from(DatabaseConstants.userDetailView)
            .select()
            .eq('is_verified', true)
            .range(offset, offset + limit - 1);

        return response.map(ProfileModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<ProfileModel>> getProfilesByName(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final query = params['query'] as String;
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;

        final response = await _client
            .from(DatabaseConstants.userDetailView)
            .select()
            .or('fullname.ilike.%$query%,username.ilike.%$query%')
            .range(offset, offset + limit - 1);

        return response.map(ProfileModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> followUser(String userId) {
    return TaskEither.tryCatch(
      () async {
        await _client.from(DatabaseConstants.userFollowsTable).insert({
          'follower_id': _currentUserId,
          'following_id': userId,
        });
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> unfollowUser(String userId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.userFollowsTable)
            .delete()
            .eq('follower_id', _currentUserId!)
            .eq('following_id', userId);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> blockUser(String userId) {
    return TaskEither.tryCatch(
      () async {
        await _client.from(DatabaseConstants.blockedUsersTable).insert({
          'blocker_id': _currentUserId,
          'blocked_id': userId,
        });
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> unblockUser(String userId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.blockedUsersTable)
            .delete()
            .eq('blocker_id', _currentUserId!)
            .eq('blocked_id', userId);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<PostMediaModel>> getUserPostMedias(
    HashMap<String, dynamic> params,
  ) {
    final userId = params['user_id'] as String;
    final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
    final offset = params['offset'] as int? ?? 0;
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.postMediasTable)
            .select()
            .eq('user_id', userId)
            .range(offset, offset + limit - 1);
        return response.map(PostMediaModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }
}
