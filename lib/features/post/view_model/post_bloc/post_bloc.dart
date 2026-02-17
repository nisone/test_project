import 'dart:async';
import 'dart:collection';
import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/post/repo/post_repo.dart';
import 'package:naija_impact/features/post/view/pagination/feed_posts_pagination.dart';
import 'package:naija_impact/features/post/view/pagination/user_posts_pagination.dart';

part 'post_event.dart';
part 'post_state.dart';
part 'post_bloc.freezed.dart';

@injectable
class PostBloc extends Bloc<PostEvent, PostState> {
  final FeedPostsPagination feedPostsPagination;
  final UserPostsPagination userPostsPagination;
  PostBloc(this.feedPostsPagination, this.userPostsPagination, this._postRepo)
    : super(const PostState()) {
    _registerEventHandlers();
  }

  final PostRepo _postRepo;

  void _registerEventHandlers() {
    on<_CreatePost>(_onCreatePost, transformer: droppable());
    on<_UpdatePost>(_onUpdatePost, transformer: droppable());
    on<_DeletePost>(_onDeletePost, transformer: droppable());

    on<_GetPost>(_onGetPost, transformer: restartable());

    on<_ReactToPost>(_onReactToPost, transformer: droppable());
    on<_UnreactToPost>(_onUnreactToPost, transformer: droppable());

    on<_ViewPost>(_onViewPost, transformer: droppable());
    on<_SharePost>(_onSharePost, transformer: droppable());
    on<_UpdateCommentCount>(_onUpdateCommentCount, transformer: droppable());
    on<_ReportPost>(_onReportPost, transformer: droppable());
  }

  Future<void> _onCreatePost(
    _CreatePost event,
    Emitter<PostState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _postRepo.createPost(event.data).run();
    await result.match(
      (failure) async {
        emit(
          state.copyWith(
            status: CommonStateStatus.failure,
            failureMessage: failure.message,
          ),
        );
      },
      (post) async {
        if (event.medias != null && event.medias!.isNotEmpty) {
          final mediaResult = await _postRepo
              .addPostMedias(post.id, event.medias!)
              .run();
          mediaResult.match(
            (failure) {
              // Even if media upload fails, the post was created.
              emit(
                state.copyWith(
                  status: CommonStateStatus.success,
                  post: post,
                ),
              );
            },
            (medias) {
              emit(
                state.copyWith(
                  status: CommonStateStatus.success,
                  post: post,
                ),
              );
            },
          );
        } else {
          emit(
            state.copyWith(
              status: CommonStateStatus.success,
              post: post,
            ),
          );
        }
      },
    );
  }

  Future<void> _onUpdatePost(
    _UpdatePost event,
    Emitter<PostState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _postRepo.updatePost(event.postId, event.data);
    await result
        .match(
          (failure) => emit(
            state.copyWith(
              status: CommonStateStatus.failure,
              failureMessage: failure.message,
            ),
          ),
          (post) => emit(
            state.copyWith(
              status: CommonStateStatus.success,
              post: post,
            ),
          ),
        )
        .run();
  }

  Future<void> _onDeletePost(
    _DeletePost event,
    Emitter<PostState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _postRepo.deletePost(event.postId);
    await result
        .match(
          (failure) {
            event.onFailure?.call();
            emit(
              state.copyWith(
                status: CommonStateStatus.failure,
                failureMessage: failure.message,
              ),
            );
          },
          (_) {
            removePostFromPaginatedLists(event.postId);
            event.onSuccess?.call();
            emit(
              state.copyWith(
                status: CommonStateStatus.success,
                post: null,
              ),
            );
          },
        )
        .run();
  }

  Future<void> _onGetPost(
    _GetPost event,
    Emitter<PostState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = _postRepo.getPost(event.postId);
    await result
        .match(
          (failure) => emit(
            state.copyWith(
              status: CommonStateStatus.failure,
              failureMessage: failure.message,
            ),
          ),
          (post) => emit(
            state.copyWith(
              status: CommonStateStatus.success,
              post: post,
            ),
          ),
        )
        .run();
  }

