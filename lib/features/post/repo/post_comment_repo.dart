import 'dart:collection';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/error/failure.dart';
import 'package:naija_impact/features/post/model/post_comment_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class PostCommentRepo {
  TaskEither<Failure, PostCommentModel> createComment(
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, PostCommentModel> updateComment(
    String commentId,
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, Unit> deleteComment(String commentId);
  TaskEither<Failure, PostCommentModel> getComment(String commentId);
  TaskEither<Failure, List<PostCommentModel>> getPostComments(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, Unit> reactToComment(HashMap<String, dynamic> data);
  TaskEither<Failure, Unit> unreactToComment(String commentId);
}

@Injectable(as: PostCommentRepo)
class PostCommentRepoImpl implements PostCommentRepo {
  PostCommentRepoImpl({required SupabaseClient client}) : _client = client;

  final SupabaseClient _client;

  String? get _currentUserId => _client.auth.currentUser?.id;

  @override
  TaskEither<Failure, PostCommentModel> createComment(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        final commentResponse = await _client
            .from(DatabaseConstants.postCommentsTable)
            .insert(data)
            .select()
            .single();

        final commentId = commentResponse['id'] as String;

        final response = await _client
            .from(DatabaseConstants.postCommentView)
            .select()
            .eq('id', commentId)
            .single();

        return PostCommentModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, PostCommentModel> updateComment(
    String commentId,
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.postCommentsTable)
            .update(data)
            .eq('id', commentId)
            .eq('user_id', _currentUserId!);

        final response = await _client
            .from(DatabaseConstants.postCommentView)
            .select()
            .eq('id', commentId)
            .single();

        return PostCommentModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> deleteComment(String commentId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.postCommentsTable)
            .delete()
            .eq('id', commentId)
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
  TaskEither<Failure, PostCommentModel> getComment(String commentId) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.postCommentView)
            .select()
            .eq('id', commentId)
            .single();

        return PostCommentModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<PostCommentModel>> getPostComments(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final postId = params['post_id'] as String;
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;

        final response = await _client
            .from(DatabaseConstants.postCommentView)
            .select()
            .eq('post_id', postId)
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return response.map(PostCommentModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> reactToComment(HashMap<String, dynamic> data) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.postCommentReactionsTable)
            .insert(data);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> unreactToComment(String commentId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.postCommentReactionsTable)
            .delete()
            .eq('comment_id', commentId)
            .eq('user_id', _currentUserId!);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }
}
