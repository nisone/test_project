import 'package:auto_route/annotations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/profile/view/widgets/follow_unfollow_widget.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';

@RoutePage()
class FollowUnFollowPage extends StatefulWidget {
  const FollowUnFollowPage({
    required this.count,
    required this.isFollowing,
    required this.userId,
    required this.profileBloc,
    super.key,
  });
  final bool isFollowing;
  final String userId;
  final ProfileBloc profileBloc;
  final int count;

  @override
  State<FollowUnFollowPage> createState() => _FollowUnFollowPageState();
}

class _FollowUnFollowPageState extends State<FollowUnFollowPage> {
  @override
  void initState() {
    widget.isFollowing
        ? widget.profileBloc.followingProfilesPagination.userId = widget.userId
        : widget.profileBloc.followedProfilesPagination.userId = widget.userId;
    widget.isFollowing
        ? widget.profileBloc.followingProfilesPagination.refresh()
        : widget.profileBloc.followedProfilesPagination.refresh();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: CupertinoNavigationBar(
        middle: Text(
          '${widget.count} ${widget.isFollowing ? 'Followings' : 'Followers'}',
        ),
        previousPageTitle: 'Back',
        backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
      ),
      body: PagingListener(
        controller: widget.isFollowing
            ? widget.profileBloc.followingProfilesPagination.pagingController
            : widget.profileBloc.followedProfilesPagination.pagingController,
        builder: (context, state, fetchNextPage) {
          return PagedListView(
            state: state,
            fetchNextPage: fetchNextPage,
            builderDelegate: PagedChildBuilderDelegate<ProfileModel>(
              itemBuilder: (context, item, index) {
                return FollowUnfollowWidget(
                  theme: theme,
                  profile: item,
                  onFollow: () {
                    widget.profileBloc.add(ProfileEvent.followUser(item.id));
                  },
                  onUnfollow: () {
                    widget.profileBloc.add(ProfileEvent.unfollowUser(item.id));
                  },
                  onMessage: () {},
                );
              },
              noItemsFoundIndicatorBuilder: (context) => const Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 32),
                  child: Text('No records found'),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
