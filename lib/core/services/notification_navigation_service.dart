import 'dart:async';
import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/router/router.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/features/notification/model/notification_model.dart';

@lazySingleton
class NotificationNavigationService {
  NotificationNavigationService();

  /// Stores a pending notification for cold start scenarios
  /// when the navigator context is not yet available.
  NotificationModel? _pendingNotification;

  /// Returns true if there's a pending notification waiting to be processed
  bool get hasPendingNotification => _pendingNotification != null;

  /// Stores a notification to be processed later when the app is ready
  void setPendingNotification(NotificationModel notification) {
    _pendingNotification = notification;
    log(
      'NotificationNavigationService: Stored pending notification for cold start',
    );
  }

  /// Processes any pending notification. Call this after the app is fully initialized.
  void processPendingNotification(AppRouter router) {
    if (_pendingNotification == null) return;

    final ctx = router.navigatorKey.currentContext;
    if (ctx != null) {
      log('NotificationNavigationService: Processing pending notification');
      navigateFromNotification(ctx, _pendingNotification!);
      _pendingNotification = null;
    } else {
      log('NotificationNavigationService: Context still null, will retry');
    }
  }

  /// Clears any pending notification without processing
  void clearPendingNotification() {
    _pendingNotification = null;
  }

  /// Queues navigation to run after the context is guaranteed to be available.
  void queueAndNavigate(AppRouter router, NotificationModel notification) {
    // If the context is already available (e.g., app was in background), navigate immediately.
    final ctx = router.navigatorKey.currentContext;
    if (ctx != null) {
      return navigateFromNotification(ctx, notification);
    }

    // If the context is NULL (cold start), store the notification for later processing.
    // The app will call processPendingNotification() after the widget tree is built.
    log(
      'NotificationNavigationService: Context is null (cold start), storing notification for later',
    );
    setPendingNotification(notification);
  }

  void navigateFromNotification(
    BuildContext context,
    NotificationModel notification,
  ) {
    final payload = notification.data;
    if (payload == null) {
      log(
        'NotificationNavigationService: No payload, navigating to notifications list',
      );
      _navigate(context, const NotificationRoute());
      return;
    }

    final resourceType = payload.resourceType;
    final resourceId = payload.resourceId;

    log(
      'NotificationNavigationService: Navigating to $resourceType with id $resourceId',
    );

    switch (resourceType) {
      case 'post':
        _navigate(
          context,
          PostDetailsRoute(postId: resourceId),
        );
      case 'chatMessage':
      case 'chat':
        _navigateToChat(context, resourceId);
      case 'user':
        _navigate(
          context,
          ProfileRoute(userNameOrUserId: resourceId),
        );
      case 'funding':
        _navigate(
          context,
          FundingDetailRoute(id: resourceId),
        );
      case 'course':
        _navigate(
          context,
          CourseDetailsRoute(courseId: resourceId),
        );
      case 'service':
        break;
      // _navigate(
      //   context,
      //   ServiceDetailRoute(serviceId: resourceId),
      // );
      case 'wallet':
        // Navigate to wallet tab
        _navigate(context, const WalletRoute());
      case 'system':
      default:
        _navigate(context, const NotificationRoute());
    }
  }

  void _navigate(BuildContext context, PageRouteInfo route) {
    // check if current route == route do nothing
    // else replace stack push home then route
    final currentRoute = context.router.current;
    if (currentRoute.name == route.routeName) return;
    unawaited(
      context.router.replaceAll([
        HomeRoute(),
        const NotificationRoute(),
        route,
      ]),
    );
  }

  void _navigateToChat(BuildContext context, String? resourceId) {
    // Navigate to chat list or specific chat channel
    _navigate(context, const ChatsRoute());
  }
}