  Future<void> _onReactToPost(
    _ReactToPost event,
    Emitter<PostState> emit,
  ) async {
    emit(state.copyWith(isReactionLoading: true));

    // TODO: Optimistic Update
    updatePostInPaginatedLists(
      postId: event.postId,
      updateFn: (post) => post.copyWith(
        reactionCount: post.reactionCount + 1,
        authUserHasReacted: true,
      ),
    );
    final result = _postRepo.reactToPost(event.postId);
    await result
        .match(
          (failure) {
            event.onFailure?.call();
            updatePostInPaginatedLists(
              postId: event.postId,
              updateFn: (post) => post.copyWith(
                reactionCount: post.reactionCount - 1,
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
          (_) {
            event.onSuccess?.call();
            emit(state.copyWith(isReactionLoading: false));
          },
        )
        .run();
  }

  Future<void> _onUnreactToPost(
    _UnreactToPost event,
    Emitter<PostState> emit,
  ) async {
    emit(state.copyWith(isReactionLoading: true));
    updatePostInPaginatedLists(
      postId: event.postId,
      updateFn: (post) => post.copyWith(
        reactionCount: post.reactionCount - 1,
        authUserHasReacted: false,
      ),
    );
    final result = _postRepo.unreactToPost(event.postId);
    await result
        .match(
          (failure) {
            event.onFailure?.call();
            updatePostInPaginatedLists(
              postId: event.postId,
              updateFn: (post) => post.copyWith(
                reactionCount: post.reactionCount + 1,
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
          (_) {
            event.onSuccess?.call();
            emit(state.copyWith(isReactionLoading: false));
          },
        )
        .run();
  }

  Future<void> _onViewPost(
    _ViewPost event,
    Emitter<PostState> emit,
  ) async {
    // Fire and forget or simple await
    final result = await _postRepo.viewPost(event.postId).run();
    result.match((l) {}, (r) {
      updatePostInPaginatedLists(
        postId: event.postId,
        updateFn: (post) => post.copyWith(viewsCount: post.viewsCount + 1),
      );
    });
  }

  Future<void> _onSharePost(
    _SharePost event,
    Emitter<PostState> emit,
  ) async {
    final result = await _postRepo.sharePost(event.postId).run();
    result.match(
      (l) {
        event.onFailure?.call();
      },
      (r) {
        event.onSuccess?.call();
        updatePostInPaginatedLists(
          postId: event.postId,
          updateFn: (post) => post.copyWith(
            shareCount: post.shareCount + 1,
          ),
        );
      },
    );
  }

  FutureOr<void> _onUpdateCommentCount(
    _UpdateCommentCount event,
    Emitter<PostState> emit,
  ) {
    updatePostInPaginatedLists(
      postId: event.postId,
      updateFn: (post) => post.copyWith(
        commentCount: post.commentCount + 1,
      ),
    );
  }

  FutureOr<void> _onReportPost(
    _ReportPost event,
    Emitter<PostState> emit,
  ) async {
    final result = await _postRepo
        .reportPost(
          HashMap.from({
            'post_id': event.postId,
            'reporter_id': event.userId,
            'reason': 'other',
          }),
        )
        .run();
    result.match(
      (l) {
        event.onFailure?.call();
      },
      (r) {
        event.onSuccess?.call();
      },
    );
  }

  /// Helper method to update a post in all paginated lists
  ///
  /// This method finds the post by [postId] and applies the [updateFn]
  /// to create an updated version of the post. The updated post is then
  /// reflected in both feed and user posts pagination controllers.
  ///
  /// Example usage:
  /// ```dart
  /// // Update reaction count and status
  /// updatePostInPaginatedLists(
  ///   postId: 'post-123',
  ///   updateFn: (post) => post.copyWith(
  ///     reactionCount: post.reactionCount + 1,
  ///     authUserHasReacted: true,
  ///   ),
  /// );
  /// ```
  void updatePostInPaginatedLists({
    required String postId,
    required PostModel Function(PostModel) updateFn,
  }) {
    // Update in feed posts pagination
    feedPostsPagination.updateFast(
      (post) => post.id == postId,
      updateFn,
    );

    // Update in user posts pagination
    userPostsPagination.updateFast(
      (post) => post.id == postId,
      updateFn,
    );
  }

  /// Helper method to remove a post from all paginated lists
  ///
  /// This method removes the post with [postId] from both feed and
  /// user posts pagination controllers.
  void removePostFromPaginatedLists(String postId) {
    // Remove from feed posts pagination
    feedPostsPagination.removeFast((post) => post.id == postId);

    // Remove from user posts pagination
    userPostsPagination.removeFast((post) => post.id == postId);
  }

  /// Helper method to add a post to the feed pagination list
  ///
  /// This method adds a new post to the beginning of the feed posts list.
  /// Useful for optimistically adding a newly created post.
  void addPostToFeedPagination(PostModel post) {
    feedPostsPagination.addFast(post, atIndex: 0);
  }
}
