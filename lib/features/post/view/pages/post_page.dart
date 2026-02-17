import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/services/deep_linking_service.dart';
import 'package:naija_impact/core/ui_component/exception_components.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/foreground_task/models/foreground_task_status.dart';
import 'package:naija_impact/features/foreground_task/widgets/foreground_task_banner.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/post/view/widgets/post_content_widget.dart';
import 'package:naija_impact/features/post/view_model/comment_bloc/post_comment_bloc.dart';
import 'package:naija_impact/features/post/view_model/post_bloc/post_bloc.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/features/search/view/pages/custom_search_delegate.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/r.dart';

@RoutePage()
class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  late final PostBloc _postBloc;
  late final PostCommentBloc _postCommentBloc;
  @override
  void initState() {
    _postBloc = getIt<PostBloc>();
    _postCommentBloc = getIt<PostCommentBloc>();
    super.initState();
  }

  @override
  void dispose() {
    _postBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authUserProfile = context.watch<ProfileBloc>().state.profile;
    final theme = Theme.of(context);
    final cupertinoTheme = CupertinoTheme.of(context);
    final l10n = context.l10n;

    return Scaffold(
      body: RefreshIndicator.adaptive(
        onRefresh: () async {
          _postBloc.feedPostsPagination.pagingController.refresh();
        },
        child: CustomScrollView(
          slivers: [
            CupertinoSliverNavigationBar(
              heroTag: 'post_nav_bar',
              backgroundColor: cupertinoTheme.barBackgroundColor,
              largeTitle: Text(l10n.appName),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 20,
                children: [
                  InkWell(
                    onTap: () => context.router.push(const NotificationRoute()),
                    child: SvgPicture.asset(
                      AssetIcons.notification,
                      height: 22,
                      width: 22,
                      colorFilter: ColorFilter.mode(
                        theme.colorScheme.onSurface,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => showSearch(
                      context: context,
                      delegate: CustomSearchDelegate(),
                    ),
                    child: SvgPicture.asset(
                      AssetIcons.search,
                      height: 24,
                      width: 24,
                      colorFilter: ColorFilter.mode(
                        theme.colorScheme.onSurface,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
              leading: GestureDetector(
                onTap: () => context.router.push(const MenuRoute()),
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: theme.primaryColor,
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: CircleAvatar(
                      radius: 12,
                      backgroundImage: CachedNetworkImageProvider(
                        authUserProfile?.profileImageUrl ?? '',
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: ForegroundTaskBanner(type: BannerType.post),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 10),
            ),
            PagingListener(
              controller: _postBloc.feedPostsPagination.pagingController,
              builder: (context, state, fetchNextPage) {
                return PagedSliverList<int, PostModel>(
                  state: state,
                  fetchNextPage: fetchNextPage,

                  builderDelegate: PagedChildBuilderDelegate<PostModel>(
                    newPageErrorIndicatorBuilder: (context) {
                      return AppErrorWidget(
                        onRefresh: () {
                          fetchNextPage();
                        },
                      );
                    },
                    newPageProgressIndicatorBuilder: (context) {
                      return const Center(
                        child: AppLoadingIndicator(),
                      );
                    },
                    itemBuilder: (context, item, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 5,
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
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
                                authUserProfile!.id,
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
                            onShared: () async {
                              _postBloc.add(PostEvent.sharePost(item.id));
                              await DeepLinkService.createPostLink(item);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'post_fab',
        backgroundColor: theme.colorScheme.surfaceContainer,
        foregroundColor: theme.colorScheme.onSurface,
        shape: const CircleBorder(),
        onPressed: () => context.router.push(CreatePostRoute()),
        child: Icon(
          Icons.add_circle,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}
