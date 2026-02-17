import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/services/notification_navigation_service.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/custom_sliding_segmented_control.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/features/notification/model/notification_model.dart';
import 'package:naija_impact/features/notification/view/widgets/notification_list_item.dart';
import 'package:naija_impact/features/notification/view_model/notification_bloc/notification_bloc.dart';

@RoutePage()
class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotificationBloc>(),
      child: const _NotificationPageView(),
    );
  }
}

class _NotificationPageView extends StatefulWidget {
  const _NotificationPageView();

  @override
  State<_NotificationPageView> createState() => _NotificationPageViewState();
}

class _NotificationPageViewState extends State<_NotificationPageView> {
  final List<String> _labels = ['Socials', 'Funds', 'Learn', 'Services'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
        previousPageTitle: 'back',
        middle: const AppText(
          text: 'Notification',
          fontSize: 17,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.43,
        ),
        trailing: InkWell(
          onTap: () =>
              _showActionSheet(context, context.read<NotificationBloc>()),
          child: Icon(
            Icons.more_horiz_rounded,
            color: theme.onSurface,
            size: 24,
          ),
        ),
      ),
      body: RefreshIndicator.adaptive(
        onRefresh: () async {
          context
              .read<NotificationBloc>()
              .pagination
              .pagingController
              .refresh();
        },
        child: CustomScrollView(
          slivers: [
            // Category Filter (pinned)
            SliverPersistentHeader(
              pinned: true,
              delegate: _CategoryFilterDelegate(
                child: BlocBuilder<NotificationBloc, NotificationState>(
                  buildWhen: (previous, current) =>
                      previous.selectedIndex != current.selectedIndex,
                  builder: (context, state) {
                    return Container(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: CustomSlidingSegmentedControl(
                        labels: _labels,
                        height: 36,
                        activeColor: theme.surface,
                        inactiveTextColor: theme.onSurface,
                        activeTextColor: theme.primary,
                        backgroundColor: theme.surfaceContainer,
                        selectedIndex: state.selectedIndex,
                        onChange: (index) {
                          context.read<NotificationBloc>().add(
                            NotificationEvent.categoryChanged(index),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ),

            // Notification List with Pagination
            BlocBuilder<NotificationBloc, NotificationState>(
              builder: (context, state) {
                final bloc = context.read<NotificationBloc>();

                return PagingListener(
                  controller: bloc.pagination.pagingController,
                  builder: (context, state, fetchNextPage) {
                    return PagedSliverList<int, NotificationModel>.separated(
                      fetchNextPage: fetchNextPage,
                      state: state,
                      separatorBuilder: (context, index) => const SizedBox(
                        height: 8,
                      ),
                      builderDelegate:
                          PagedChildBuilderDelegate<NotificationModel>(
                            itemBuilder: (context, notification, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: NotificationListItem(
                                  notification: notification,
                                  onTap: () =>
                                      _onNotificationTap(context, notification),
                                  onMarkAsRead: () {
                                    bloc.add(
                                      NotificationEvent.markAsRead(
                                        notification.id,
                                      ),
                                    );
                                  },
                                  onDelete: () {
                                    bloc.add(
                                      NotificationEvent.deleteNotification(
                                        notification.id,
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                            firstPageProgressIndicatorBuilder: (_) =>
                                const Center(
                                  child: AppLoadingIndicator(),
                                ),
                            newPageProgressIndicatorBuilder: (_) =>
                                const Center(
                                  child: AppLoadingIndicator(),
                                ),
                            noItemsFoundIndicatorBuilder: (_) =>
                                const _EmptyState(),
                            firstPageErrorIndicatorBuilder: (context) =>
                                _ErrorState(
                                  onRetry: () => bloc.pagination.refresh(),
                                ),
                          ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showActionSheet(BuildContext context, NotificationBloc bloc) {
    final theme = Theme.of(context).colorScheme;

    unawaited(
      showCupertinoModalPopup(
        context: context,
        builder: (context) {
          return CupertinoActionSheet(
            actions: [
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(context);
                  bloc.add(
                    const NotificationEvent.markAllAsRead(),
                  );
                },
                child: const AppText(
                  text: 'Mark all as read',
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              onPressed: () => Navigator.pop(context),
              child: AppText(
                text: 'Cancel',
                color: theme.primary,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        },
      ),
    );
  }

  void _onNotificationTap(
    BuildContext context,
    NotificationModel notification,
  ) {
    // Mark as read
    if (!notification.isRead) {
      context.read<NotificationBloc>().add(
        NotificationEvent.markAsRead(notification.id),
      );
    }

    // Navigate based on notification type
    getIt<NotificationNavigationService>().navigateFromNotification(
      context,
      notification,
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none_outlined,
            size: 100,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          AppText(
            text: 'No Notification',
            fontSize: 16,
            color: Colors.grey[600],
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 48,
            color: Colors.red[300],
          ),
          const SizedBox(height: 16),
          AppText(
            text: 'Failed to load notifications',
            fontSize: 16,
            color: Colors.grey[600],
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: onRetry,
            child: const AppText(text: 'Retry'),
          ),
        ],
      ),
    );
  }
}

class _CategoryFilterDelegate extends SliverPersistentHeaderDelegate {
  _CategoryFilterDelegate({required this.child});

  final Widget child;

  @override
  double get minExtent => 52;

  @override
  double get maxExtent => 52;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(_CategoryFilterDelegate oldDelegate) {
    return child != oldDelegate.child;
  }
}
