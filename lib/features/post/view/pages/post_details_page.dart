import 'dart:collection';
import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/core/core.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/services/deep_linking_service.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/post/model/post_comment_model.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/post/view/widgets/comment_content_widget.dart';
import 'package:naija_impact/features/post/view/widgets/comment_input_widget.dart';
import 'package:naija_impact/features/post/view/widgets/post_content_widget.dart';
import 'package:naija_impact/features/post/view_model/comment_bloc/post_comment_bloc.dart';
import 'package:naija_impact/features/post/view_model/post_bloc/post_bloc.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';

@RoutePage()
class PostDetailsPage extends StatefulWidget {
  const PostDetailsPage({
    super.key,
    this.post,
    required this.postId,
    this.postBloc,
    this.postCommentBloc,
  });
  final PostModel? post;
  final String postId;
  final PostBloc? postBloc;
  final PostCommentBloc? postCommentBloc;

  @override
  State<PostDetailsPage> createState() => _PostDetailsPageState();
}

class _PostDetailsPageState extends State<PostDetailsPage> {
  late final PostBloc _postBloc;
  late final PostCommentBloc _postCommentBloc;
  final TextEditingController _commentController = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();
  PostModel? _currentPost;
  // bool _isSubmittingComment = false;

  @override
  void initState() {
    super.initState();
    _postBloc = widget.postBloc ?? getIt<PostBloc>();
    _postCommentBloc = widget.postCommentBloc ?? getIt<PostCommentBloc>();
    _currentPost = widget.post;

    // Set the postId for comments pagination

    // Check if post ID has changed BEFORE updating it
    if (_postCommentBloc.postCommentsPagination.previousPostId !=
        widget.postId) {
      _postCommentBloc.postCommentsPagination.pagingController.refresh();
    }
    _postCommentBloc.postCommentsPagination.postId = widget.postId;
    _postCommentBloc.postCommentsPagination.setPreviousPostId(widget.postId);

    // Fetch post only if not provided
    if (widget.post == null) {
      _postBloc.add(PostEvent.getPost(widget.postId));
    }
  }

  @override
  void dispose() {
    _commentFocusNode.dispose();
    if (widget.postBloc == null) {
      _postBloc.close();
      _postCommentBloc.close();
    }

    super.dispose();
  }

  void _updateLocalCommentCount(int delta) {
    final currentPost = _currentPost ?? widget.post ?? _postBloc.state.post;
    if (currentPost == null) return;
    final updatedCount = math.max(0, currentPost.commentCount + delta);
    if (updatedCount == currentPost.commentCount) return;
    setState(() {
      _currentPost = currentPost.copyWith(commentCount: updatedCount);
    });
    _postBloc.updatePostInPaginatedLists(
      postId: currentPost.id,
      updateFn: (post) => post.copyWith(
        commentCount: math.max(0, post.commentCount + delta),
      ),
    );
  }

