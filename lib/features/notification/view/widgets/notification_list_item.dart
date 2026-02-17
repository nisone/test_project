import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/features/notification/model/notification_model.dart';

class _Constants {
  static const double borderRadius = 24;
  static const double iconSize = 38;
  static const double iconBorderRadius = 8.5;
}

class NotificationListItem extends StatefulWidget {
  const NotificationListItem({
    required this.notification,
    this.onTap,
    this.onMarkAsRead,
    this.onDelete,
    super.key,
  });

  final NotificationModel notification;
  final VoidCallback? onTap;
  final VoidCallback? onMarkAsRead;
  final VoidCallback? onDelete;

  @override
  State<NotificationListItem> createState() => _NotificationListItemState();
}

class _NotificationListItemState extends State<NotificationListItem> {
  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(widget.notification.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => widget.onDelete?.call(),
      background: Container(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_Constants.borderRadius),
          color: Theme.of(context).colorScheme.error,
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: Icon(
          Icons.delete,
          color: Theme.of(context).colorScheme.onError,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_Constants.borderRadius),
        child: CupertinoListTile.notched(
          onTap: widget.onTap,
          leadingSize: 38,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
          leading: _buildNotificationIcon(),
          title: Row(
            children: [
              AppText(
                text: widget.notification.title,
                color: widget.notification.isRead
                    ? Theme.of(context).colorScheme.outline
                    : null,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.23,
              ),
              const Spacer(),
              AppText(
                text: widget.notification.createdAt.toLocal().timeAgo(),
                color: Theme.of(context).colorScheme.outline,
                fontSize: 13,
              ),
            ],
          ),
          subtitle: AppText(
            text: widget.notification.body ?? '',
            color: widget.notification.isRead
                ? Theme.of(context).colorScheme.outline
                : null,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.23,
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationIcon() {
    final color = _getNotificationTypeColor(widget.notification.type);

    return Container(
      width: _Constants.iconSize,
      height: _Constants.iconSize,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(_Constants.iconBorderRadius),
      ),
      child: widget.notification.actorProfileImageUrl != null
          ? CachedNetworkImage(
              imageUrl: widget.notification.actorProfileImageUrl!,
              fit: BoxFit.cover,
              height: _Constants.iconSize,
              width: _Constants.iconSize,
            )
          : Icon(
              _getNotificationTypeIcon(widget.notification.type),
              size: _Constants.iconSize * 0.5,
              color: color,
            ),
    );
  }

  Color _getNotificationTypeColor(NotificationType type) {
    switch (type) {
      case NotificationType.postReaction:
      case NotificationType.commentReaction:
        return Colors.red;
      case NotificationType.postComment:
      case NotificationType.mention:
        return Colors.blue;
      case NotificationType.newFollower:
        return Colors.green;
      case NotificationType.postShare:
        return Colors.purple;
      case NotificationType.fundingContribution:
      case NotificationType.fundingMilestone:
      case NotificationType.fundingEnded:
      case NotificationType.walletDeposit:
      case NotificationType.walletWithdrawal:
        return Colors.orange;
      case NotificationType.coursePublished:
      case NotificationType.courseEnrollment:
      case NotificationType.courseCompleted:
        return Colors.teal;
      case NotificationType.serviceRequest:
      case NotificationType.serviceCompleted:
      case NotificationType.serviceReview:
        return Colors.indigo;
      case NotificationType.chatMessage:
        return Colors.cyan;
      case NotificationType.system:
      case NotificationType.welcome:
        return Colors.grey;
    }
  }

  IconData _getNotificationTypeIcon(NotificationType type) {
    switch (type) {
      case NotificationType.postReaction:
      case NotificationType.commentReaction:
        return Icons.favorite;
      case NotificationType.postComment:
      case NotificationType.mention:
        return Icons.comment;
      case NotificationType.newFollower:
        return Icons.person_add;
      case NotificationType.postShare:
        return Icons.share;
      case NotificationType.fundingContribution:
      case NotificationType.fundingMilestone:
      case NotificationType.fundingEnded:
      case NotificationType.walletDeposit:
      case NotificationType.walletWithdrawal:
        return Icons.account_balance_wallet;
      case NotificationType.coursePublished:
      case NotificationType.courseEnrollment:
      case NotificationType.courseCompleted:
        return Icons.school;
      case NotificationType.serviceRequest:
      case NotificationType.serviceCompleted:
      case NotificationType.serviceReview:
        return Icons.work;
      case NotificationType.chatMessage:
        return Icons.chat_bubble;
      case NotificationType.system:
      case NotificationType.welcome:
        return Icons.notifications;
    }
  }
}
