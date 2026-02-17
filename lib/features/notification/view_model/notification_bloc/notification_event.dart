part of 'notification_bloc.dart';

@freezed
class NotificationEvent with _$NotificationEvent {
  const factory NotificationEvent.categoryChanged(int index) = _CategoryChanged;
  const factory NotificationEvent.markAsRead(String notificationId) =
      _MarkAsRead;
  const factory NotificationEvent.markAllAsRead() = _MarkAllAsRead;
  const factory NotificationEvent.deleteNotification(String notificationId) =
      _DeleteNotification;
  const factory NotificationEvent.updateUnreadNotificationCount() =
      _UpdateUnreadNotificationCount;
  const factory NotificationEvent.refresh() = _Refresh;
}
