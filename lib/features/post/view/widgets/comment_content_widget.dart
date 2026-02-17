import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:like_button/like_button.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/utils/text_formater.dart';
import 'package:naija_impact/features/post/model/post_comment_model.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';

class CommentContentWidget extends StatelessWidget {
  const CommentContentWidget({
    required this.postCommentModel,
    this.onReact,
    this.onUnReact,
    this.onDelete,
    super.key,
  });
  final VoidCallback? onReact;
  final VoidCallback? onUnReact;
  final VoidCallback? onDelete;
  final PostCommentModel postCommentModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        spacing: 10,
        crossAxisAlignment: .start,
        children: [
          CircleAvatar(
            radius: 20,

            backgroundImage: postCommentModel.userProfileImageUrl != null
                ? CachedNetworkImageProvider(
                    postCommentModel.userProfileImageUrl!,
                  )
                : null,
            child: postCommentModel.userProfileImageUrl == null
                ? Text(
                    postCommentModel.userUsername
                            ?.substring(0, 1)
                            .toUpperCase() ??
                        'U',
                  )
                : null,
          ),
          Flexible(
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: theme.colorScheme.surfaceContainer,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    minHeight: 49,
                  ),
                  child: Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            text:
                                '${(postCommentModel.userFullname ?? '').toTitleCase()} . ${postCommentModel.createdAt.timeAgo()}',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          _buildMoreButton(context),
                        ],
                      ),
                      3.toSizedBoxVertical,
                      TextFormatter.buildFormattedText(
                        context,
                        postCommentModel.comment,
                        textStyle: TextStyle(
                          fontSize: 14,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
                5.toSizedBoxVertical,
                Row(
                  children: [
                    LikeButton(
                      size: 20,
                      likeCount: postCommentModel.reactionCount,
                      likeCountAnimationType: LikeCountAnimationType.all,
                      likeBuilder: (isLiked) => Icon(
                        isLiked
                            ? CupertinoIcons.heart_fill
                            : CupertinoIcons.heart,
                        size: 20,
                        color: isLiked ? Colors.red : Colors.grey,
                      ),

                      countBuilder: (likeCount, isLiked, text) {
                        // Use likeCount parameter from LikeButton, not widget.post.likeCount
                        // This allows LikeButton to manage count updates internally
                        // if (likeCount == null || likeCount == 0) {
                        //   return const SizedBox.shrink();
                        // }
                        return Text(
                          text,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: CupertinoColors.systemGrey,
                          ),
                        );
                      },
                      likeCountPadding: const EdgeInsets.only(left: 4),
                      isLiked: postCommentModel.authUserHasReacted,
                      onTap: (isLiked) async {
                        if (!isLiked) {
                          // User wants to like the post
                          onReact?.call();
                          return true; // Return new state (liked)
                        } else {
                          // User wants to unlike the post
                          onUnReact?.call();
                          return false; // Return new state (not liked)
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoreButton(BuildContext context) {
    final theme = Theme.of(context);
    final authUserProfile = context.watch<ProfileBloc>().state.profile;

    // Only show more button if user is the comment creator
    if (authUserProfile?.id != postCommentModel.userId) {
      return const SizedBox.shrink();
    }

    return CupertinoButton(
      onPressed: () {
        showCupertinoModalPopup<void>(
          context: context,
          builder: (context) {
            return CupertinoActionSheet(
              actions: [
                CupertinoActionSheetAction(
                  onPressed: () {
                    Navigator.of(context).pop();
                    onDelete?.call();
                  },
                  child: AppText(
                    text: 'Delete',
                    fontSize: 17,
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
              cancelButton: CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: AppText(
                  text: 'Close',
                  fontSize: 17,
                  color: theme.primaryColor,
                ),
              ),
            );
          },
        );
      },
      padding: EdgeInsets.zero,
      minSize: 0,
      child: Icon(
        Icons.more_horiz,
        size: 24,
        color: Theme.of(context).colorScheme.onSurface,
      ),
    );
  }
}
