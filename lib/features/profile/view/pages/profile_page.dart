import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/core.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/services/deep_linking_service.dart';
import 'package:naija_impact/core/ui_component/exception_components.dart';
import 'package:naija_impact/core/ui_component/image_preview.dart';
import 'package:naija_impact/features/post/view_model/post_bloc/post_bloc.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/profile/view/widgets/user_medias.dart';
import 'package:naija_impact/features/profile/view/widgets/user_post_tabview.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';
import 'package:naija_impact/r.dart';

@Preview(group: 'profile', name: 'profile-page')
Widget showPreview() {
  return const ProfilePage(userNameOrUserId: 'endie');
}

@RoutePage()
class ProfilePage extends StatefulWidget {
  const ProfilePage({required this.userNameOrUserId, super.key});
  final String userNameOrUserId;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late final ProfileBloc _profileBloc;
  late final TabController _tabController;
  late final PostBloc _postBloc;
  late final bool _isOwnProfile;
  late final bool _isUuid;

  static final _uuidRegex = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  @override
  void initState() {
    super.initState();
    _isUuid = _uuidRegex.hasMatch(widget.userNameOrUserId);
    _isOwnProfile =
        widget.userNameOrUserId == authProfileNotifier.value?.id ||
        widget.userNameOrUserId == authProfileNotifier.value?.username;

    _tabController = TabController(length: 4, vsync: this);
    _profileBloc = _isOwnProfile
        ? context.read<ProfileBloc>()
        : getIt<ProfileBloc>();
    _postBloc = getIt<PostBloc>();

    if (_isUuid) {
      _profileBloc.add(
        ProfileEvent.getProfile(widget.userNameOrUserId),
      );
    } else {
      _profileBloc.add(
        ProfileEvent.getProfileByUserName(widget.userNameOrUserId),
      );
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    if (!_isOwnProfile) {
      _profileBloc.close();
    }
    _postBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = context.l10n;

    return BlocBuilder<ProfileBloc, ProfileState>(
      bloc: _profileBloc,
      builder: (context, state) {
        final profile = state.profile;
        final status = state.status;
        return Scaffold(
          appBar: CupertinoNavigationBar(
            previousPageTitle: l10n.backButtonLabel,
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            middle: Text(
              'Profile',
              style:
                  theme.textTheme.headlineSmall?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ) ??
                  TextStyle(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          body: (status == CommonStateStatus.loading || profile == null)
              ? const Center(child: CircularProgressIndicator())
              : status == CommonStateStatus.failure
              ? const Center(child: AppErrorWidget())
              : NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) {
                    return [
                      SliverToBoxAdapter(
                        child: Column(
                          children: [
                            5.toSizedBoxVertical,
                            _buildProfileHeader(context, profile),
                            5.toSizedBoxVertical,
                            Visibility(
                              visible: profile.bio != null,
                              child: _bioWidget(
                                colorScheme,
                                theme,
                                profile.bio ?? '',
                              ),
                            ),
                            5.toSizedBoxVertical,
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              child: Row(
                                children: [
                                  if (_isOwnProfile)
                                    _buildActionButton(
                                      context,
                                      label: 'Edit Profile',
                                      icon: const Icon(
                                        CupertinoIcons.square_pencil_fill,
                                        size: 20,
                                        color: Colors.white,
                                      ),
                                      onTap: () async {
                                        await context.router.push(
                                          EditProfileRoute(
                                            profileModel: profile,
                                          ),
                                        );
                                      },
                                      isPrimary: true,
                                    )
                                  else
                                    _buildActionButton(
                                      context,
                                      label: profile.authUserIsFollowing
                                          ? 'Unfollow'
                                          : 'Follow',
                                      onTap: () {
                                        if (profile.authUserIsFollowing) {
                                          _profileBloc.add(
                                            ProfileEvent.unfollowUser(
                                              profile.id,
                                            ),
                                          );
                                        } else {
                                          _profileBloc.add(
                                            ProfileEvent.followUser(profile.id),
                                          );
                                        }
                                      },
                                      isPrimary: true,
                                    ),
                                  const SizedBox(width: 8),
                                  _buildActionButton(
                                    context,
                                    label: 'Share',
                                    icon: Icon(
                                      NaijaImpactIcons.share,
                                      size: 17,
                                      color: theme.primaryColor,
                                    ),
                                    onTap: () async {
                                      await DeepLinkService.createProfileLink(
                                        profile,
                                      );
                                    },
                                  ),
                                  if (!_isOwnProfile) ...[
                                    const SizedBox(width: 8),
                                    _buildActionButton(
                                      context,
                                      label: 'Chat',
                                      icon: SvgPicture.asset(
                                        AssetIcons.chat31,
                                        height: 17,
                                      ),
                                      onTap: () {
                                        context.router.push(
                                          MessageRoute(
                                            userName: profile.username,
                                            imageUrl: profile.profileImageUrl!,
                                            userId: profile.id,
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const SizedBox(height: 15),
                            _buildUserStats(context, profile),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: _SliverAppBarDelegate(
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainer,
                            ),
                            child: TabBar(
                              controller: _tabController,
                              dividerColor: Colors.transparent,
                              indicatorSize: TabBarIndicatorSize.label,
                              tabAlignment: TabAlignment.center,
                              isScrollable: true,
                              labelColor: theme.primaryColor,
                              unselectedLabelColor: CupertinoColors.systemGrey,
                              labelStyle: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                              unselectedLabelStyle: const TextStyle(
                                fontWeight: FontWeight.normal,
                                fontSize: 14,
                              ),
                              tabs: [
                                Tab(text: l10n.statsPosts),
                                Tab(text: l10n.tabMedia),
                                Tab(text: l10n.tabLearning),
                                Tab(text: l10n.tabCampaigns),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ];
                  },
                  body: TabBarView(
                    controller: _tabController,
                    children: [
                      CustomScrollView(
                        slivers: [
                          UserPostListWidget(userId: profile.id),
                        ],
                      ),
                      CustomScrollView(
                        slivers: [
                          UserPostMediasTab(userId: profile.id),
                        ],
                      ),
                      const Center(child: Text('Learning')),
                      const Center(child: Text('Campaigns')),
                    ],
                  ),
                ),
        );
      },
    );
  }

  Container _bioWidget(ColorScheme colorScheme, ThemeData theme, String bio) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.dividerColor,
        ),
      ),
      child: Text(
        bio,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w500,
          height: 1.4,
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, ProfileModel profile) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = context.l10n;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.dividerColor,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Avatar with Badge
              GestureDetector(
                onTap: () {
                  context.router.pushWidget(
                    ImagePreview(imageUrl: profile.profileImageUrl!),
                  );
                },
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: theme.primaryColor, width: 3),
                    image: profile.profileImageUrl != null
                        ? DecorationImage(
                            image: CachedNetworkImageProvider(
                              profile.profileImageUrl!,
                            ), // Placeholder
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          profile.fullname,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(width: 4),
                        if (profile.isVerified)
                          Icon(
                            CupertinoIcons.checkmark_seal_fill,
                            color: theme.colorScheme.primary,
                            size: 16,
                          )
                        else
                          const SizedBox(),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '@${profile.username}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      profile.profession ?? '',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 3),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUserStats(BuildContext context, ProfileModel profile) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        spacing: 4,
        children: [
          Expanded(
            child: _buildStatItem(
              context,
              profile.postCount.toString(),
              l10n.statsPosts,
              Colors.blue,
            ),
          ),

          Expanded(
            child: _buildStatItem(
              context,
              profile.followersCount.toString(),
              l10n.statsFollowers,
              Colors.green,
              onTap: () {
                context.router.push(
                  FollowUnFollowRoute(
                    isFollowing: false,
                    userId: profile.id,
                    profileBloc: _profileBloc,
                    count: profile.followersCount,
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: _buildStatItem(
              context,
              profile.followingCount.toString(),
              l10n.statsFollowing,
              Colors.purple,
              onTap: () {
                context.router.push(
                  FollowUnFollowRoute(
                    isFollowing: true,
                    userId: profile.id,
                    profileBloc: _profileBloc,
                    count: profile.followingCount,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String count,
    String label,
    Color color, {
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            children: [
              Text(
                count,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: color,
                ),
              ),
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required String label,
    required VoidCallback onTap,
    Widget? icon,
    bool isPrimary = false,
  }) {
    final theme = Theme.of(context);

    return CupertinoButton.filled(
      sizeStyle: CupertinoButtonSize.small,
      color: isPrimary
          ? theme.primaryColor
          : theme.colorScheme.surfaceContainer,
      onPressed: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (icon != null) ...[
            icon,
            const SizedBox(width: 8),
          ],

          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isPrimary ? Colors.white : theme.colorScheme.primary,
              fontWeight: FontWeight.w400,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
    //  GestureDetector(
    //   onTap: onTap,
    //   child: Container(
    //     height: 34,
    //     padding: const EdgeInsets.symmetric(
    //       horizontal: 16,
    //     ),
    //     decoration: BoxDecoration(
    //       color: isPrimary
    //           ? theme.primaryColor
    //           : theme.colorScheme.surfaceContainer,
    //       borderRadius: BorderRadius.circular(50),
    //     ),
    //     child: Center(
    //       child: Row(
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         crossAxisAlignment: .center,
    //         children: [
    //           ?icon,

    //           const SizedBox(width: 8),
    //           Text(
    //             label,
    //             style: theme.textTheme.bodyMedium?.copyWith(
    //               color: isPrimary ? Colors.white : theme.colorScheme.primary,
    //               fontWeight: FontWeight.w400,
    //               fontSize: 15,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate({required this.child});

  final Widget child;

  @override
  double get minExtent => 48;
  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return child != oldDelegate.child;
  }
}