  Future<void> _handleCommentSubmit() async {
    final userId = context.read<ProfileBloc>().state.profile?.id;
    if (userId == null) return;
    if (_commentController.text.trim().isEmpty) return;

    _postCommentBloc.add(
      PostCommentEvent.createComment(
        data: HashMap.from({
          'post_id': widget.postId,
          'comment': _commentController.text.trim(),
          'user_id': userId,
        }),
        onSuccess: () {
          _updateLocalCommentCount(1);
        },
        onFailure: () {
          // Error handling is done in BlocListener
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userId = context.read<ProfileBloc>().state.profile?.id;
    return BlocProvider.value(
      value: _postBloc,
      child: GestureDetector(
        onTap: _commentFocusNode.unfocus,
        child: Material(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: SafeArea(
            top: false,
            // maintainBottomViewPadding: true,
            child: Scaffold(
              appBar: CupertinoNavigationBar(
                middle: const Text('Post details'),
                previousPageTitle: 'Back',
                backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
              ),
              body: BlocConsumer<PostBloc, PostState>(
                listenWhen: (previous, current) =>
                    widget.post == null && previous.post != current.post,
                listener: (context, state) {
                  if (widget.post == null && state.post != null) {
                    setState(() {
                      _currentPost = state.post;
                    });
                  }
                },
                buildWhen: (previous, current) =>
                    previous.post != current.post ||
                    previous.status != current.status,
                builder: (context, state) {
                  // Use widget.post if available, otherwise use state.post
                  final currentPost = _currentPost ?? state.post;

                  // Show loading only if we don't have a post yet
                  if (currentPost == null &&
                      state.status == CommonStateStatus.loading) {
                    return const Center(child: AppLoadingIndicator());
                  }

                  // Show error if failed and no post available
                  if (currentPost == null &&
                      state.status == CommonStateStatus.failure) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Post not found'),
                          const SizedBox(height: 16),
                          CupertinoButton(
                            onPressed: () =>
                                _postBloc.add(PostEvent.getPost(widget.postId)),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  // Show post if available
                  if (currentPost != null) {
                    return _buildPostContent(currentPost, theme, userId);
                  }

                  return const Center(child: Text('Post not found'));
                },
              ),

              bottomSheet: BlocListener<PostCommentBloc, PostCommentState>(
                bloc: _postCommentBloc,
                listener: (context, state) {
                  if (state.status == CommonStateStatus.success) {
                    _commentController.clear();
                    _commentFocusNode.unfocus();
                  } else if (state.status == CommonStateStatus.failure) {
                    AppSnackBar.showFailureSnackBar(
                      context,
                      state.failureMessage ?? 'Unknown error occured',
                    );
                  }
                },
                child: BlocBuilder<PostCommentBloc, PostCommentState>(
                  bloc: _postCommentBloc,
                  builder: (context, state) {
                    return CommentInputWidget(
                      controller: _commentController,
                      focusNode: _commentFocusNode,
                      onSubmit: _handleCommentSubmit,
                      isLoading: state.status == CommonStateStatus.loading,
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPostContent(
    PostModel currentPost,
    ThemeData theme,
    String? userId,
  ) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: 10.toSizedBoxVertical,
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: PostContentWidget(
              post: currentPost,
              onReact: () => _postBloc.add(
                PostEvent.reactToPost(currentPost.id),
              ),
              onUnreact: () => _postBloc.add(
                PostEvent.unreactToPost(currentPost.id),
              ),
              onCommented: () => _postBloc.add(
                PostEvent.updateCommentCount(currentPost.id),
              ),
              onShared: () async {
                _postBloc.add(PostEvent.sharePost(currentPost.id));
                await DeepLinkService.createPostLink(currentPost);
              },
              onViewed: () => _postBloc.add(PostEvent.viewPost(currentPost.id)),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              10.toSizedBoxVertical,
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: AppText(
                  text: 'Comments',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              // 10.toSizedBoxVertical,
              Divider(
                color: theme.dividerColor,
                thickness: .4,
              ),
            ],
          ),
        ),
        _buildCommentsList(theme, widget.postId, userId),
        SliverToBoxAdapter(
          child: 50.toSizedBoxVertical,
        ),
      ],
    );
  }

  Widget _buildCommentsList(ThemeData theme, String postId, String? userId) {
    return PagingListener(
      controller: _postCommentBloc.postCommentsPagination.pagingController,
      builder: (context, pagingState, fetchNextPage) => PagedSliverList(
        state: pagingState,
        fetchNextPage: fetchNextPage,
        builderDelegate: PagedChildBuilderDelegate<PostCommentModel>(
          itemBuilder: (context, item, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: CommentContentWidget(
                postCommentModel: item,
                onReact: () {
                  if (userId == null) return;
                  _postCommentBloc.add(
                    PostCommentEvent.reactToComment(
                      HashMap.from({
                        'comment_id': item.id,
                        'user_id': userId,
                        'post_id': postId,
                      }),
                    ),
                  );
                },
                onUnReact: () {
                  _postCommentBloc.add(
                    PostCommentEvent.unreactToComment(item.id),
                  );
                },
                onDelete: () {
                  _postCommentBloc.add(
                    PostCommentEvent.deleteComment(
                      item.id,
                      onSuccess: () {
                        _updateLocalCommentCount(-1);
                      },
                      onFailure: () {
                        // Error handling is done in BlocListener
                      },
                    ),
                  );
                },
              ),
            );
          },
          firstPageErrorIndicatorBuilder: (context) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Failed to load comments',
                ),
                const SizedBox(height: 16),
                CupertinoButton(
                  onPressed: fetchNextPage,
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
          newPageErrorIndicatorBuilder: (context) => Center(
            child: CupertinoButton(
              onPressed: fetchNextPage,
              child: const Text('Retry'),
            ),
          ),
          noItemsFoundIndicatorBuilder: (context) => const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Text('No comments yet'),
            ),
          ),
          firstPageProgressIndicatorBuilder: (context) => const Center(
            child: AppLoadingIndicator(),
          ),
          newPageProgressIndicatorBuilder: (context) => const Center(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: AppLoadingIndicator(),
            ),
          ),
        ),
      ),
    );
  }
}
