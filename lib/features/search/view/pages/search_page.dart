import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/core/core.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/custom_sliding_segmented_control.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/post/view/widgets/post_content_widget.dart';
import 'package:naija_impact/features/post/view_model/post_bloc/post_bloc.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/view_model/course_bloc/course_bloc.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/profile/view/widgets/follow_unfollow_widget.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/r.dart';

@RoutePage()
class SearchPage extends StatefulWidget {
  const SearchPage({required this.query, required this.initialTab, super.key});
  final String query;
  final int initialTab;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _labels = ['People', 'Posts', 'Courses'];
  int _selectedIndex = 0;
  late final PostBloc _postBloc;
  late final ProfileBloc _profileBloc;
  late final CourseBloc _courseBloc;

  @override
  void initState() {
    _searchController.text = widget.query;
    _selectedIndex = widget.initialTab;
    _postBloc = getIt<PostBloc>();
    _profileBloc = getIt<ProfileBloc>();
    _courseBloc = getIt<CourseBloc>();
    _postBloc.feedPostsPagination.setSearchQuery(widget.query);
    _profileBloc.profilesByNamePagination.setSearchQuery(widget.query);
    _courseBloc.coursesByNamePagination.setSearchQuery(widget.query);
    super.initState();
  }

  @override
  void dispose() {
    _postBloc.close();
    _profileBloc.close();
    _courseBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
        middle: const Text('Search'),
        previousPageTitle: 'Back',
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Flexible(
                  child: CupertinoSearchTextField(
                    controller: _searchController,
                    placeholder: 'Search',
                    enabled: false,
                  ),
                ),
                TextButton(onPressed: () {}, child: const Text('Cancel')),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          5.toSizedBoxVertical,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomSlidingSegmentedControl(
              labels: _labels,
              height: 36,
              activeColor: theme.colorScheme.surface,
              inactiveTextColor: theme.colorScheme.onSurface,
              activeTextColor: theme.colorScheme.primary,
              backgroundColor: theme.colorScheme.surfaceContainer,
              selectedIndex: _selectedIndex,
              onChange: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
          5.toSizedBoxVertical,
          Expanded(
            child: _buildTabContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedIndex) {
      case 0:
        return FilteredPeopleResultTab(profileBloc: _profileBloc);
      case 1:
        return FilteredPostResultTab(postBloc: _postBloc);
      case 2:
        return FilteredCoursesResultTab(courseBloc: _courseBloc);
      default:
        return const SizedBox.shrink();
    }
  }
}

class FilteredPeopleResultTab extends StatelessWidget {
  const FilteredPeopleResultTab({required this.profileBloc, super.key});
  final ProfileBloc profileBloc;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PagingListener(
      controller: profileBloc.profilesByNamePagination.pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedListView<int, ProfileModel>(
          state: state,
          fetchNextPage: fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<ProfileModel>(
            itemBuilder: (context, item, index) {
              return FollowUnfollowWidget(
                theme: theme,
                profile: item,
                onFollow: () => profileBloc.add(
                  ProfileEvent.followUser(item.id),
                ),
                onUnfollow: () => profileBloc.add(
                  ProfileEvent.unfollowUser(item.id),
                ),
                onMessage: () {
                  // TODO: Navigate to chat
                },
              );
            },
          ),
        );
      },
    );
  }
}

class FilteredPostResultTab extends StatelessWidget {
  const FilteredPostResultTab({required this.postBloc, super.key});
  final PostBloc postBloc;

  @override
  Widget build(BuildContext context) {
    return PagingListener(
      controller: postBloc.feedPostsPagination.pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedListView<int, PostModel>(
          state: state,
          fetchNextPage: fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<PostModel>(
            itemBuilder: (context, item, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 16,
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    context.router.push(
                      PostDetailsRoute(
                        postId: item.id,
                        post: item,
                        postBloc: postBloc,
                      ),
                    );
                  },
                  child: PostContentWidget(
                    post: item,
                    onDelete: () => postBloc.add(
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
                    onReport: () => postBloc.add(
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
                      postBloc.add(PostEvent.viewPost(item.id));
                    },
                    onReact: () {
                      postBloc.add(PostEvent.reactToPost(item.id));
                    },
                    onUnreact: () {
                      postBloc.add(PostEvent.unreactToPost(item.id));
                    },
                    onCommented: () {
                      postBloc.add(
                        PostEvent.updateCommentCount(item.id),
                      );
                    },
                    onShared: () {
                      postBloc.add(PostEvent.sharePost(item.id));
                    },
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class FilteredCoursesResultTab extends StatelessWidget {
  const FilteredCoursesResultTab({required this.courseBloc, super.key});
  final CourseBloc courseBloc;

  @override
  Widget build(BuildContext context) {
    return PagingListener(
      controller: courseBloc.coursesByNamePagination.pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedListView<int, LmsCourseModel>(
          state: state,
          fetchNextPage: fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<LmsCourseModel>(
            itemBuilder: (context, item, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 16,
                ),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Theme.of(context).dividerColor,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: .start,
                    children: [
                      CircleAvatar(
                        backgroundImage: item.userImageUrl != null
                            ? CachedNetworkImageProvider(
                                item.userImageUrl!,
                              )
                            : null,
                      ),
                      // ClipRRect(
                      //   borderRadius: BorderRadius.circular(8),
                      //   child: item.userImageUrl != null
                      //       ?Cach(
                      //           item.coverImageUrl!,
                      //           width: 60,
                      //           height: 60,
                      //           fit: BoxFit.cover,
                      //         )
                      //       : Container(
                      //           width: 60,
                      //           height: 60,
                      //           color: Theme.of(
                      //             context,
                      //           ).colorScheme.surfaceContainerHighest,
                      //           child: const Icon(CupertinoIcons.book),
                      //         ),
                      // ),
                      12.toSizedBoxHorizontal,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (item.userFullname != null) ...[
                              4.toSizedBoxVertical,
                              Text(
                                'By ${item.userFullname!}',
                                style: const TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                            4.toSizedBoxVertical,
                            Row(
                              spacing: 2,
                              children: [
                                const Icon(
                                  CupertinoIcons.person_2_fill,
                                  size: 16,
                                ),
                                Text(
                                  '${item.enrollmentCount} enrolled',
                                ),
                              ],
                            ),
                            4.toSizedBoxVertical,
                            CupertinoButton.filled(
                              sizeStyle: CupertinoButtonSize.small,
                              onPressed: null,
                              child: Text(
                                item.isFree
                                    ? 'Free'
                                    : '₦${item.amount.toStringAsFixed(0)}',
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary,
                                ),
                              ),
                            ),
                            5.toSizedBoxVertical,
                            Row(
                              spacing: 16,
                              children: [
                                CupertinoButton.filled(
                                  sizeStyle: CupertinoButtonSize.small,
                                  onPressed: () {},
                                  child: const Text(
                                    'Enroll now',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                CupertinoButton.filled(
                                  sizeStyle: CupertinoButtonSize.small,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.surfaceContainer,
                                  onPressed: () {
                                    context.router.push(
                                      CourseDetailsRoute(courseId: item.id),
                                    );
                                  },
                                  child: Text(
                                    'Preview',
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
