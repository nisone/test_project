import 'dart:collection';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/error/failure.dart';
import 'package:naija_impact/features/post/model/hashtag_model.dart';
import 'package:naija_impact/features/post/model/post_media_model.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class PostRepo {
  TaskEither<Failure, PostModel> createPost(HashMap<String, dynamic> data);
  TaskEither<Failure, PostModel> updatePost(
    String postId,
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, Unit> deletePost(String postId);
  TaskEither<Failure, PostModel> getPost(String postId);
  TaskEither<Failure, List<PostModel>> getPosts(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, List<PostModel>> getUserPosts(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, List<PostModel>> getFeedPosts(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, Unit> reactToPost(String postId);
  TaskEither<Failure, Unit> unreactToPost(String postId);
  TaskEither<Failure, Unit> viewPost(String postId);
  TaskEither<Failure, Unit> sharePost(String postId);
  TaskEither<Failure, List<PostMediaModel>> addPostMedias(
    String postId,
    List<HashMap<String, dynamic>> medias,
  );
  TaskEither<Failure, Unit> deletePostMedia(String mediaId);

  // Hashtag methods
  TaskEither<Failure, List<HashtagModel>> upsertHashtags(List<String> hashtags);
  TaskEither<Failure, Unit> addPostHashtags(
    String postId,
    List<String> hashtagIds,
  );

  // Mention methods
  TaskEither<Failure, Unit> addPostMentions(
    String postId,
    List<String> userIds,
  );
  TaskEither<Failure, Map<String, String>> getUserIdsByUsernames(
    List<String> usernames,
  );
  TaskEither<Failure, Unit> reportPost(HashMap<String, dynamic> data);
}

@Injectable(as: PostRepo)
class PostRepoImpl implements PostRepo {
  PostRepoImpl({required SupabaseClient client}) : _client = client;

  final SupabaseClient _client;

  String? get _currentUserId => _client.auth.currentUser?.id;

  @override
  TaskEither<Failure, PostModel> createPost(HashMap<String, dynamic> data) {
    return TaskEither.tryCatch(
      () async {
        final postResponse = await _client
            .from(DatabaseConstants.postsTable)
            .insert(data)
            .select()
            .single();

        final postId = postResponse['id'] as String;

        final response = await _client
            .from(DatabaseConstants.postDetailView)
            .select()
            .eq('id', postId)
            .single();

        return PostModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, PostModel> updatePost(
    String postId,
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.postsTable)
            .update(data)
            .eq('id', postId)
            .eq('user_id', _currentUserId!);

        final response = await _client
            .from(DatabaseConstants.postDetailView)
            .select()
            .eq('id', postId)
            .single();

        return PostModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> deletePost(String postId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.postsTable)
            .delete()
            .eq('id', postId)
            .eq('user_id', _currentUserId!);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, PostModel> getPost(String postId) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.postDetailView)
            .select()
            .eq('id', postId)
            .single();

        return PostModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<PostModel>> getPosts(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;
        final postType = params['post_type'] as String?;

        var query = _client.from(DatabaseConstants.postDetailView).select();

        if (postType != null) {
          query = query.eq('post_type', postType);
        }

        final response = await query
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return response.map(PostModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<PostModel>> getUserPosts(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final userId = params['user_id'] as String;
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;

        final response = await _client
            .from(DatabaseConstants.postDetailView)
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: true)
            .range(offset, offset + limit - 1);

        return response.map(PostModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<PostModel>> getFeedPosts(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;
        final searchQuery = params['search_query'] as String?;
        var query = _client.from(DatabaseConstants.postDetailView).select();

        if (searchQuery != null && searchQuery.isNotEmpty) {
          query = query.or(
            'username.ilike.%$searchQuery%,user_fullname.ilike.%$searchQuery%',
          );
        }

        final response = await query
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);
        return response.map(PostModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> reactToPost(String postId) {
    return TaskEither.tryCatch(
      () async {
        await _client.from(DatabaseConstants.postReactionsTable).insert({
          'post_id': postId,
          'user_id': _currentUserId,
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
  TaskEither<Failure, Unit> unreactToPost(String postId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.postReactionsTable)
            .delete()
            .eq('post_id', postId)
            .eq('user_id', _currentUserId!);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> viewPost(String postId) {
    return TaskEither.tryCatch(
      () async {
        await _client.from(DatabaseConstants.postViewsTable).upsert(
          {
            'post_id': postId,
            'user_id': _currentUserId,
          },
          onConflict: 'post_id,user_id',
        );
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> sharePost(String postId) {
    return TaskEither.tryCatch(
      () async {
        await _client.from(DatabaseConstants.postSharesTable).insert({
          'post_id': postId,
          'user_id': _currentUserId,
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
  TaskEither<Failure, List<PostMediaModel>> addPostMedias(
    String postId,
    List<HashMap<String, dynamic>> medias,
  ) {
    return TaskEither.tryCatch(
      () async {
        final mediaData = medias
            .map(
              (m) => {
                ...m,
                'post_id': postId,
              },
            )
            .toList();

        final response = await _client
            .from(DatabaseConstants.postMediasTable)
            .insert(mediaData)
            .select();

        return response.map(PostMediaModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> deletePostMedia(String mediaId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.postMediasTable)
            .delete()
            .eq('id', mediaId);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<HashtagModel>> upsertHashtags(
    List<String> hashtags,
  ) {
    return TaskEither.tryCatch(
      () async {
        if (hashtags.isEmpty) return [];

        // Normalize hashtags to lowercase
        final normalizedHashtags = hashtags
            .map((h) => h.toLowerCase().trim())
            .toSet()
            .toList();

        // Call the upsert_hashtags function
        final response = await _client.rpc(
          'upsert_hashtags',
          params: {'hashtag_names': normalizedHashtags},
        );

        if (response is List) {
          return response
              .map(
                (h) => HashtagModel(
                  id: h['id'] as String,
                  name: h['name'] as String,
                  createdAt: DateTime.now(),
                ),
              )
              .toList();
        }

        return [];
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> addPostHashtags(
    String postId,
    List<String> hashtagIds,
  ) {
    return TaskEither.tryCatch(
      () async {
        if (hashtagIds.isEmpty) return unit;

        final hashtagData = hashtagIds
            .map(
              (hashtagId) => {
                'post_id': postId,
                'hashtag_id': hashtagId,
              },
            )
            .toList();

        await _client
            .from(DatabaseConstants.postHashtagsTable)
            .upsert(hashtagData, onConflict: 'post_id,hashtag_id');

        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> addPostMentions(
    String postId,
    List<String> userIds,
  ) {
    return TaskEither.tryCatch(
      () async {
        if (userIds.isEmpty) return unit;

        final mentionData = userIds
            .map(
              (userId) => {
                'post_id': postId,
                'mentioned_user_id': userId,
              },
            )
            .toList();

        await _client
            .from(DatabaseConstants.postMentionsTable)
            .upsert(mentionData, onConflict: 'post_id,mentioned_user_id');

        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Map<String, String>> getUserIdsByUsernames(
    List<String> usernames,
  ) {
    return TaskEither.tryCatch(
      () async {
        if (usernames.isEmpty) return {};

        // Normalize usernames to lowercase
        final normalizedUsernames = usernames
            .map((u) => u.toLowerCase().trim())
            .toSet()
            .toList();

        final response = await _client
            .from(DatabaseConstants.usersTable)
            .select('id, username')
            .inFilter('username', normalizedUsernames);

        final Map<String, String> usernameToIdMap = {};
        for (final user in response) {
          final username = user['username'] as String?;
          final id = user['id'] as String?;
          if (username != null && id != null) {
            usernameToIdMap[username.toLowerCase()] = id;
          }
        }

        return usernameToIdMap;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> reportPost(HashMap<String, dynamic> data) {
    return TaskEither.tryCatch(
      () async {
        await _client.from(DatabaseConstants.postReports).insert(data);

        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }
}
