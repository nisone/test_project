import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/exception_components.dart';
import 'package:naija_impact/features/chat/view/widgets/app_stream_channel_list_tile.dart';
import 'package:naija_impact/features/chat/view/widgets/app_stream_channel_list_view.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/features/search/view/pages/custom_search_delegate.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/r.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

@RoutePage()
class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key});

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  StreamChannelListController? _channelListController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Initialize controller only once - use null check instead of separate flag
    final currentUser = StreamChat.of(context).currentUser;
    if (currentUser != null) {
      _channelListController ??= StreamChannelListController(
        client: StreamChat.of(context).client,
        filter: Filter.in_('members', [currentUser.id]),
        channelStateSort: const [
          SortOption.desc(
            'last_message_at',
            nullOrdering: NullOrdering.nullsLast,
          ),
        ],
        limit: 20,
      );
    }
  }

  @override
  void dispose() {
    _channelListController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authUserProfile = context.watch<ProfileBloc>().state.profile;
    final cupertinoTheme = CupertinoTheme.of(context);
    final l10n = context.l10n;

    // Handle case where controller is not yet initialized (user not logged in)
    if (_channelListController == null) {
      return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await showSearch(
              context: context,
              delegate: CustomSearchDelegate(initialTab: 0),
            );
          },
          heroTag: 'chat_fab',
          backgroundColor: theme.colorScheme.surfaceContainer,
          foregroundColor: theme.colorScheme.onSurface,
          shape: const CircleBorder(),
          child: SvgPicture.asset(
            AssetIcons.addMessage,
            colorFilter: ColorFilter.mode(
              theme.colorScheme.onSurface,
              BlendMode.srcIn,
            ),
          ),
        ),
        body: CustomScrollView(
          slivers: [
            CupertinoSliverNavigationBar(
              heroTag: l10n.navMessages,
              backgroundColor: cupertinoTheme.barBackgroundColor,
              largeTitle: Text(l10n.navMessages),
              trailing: GestureDetector(
                onTap: () => context.router.push(SelectGroupMembersRoute()),
                child: SvgPicture.asset(
                  AssetIcons.addGroup,
                  colorFilter: ColorFilter.mode(
                    theme.colorScheme.onSurface,
                    BlendMode.srcIn,
                  ),
                ),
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
          ],
        ),
      );
    }

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await showSearch(
            context: context,
            delegate: CustomSearchDelegate(initialTab: 0),
          );
        },
        heroTag: 'chat_fab',
        backgroundColor: theme.colorScheme.surfaceContainer,
        foregroundColor: theme.colorScheme.onSurface,
        shape: const CircleBorder(),
        child: SvgPicture.asset(
          AssetIcons.addMessage,
          colorFilter: ColorFilter.mode(
            theme.colorScheme.onSurface,
            BlendMode.srcIn,
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            heroTag: l10n.navMessages,
            backgroundColor: cupertinoTheme.barBackgroundColor,
            largeTitle: Text(l10n.navMessages),
            trailing: GestureDetector(
              onTap: () => context.router.push(SelectGroupMembersRoute()),
              child: SvgPicture.asset(
                AssetIcons.addGroup,
                colorFilter: ColorFilter.mode(
                  theme.colorScheme.onSurface,
                  BlendMode.srcIn,
                ),
              ),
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
          SliverFillRemaining(
            child: AppStreamChannelListView(
              padding: EdgeInsets.zero,
              errorBuilder: (context, error) {
                return const Center(child: AppErrorWidget());
              },
              loadingBuilder: (context) =>
                  const Center(child: CircularProgressIndicator()),
              controller: _channelListController!,
              onChannelTap: (channel) {
                context.router.push(
                  MessageRoute(
                    channel: channel,
                    userName: channel.name ?? '',
                    userId: '',
                    imageUrl: channel.image ?? '',
                  ),
                );
              },
              onChannelLongPress: (Channel channel) async {
                final res = await showCupertinoModalPopup<bool>(
                  context: context,
                  builder: (context) => CupertinoAlertDialog(
                    title: const Text('Delete Conversation'),
                    content: const Text(
                      'Are you sure you want to delete this conversation?',
                    ),
                    actions: [
                      CupertinoDialogAction(
                        child: const Text('Cancel'),
                        onPressed: () => Navigator.of(context).pop(false),
                      ),
                      CupertinoDialogAction(
                        isDestructiveAction: true,
                        child: const Text('Delete'),
                        onPressed: () => Navigator.of(context).pop(true),
                      ),
                    ],
                  ),
                );
                if (res == true) {
                  _channelListController?.deleteChannel(channel);
                }
              },
              itemBuilder: (context, items, index, defaultWidget) {
                final channel = items[index];
                final onTap = defaultWidget.onTap;
                final onLongPress = defaultWidget.onLongPress;

                final streamChannelListTile = AppStreamChannelListTile(
                  channel: channel,
                  onTap: onTap,
                  onLongPress: onLongPress,
                );

                return streamChannelListTile;
              },
              separatorBuilder: (context, values, index) {
                return const SizedBox.shrink();
              },
              emptyBuilder: (context) {
                return Center(
                  child: AppEmptyWidget(
                    message: 'No Chats',
                    icon: AssetIcons.emptyChat,
                    iconColor: Theme.of(context).colorScheme.onSurface,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
