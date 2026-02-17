import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/post/view/widgets/post_content_widget.dart';
import 'package:naija_impact/features/post/view_model/comment_bloc/post_comment_bloc.dart';
import 'package:naija_impact/features/post/view_model/post_bloc/post_bloc.dart';

class UserPostListWidget extends StatefulWidget {
  const UserPostListWidget({required this.userId, super.key});
  final String userId;

  @override
  State<UserPostListWidget> createState() => _UserPostListWidgetState();
}

class _UserPostListWidgetState extends State<UserPostListWidget> {
  late final PostBloc _postBloc;
  late final PostCommentBloc _postCommentBloc;
  @override
  void initState() {
    super.initState();
    _postBloc = getIt<PostBloc>();
    _postCommentBloc = getIt<PostCommentBloc>();
    _postBloc.userPostsPagination.userId = widget.userId;
  }

  @override
  void dispose() {
    _postBloc.close();
    _postCommentBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PagingListener(
      controller: _postBloc.userPostsPagination.pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedSliverList(
          state: state,
          fetchNextPage: fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<PostModel>(
            itemBuilder: (context, item, index) {
              return Padding(
                padding: const EdgeInsets.only(
                  bottom: 8,
                  left: 16,
                  right: 16,
                  top: 8,
                ),
                child: GestureDetector(
                  onTap: () {
                    context.router.push(
                      PostDetailsRoute(
                        postId: item.id,
                        post: item,
                        postBloc: _postBloc,
                        postCommentBloc: _postCommentBloc,
                      ),
                    );
                  },
                  child: PostContentWidget(
                    post: item,
                    onDelete: () => _postBloc.add(
                      PostEvent.deletePost(
                        item.id,
                        onFailure: () {
                          AppSnackBar.showFailureSnackBar(
                            context,
                            'Unknown error occured, can not delete post',
                          );
                        },
                        onSuccess: () {
                          Navigator.of(context).pop();
                          AppSnackBar.showSuccessSnackBar(
                            context,
                            'Post deleted',
                          );
                        },
                      ),
                    ),
                    onReport: () => _postBloc.add(
                      PostEvent.reportPost(
                        item.id,
                        authProfileNotifier.value!.id,
                        onSuccess: () {
                          Navigator.of(context).pop();
                          AppSnackBar.showSuccessSnackBar(
                            context,
                            'Reported',
                          );
                        },
                      ),
                    ),
                    onViewed: () {
                      _postBloc.add(PostEvent.viewPost(item.id));
                    },
                    onReact: () {
                      _postBloc.add(PostEvent.reactToPost(item.id));
                    },
                    onUnreact: () {
                      _postBloc.add(PostEvent.unreactToPost(item.id));
                    },
                    onCommented: () {
                      _postBloc.add(
                        PostEvent.updateCommentCount(item.id),
                      );
                    },
                    onShared: () {
                      _postBloc.add(PostEvent.sharePost(item.id));
                    },
                  ),
                ),
              );
            },
            noItemsFoundIndicatorBuilder: (context) => const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 32),
                child: Text('No posts found'),
              ),
            ),
          ),
        );
      },
    );
  }
}
