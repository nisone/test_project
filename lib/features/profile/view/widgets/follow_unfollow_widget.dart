import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';

class FollowUnfollowWidget extends StatelessWidget {
  const FollowUnfollowWidget({
    super.key,
    required this.theme,
    required this.profile,
    required this.onFollow,
    required this.onUnfollow,
    required this.onMessage,
  });

  final ThemeData theme;
  final ProfileModel profile;
  final VoidCallback onFollow;
  final VoidCallback onUnfollow;
  final VoidCallback onMessage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: theme.dividerColor,
          ),
        ),
        child: Row(
          crossAxisAlignment: .start,
          spacing: 5,
          children: [
            GestureDetector(
              onTap: () {
                context.router.push(ProfileRoute(userNameOrUserId: profile.id));
              },
              child: CircleAvatar(
                radius: 20,
                backgroundImage: profile.profileImageUrl != null
                    ? CachedNetworkImageProvider(
                        profile.profileImageUrl!,
                      )
                    : null,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  text: profile.fullname,
                  fontSize: 16,
                ),
                AppText(
                  text: profile.profession ?? '',
                  fontSize: 12,
                ),

                Visibility(
                  visible: profile.id != authProfileNotifier.value?.id,
                  child: Column(
                    children: [
                      10.toSizedBoxVertical,
                      Row(
                        spacing: 16,
                        children: [
                          CupertinoButton.filled(
                            sizeStyle: CupertinoButtonSize.small,
                            color: theme.primaryColor,
                            child: AppText(
                              text: profile.authUserIsFollowing
                                  ? 'Unfollow'
                                  : 'Follow',
                              color: Colors.white,
                            ),
                            onPressed: () {
                              profile.authUserIsFollowing
                                  ? onUnfollow()
                                  : onFollow();
                            },
                          ),
                          CupertinoButton.filled(
                            sizeStyle: CupertinoButtonSize.small,
                            color: theme.colorScheme.surfaceContainerHigh,
                            onPressed: onMessage,
                            child: AppText(
                              text: 'Message',
                              color: theme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
