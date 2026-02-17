import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';
import 'package:naija_impact/r.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

@Preview(group: 'home', name: 'dashboard', size: Size(320, 600))
Widget showPreview() {
  return const HomePage();
}

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({@PathParam('sessionId') this.sessionId, super.key});

  final String? sessionId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return AutoTabsRouter(
      routes: const [
        PostRoute(),
        ChatsRoute(),
        FundingRoute(),
        LearnRoute(),
        ServiceRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return Scaffold(
          body: child,
          bottomNavigationBar: CupertinoTabBar(
            currentIndex: tabsRouter.activeIndex,
            onTap: tabsRouter.setActiveIndex,
            iconSize: 24,
            activeColor: theme.colorScheme.primary,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(NaijaImpactIcons.home),
                label: l10n.navHome,
              ),
              BottomNavigationBarItem(
                icon: _MessagesTabIcon(
                  icon: AssetIcons.vector,
                  color: tabsRouter.activeIndex == 1
                      ? theme.colorScheme.primary
                      : Colors.grey,
                ),
                label: l10n.navMessages,
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  AssetIcons.layer6,
                  height: 24,
                  width: 24,
                  colorFilter: ColorFilter.mode(
                    tabsRouter.activeIndex == 2
                        ? theme.colorScheme.primary
                        : Colors.grey,
                    BlendMode.srcIn,
                  ),
                ),
                label: l10n.navFunding,
              ),
              BottomNavigationBarItem(
                icon: const Icon(NaijaImpactIcons.learn),
                label: l10n.navLearn,
              ),
              BottomNavigationBarItem(
                icon: const Icon(NaijaImpactIcons.services),
                label: l10n.navServices,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MessagesTabIcon extends StatefulWidget {
  const _MessagesTabIcon({
    required this.icon,
    required this.color,
  });

  final String icon;
  final Color color;

  @override
  State<_MessagesTabIcon> createState() => _MessagesTabIconState();
}

class _MessagesTabIconState extends State<_MessagesTabIcon> {
  int _unreadCount = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Access StreamChat here since it needs context
    _unreadCount = StreamChat.of(context).client.state.totalUnreadCount;
  }

  @override
  Widget build(BuildContext context) {
    return BetterStreamBuilder<int>(
      stream: StreamChat.of(context).client.state.totalUnreadCountStream,
      initialData: _unreadCount,
      builder: (context, unreadCount) {
        // Update cached count for next rebuild
        _unreadCount = unreadCount;

        final iconWidget = SvgPicture.asset(
          widget.icon,
          height: 24,
          width: 24,
          colorFilter: ColorFilter.mode(
            widget.color,
            BlendMode.srcIn,
          ),
        );

        return unreadCount > 0
            ? Badge.count(count: unreadCount, child: iconWidget)
            : iconWidget;
      },
    );
  }
}
