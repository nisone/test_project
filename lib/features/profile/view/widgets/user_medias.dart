import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/features/post/model/post_media_model.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';

class UserPostMediasTab extends StatefulWidget {
  const UserPostMediasTab({super.key, required this.userId});
  final String userId;

  @override
  State<UserPostMediasTab> createState() => _UserPostMediasTabState();
}

class _UserPostMediasTabState extends State<UserPostMediasTab> {
  late final ProfileBloc _profileBloc;
  @override
  void initState() {
    _profileBloc = getIt<ProfileBloc>();
    _profileBloc.userPostMediaPagination.userId = widget.userId;
    super.initState();
  }

  @override
  void dispose() {
    _profileBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PagingListener(
      controller: _profileBloc.userPostMediaPagination.pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedSliverGrid(
          state: state,
          fetchNextPage: fetchNextPage,
          builderDelegate: PagedChildBuilderDelegate<PostMediaModel>(
            itemBuilder: (context, item, index) {
              return Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: CachedNetworkImageProvider(
                      item.mediaType == 'image'
                          ? item.mediaUrl!
                          : item.thumbnailUrl!,
                    ),
                  ),
                ),
                child: Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      item.mediaType == 'image'
                          ? CupertinoIcons.camera
                          : CupertinoIcons.video_camera,
                      size: item.mediaType == 'image' ? 20 : 25,
                    ),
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
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 1,
            mainAxisSpacing: 1,
          ),
        );
      },
    );
  }
}
