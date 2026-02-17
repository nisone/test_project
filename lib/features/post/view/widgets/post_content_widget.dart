import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:like_button/like_button.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/media_widget.dart';
import 'package:naija_impact/core/utils/text_formater.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';

class PostContentWidget extends StatefulWidget {
  final PostModel post;
  final VoidCallback? onReact;
  final VoidCallback? onUnreact;
  final VoidCallback? onCommented;
  final VoidCallback? onShared;
  final VoidCallback? onViewed;
  final VoidCallback? onDelete;
  final VoidCallback? onReport;

  const PostContentWidget({
    super.key,
    required this.post,
    this.onReact,
    this.onUnreact,
    this.onCommented,
    this.onShared,
    this.onViewed,
    this.onDelete,
    this.onReport,
  });

  @override
  State<PostContentWidget> createState() => _PostContentWidgetState();
}

class _PostContentWidgetState extends State<PostContentWidget> {
  @override
  void initState() {
    if (!widget.post.authUserHasViewed) {
      widget.onViewed?.call();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authUserProfile = context.watch<ProfileBloc>().state.profile;
    final l10n = context.l10n;
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: theme.dividerColor,
          width: 0.5,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          8.toSizedBoxVertical,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    context.router.push(
                      ProfileRoute(userNameOrUserId: widget.post.username!),
                    );
                  },
                  child: CircleAvatar(
                    radius: 20,
                    backgroundImage: widget.post.userProfileImageUrl != null
                        ? CachedNetworkImageProvider(
                            widget.post.userProfileImageUrl!,
                          )
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.post.userFullname!,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        widget.post.userProfession ?? '',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                CupertinoButton(
                  onPressed: () {
                    showCupertinoModalPopup(
                      context: context,
                      builder: (popupContext) {
                        return CupertinoActionSheet(
                          actions: [
                            Visibility(
                              visible:
                                  authUserProfile!.id == widget.post.userId,
                              child: CupertinoActionSheetAction(
                                onPressed: () {
                                  context.router.push(
                                    CreatePostRoute(post: widget.post),
                                  );
                                  Navigator.pop(popupContext);
                                },
                                child: const AppText(
                                  text: 'Edit',
                                  fontSize: 17,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                            CupertinoActionSheetAction(
                              onPressed: widget.onShared ?? () {},
                              child: const AppText(
                                text: 'Share',
                                fontSize: 17,
                                color: Colors.blue,
                              ),
                            ),
                            Visibility(
                              visible: authUserProfile.id != widget.post.userId,
                              child: CupertinoActionSheetAction(
                                onPressed: widget.onReport ?? () {},
                                child: const AppText(
                                  text: 'Report',
                                  fontSize: 17,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                            Visibility(
                              visible: authUserProfile.id == widget.post.userId,
                              child: CupertinoActionSheetAction(
                                onPressed: widget.onDelete ?? () {},
                                child: AppText(
                                  text: 'Delete',
                                  fontSize: 17,
                                  color: theme.colorScheme.error,
                                ),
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
                  sizeStyle: CupertinoButtonSize.small,
                  child: Icon(
                    Icons.more_horiz,
                    color: theme.iconTheme.color,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Post Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: TextFormatter.buildFormattedText(
              context,
              widget.post.content,
            ),
          ),
          if (widget.post.medias.isNotEmpty)
            MediaViewWidget(postMedias: widget.post.medias)
          else
            const SizedBox.shrink(),
          const SizedBox(height: 10),

          // Interaction Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                LikeButton(
                  size: 20,
                  likeCount: widget.post.reactionCount,
                  likeCountAnimationType: LikeCountAnimationType.all,
                  likeBuilder: (isLiked) => Icon(
                    isLiked ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
                    size: 20,
                    color: isLiked ? Colors.red : Colors.grey,
                  ),

                  countBuilder: (likeCount, isLiked, text) {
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
                  isLiked: widget.post.authUserHasReacted,
                  onTap: (isLiked) async {
                    if (!isLiked) {
                      // User wants to like the post
                      widget.onReact?.call();
                      return true; // Return new state (liked)
                    } else {
                      // User wants to unlike the post
                      widget.onUnreact?.call();
                      return false; // Return new state (not liked)
                    }
                  },
                ),
                const SizedBox(width: 24),
                _buildInteraction(
                  context,
                  CupertinoIcons.chat_bubble,
                  widget.post.commentCount.toString(),
                ),
                const SizedBox(width: 24),
                GestureDetector(
                  onTap: widget.onShared,
                  child: const Icon(
                    NaijaImpactIcons.share,
                    size: 18,
                    color: Colors.grey,
                  ),
                ),

                const Spacer(),
                Text(
                  l10n.postViews(widget.post.viewsCount),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withValues(
                      alpha: .5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          8.toSizedBoxVertical,
        ],
      ),
    );
  }

  Widget _buildInteraction(
    BuildContext context,
    IconData icon,
    String count, {
    Color? color,
  }) {
    final theme = Theme.of(context);
    final iconColor = color ?? Colors.grey;
    return Row(
      children: [
        Icon(icon, size: 20, color: iconColor),
        const SizedBox(width: 4),
        Text(
          count,
          style: theme.textTheme.bodySmall?.copyWith(
            color: iconColor,
          ),
        ),
      ],
    );
  }
}
