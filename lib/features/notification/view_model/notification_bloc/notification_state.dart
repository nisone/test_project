part of 'notification_bloc.dart';

@freezed
sealed class NotificationState with _$NotificationState {
  const factory NotificationState({
    @Default(CommonStateStatus.initial) CommonStateStatus status,
    @Default(0) int selectedIndex,
    String? errorMessage,
    @Default(0) int? unreadNotificationCount,
  }) = _NotificationState;
}
