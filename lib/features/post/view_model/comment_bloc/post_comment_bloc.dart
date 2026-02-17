import 'dart:collection';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/features/post/model/post_comment_model.dart';
import 'package:naija_impact/features/post/repo/post_comment_repo.dart';
import 'package:naija_impact/features/post/view/pagination/post_comments_pagination.dart';

part 'post_comment_event.dart';
part 'post_comment_state.dart';
part 'post_comment_bloc.freezed.dart';

@injectable
class PostCommentBloc extends Bloc<PostCommentEvent, PostCommentState> {
  final PostCommentsPagination postCommentsPagination;
  PostCommentBloc(this._postCommentRepo, {required this.postCommentsPagination})
    : super(const PostCommentState()) {
    _registerEventHandlers();
  }

  final PostCommentRepo _postCommentRepo;

  void _registerEventHandlers() {
    on<_CreateComment>(_onCreateComment, transformer: droppable());
    on<_UpdateComment>(_onUpdateComment, transformer: droppable());
    on<_DeleteComment>(_onDeleteComment, transformer: droppable());

    on<_GetComment>(_onGetComment, transformer: restartable());

    on<_ReactToComment>(_onReactToComment, transformer: droppable());
    on<_UnreactToComment>(_onUnreactToComment, transformer: droppable());
  }

  Future<void> _onCreateComment(
    _CreateComment event,
    Emitter<PostCommentState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _postCommentRepo.createComment(event.data);
    await result
        .match(
          (failure) {
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
              ),
            );
            event.onFailure?.call();
          },
          (comment) {
            addCommentToPagination(comment);
            emit(
              state.copyWith(
                status: CommonStateStatus.success,
                comment: comment,
              ),
            );
            event.onSuccess?.call();
          },
        )
        .run();
  }

  Future<void> _onUpdateComment(
    _UpdateComment event,
    Emitter<PostCommentState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _postCommentRepo.updateComment(event.commentId, event.data);
    await result
        .match(
          (failure) => emit(
            state.copyWith(
              status: CommonStateStatus.failure,
              failureMessage: failure.message,
            ),
          ),
          (comment) => emit(
            state.copyWith(
              status: CommonStateStatus.success,
              comment: comment,
            ),
          ),
        )
        .run();
  }

  Future<void> _onDeleteComment(
    _DeleteComment event,
    Emitter<PostCommentState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _postCommentRepo.deleteComment(event.commentId);
    await result
        .match(
          (failure) {
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
              ),
            );
            event.onFailure?.call();
          },
          (_) {
            removeCommentFromPaginatedList(event.commentId);
            emit(
              state.copyWith(
                status: CommonStateStatus.success,
                comment: null,
              ),
            );
            event.onSuccess?.call();
          },
        )
        .run();
  }

  Future<void> _onGetComment(
    _GetComment event,
    Emitter<PostCommentState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _postCommentRepo.getComment(event.commentId);
    await result
        .match(
          (failure) => emit(
            state.copyWith(
              status: CommonStateStatus.failure,
              failureMessage: failure.message,
            ),
          ),
          (comment) => emit(
            state.copyWith(
              status: CommonStateStatus.success,
              comment: comment,
            ),
          ),
        )
        .run();
  }

  Future<void> _onReactToComment(
    _ReactToComment event,
    Emitter<PostCommentState> emit,
  ) async {
    emit(state.copyWith(isReactionLoading: true));

    // Optimistic update
    updateCommentInPaginatedList(
      commentId: event.data['comment_id'] as String,
      updateFn: (comment) => comment.copyWith(
        reactionCount: comment.reactionCount + 1,
        authUserHasReacted: true,
      ),
    );

    final result = _postCommentRepo.reactToComment(event.data);
    await result.match(
      (failure) {
        // Revert optimistic update on failure
        updateCommentInPaginatedList(
          commentId: event.data['comment_id'] as String,
          updateFn: (comment) => comment.copyWith(
            reactionCount: comment.reactionCount - 1,
            authUserHasReacted: false,
          ),
        );
        emit(
          state.copyWith(
            isReactionLoading: false,
            failureMessage: failure.message,
          ),
        );
      },
      (_) => emit(state.copyWith(isReactionLoading: false)),
    ).run();
  }

  Future<void> _onUnreactToComment(
    _UnreactToComment event,
    Emitter<PostCommentState> emit,
  ) async {
    emit(state.copyWith(isReactionLoading: true));

    // Optimistic update
    updateCommentInPaginatedList(
      commentId: event.commentId,
      updateFn: (comment) => comment.copyWith(
        reactionCount: comment.reactionCount - 1,
        authUserHasReacted: false,
      ),
    );

    final result = _postCommentRepo.unreactToComment(event.commentId);
    await result.match(
      (failure) {
        // Revert optimistic update on failure
        updateCommentInPaginatedList(
          commentId: event.commentId,
          updateFn: (comment) => comment.copyWith(
            reactionCount: comment.reactionCount + 1,
            authUserHasReacted: true,
          ),
        );
        emit(
          state.copyWith(
            isReactionLoading: false,
            failureMessage: failure.message,
          ),
        );
      },
      (_) => emit(state.copyWith(isReactionLoading: false)),
    ).run();
  }

  /// Helper method to update a comment in the paginated list
  ///
  /// This method finds the comment by [commentId] and applies the [updateFn]
  /// to create an updated version of the comment. The updated comment is then
  /// reflected in the post comments pagination controller.
  ///
  /// Example usage:
  /// ```dart
  /// // Update reaction count and status
  /// updateCommentInPaginatedList(
  ///   commentId: 'comment-123',
  ///   updateFn: (comment) => comment.copyWith(
  ///     reactionCount: comment.reactionCount + 1,
  ///     authUserHasReacted: true,
  ///   ),
  /// );
  /// ```
  void updateCommentInPaginatedList({
    required String commentId,
    required PostCommentModel Function(PostCommentModel) updateFn,
  }) {
    postCommentsPagination.updateFast(
      (comment) => comment.id == commentId,
      updateFn,
    );
  }

  /// Helper method to remove a comment from the paginated list
  ///
  /// This method removes the comment with [commentId] from the
  /// post comments pagination controller.
  void removeCommentFromPaginatedList(String commentId) {
    postCommentsPagination.removeFast((comment) => comment.id == commentId);
  }

  /// Helper method to add a comment to the pagination list
  ///
  /// This method adds a new comment to the beginning of the comments list.
  /// Useful for optimistically adding a newly created comment.
  void addCommentToPagination(PostCommentModel comment) {
    postCommentsPagination.addFast(comment, atIndex: 0);
  }
}
