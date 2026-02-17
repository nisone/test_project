import 'dart:async';
import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/features/notification/model/notification_model.dart';
import 'package:naija_impact/features/notification/repo/notification_repo.dart';
import 'package:naija_impact/features/notification/view_model/notification_pagination.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'notification_bloc.freezed.dart';
part 'notification_event.dart';
part 'notification_state.dart';

@injectable
class NotificationBloc extends Bloc<NotificationEvent, NotificationState>
    with WidgetsBindingObserver {
  NotificationBloc(this._repo, this._pagination, this._supabaseClient)
    : super(const NotificationState()) {
    on<_CategoryChanged>(_onCategoryChanged);
    on<_MarkAsRead>(_onMarkAsRead);
    on<_MarkAllAsRead>(_onMarkAllAsRead);
    on<_DeleteNotification>(_onDeleteNotification);
    on<_UpdateUnreadNotificationCount>(_onUpdateUnreadNotificationCount);
    on<_Refresh>(_onRefresh);

    _listenToNotifications();
    add(const NotificationEvent.updateUnreadNotificationCount());
    // Observe the lifecycle of the app
    WidgetsBinding.instance.addObserver(this);
  }

  final SupabaseClient _supabaseClient;
  final NotificationRepo _repo;
  final NotificationPagination _pagination;
  RealtimeChannel? _notificationsChannel;
  Timer? _reconnectionTimer;
  bool _isReconnecting = false;

  NotificationPagination get pagination => _pagination;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // When the app is resumed from the background, re-establish the notification listener
    // to ensure that the app is up-to-date with the latest notifications.
    if (state == AppLifecycleState.resumed) {
      _listenToNotifications();
      // Refresh the notification list to fetch any notifications that were missed
      // while the app was in the background.
      _pagination.refresh();
    }
  }

  void _startReconnectionLoop() {
    if (_isReconnecting) return;
    _isReconnecting = true;

    _reconnectionTimer?.cancel();
    _reconnectionTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }
      log('Attempting to reconnect to notification channel...');
      _listenToNotifications();
    });
  }

  void _listenToNotifications() {
    final userId = _supabaseClient.auth.currentUser?.id;

    if (userId == null) {
      // Handle case where user is not logged in, if necessary
      return;
    }

    _notificationsChannel?.unsubscribe();
    _notificationsChannel = _supabaseClient
        .channel('notification-changes')
        .onPostgresChanges(
          schema: 'public',
          event: PostgresChangeEvent.all, // Listen for all events
          table: 'notifications',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: userId,
          ),
          callback: (payload) {
            log('Notification payload: ${payload.toString()}');

            final newNotification = NotificationModel.fromJson(
              payload.newRecord,
            );

            switch (payload.eventType) {
              case PostgresChangeEvent.update:
                _pagination.updateFast(
                  (n) => n.id == newNotification.id,
                  (n) => n.copyWith(
                    isRead: newNotification.isRead,
                    title: newNotification.title,
                    body: newNotification.body,
                    category: newNotification.category,
                    type: newNotification.type,
                    data: newNotification.data,
                    createdAt: newNotification.createdAt,
                    updatedAt: newNotification.updatedAt,
                  ),
                );
              case PostgresChangeEvent.insert:
                _pagination.addFast(newNotification, atIndex: 0);
              case PostgresChangeEvent.delete:
                _pagination.removeFast((n) => n.id == payload.oldRecord['id']);
              case PostgresChangeEvent.all:
            }
            add(const NotificationEvent.updateUnreadNotificationCount());
          },
        )
        .subscribe(
          (status, [payload]) async {
            if (status == RealtimeSubscribeStatus.subscribed) {
              log('Subscribed to notification changes for user: $userId');
              _reconnectionTimer?.cancel();
              _isReconnecting = false;
            } else if (status == RealtimeSubscribeStatus.channelError ||
                status == RealtimeSubscribeStatus.timedOut) {
              log(
                'Error in notification subscription: $status. Attempting to reconnect...',
              );
              if (!isClosed) {
                emit(
                  state.copyWith(
                    status: CommonStateStatus.failure,
                    errorMessage:
                        'Error in notification subscription. Attempting to reconnect...',
                  ),
                );
                _startReconnectionLoop();
              }
            }
          },
        );
  }

  /// Change category and refresh pagination
  void _onCategoryChanged(
    _CategoryChanged event,
    Emitter<NotificationState> emit,
  ) {
    // Map index to category enum
    final categoryMap = {
      0: NotificationCategory.socials,
      1: NotificationCategory.funds,
      2: NotificationCategory.learn,
      3: NotificationCategory.services,
    };

    final category = categoryMap[event.index];

    // Set category explicitly (not via SearchMixin)
    _pagination.setCategory(category);

    emit(state.copyWith(selectedIndex: event.index));
  }

  Future<void> _onMarkAsRead(
    _MarkAsRead event,
    Emitter<NotificationState> emit,
  ) async {
    final result = await _repo.markAsRead(event.notificationId).run();

    result.match(
      (failure) => emit(
        state.copyWith(
          status: CommonStateStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) {
        // Optimistic update via pagination
        _pagination.updateFast(
          (n) => n.id == event.notificationId,
          (n) => n.copyWith(isRead: true),
        );
        emit(state.copyWith(status: CommonStateStatus.success));
      },
    );
  }

  Future<void> _onMarkAllAsRead(
    _MarkAllAsRead event,
    Emitter<NotificationState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _repo.markAllAsRead().run();

    result.match(
      (failure) {
        log(failure.message, error: failure);
        emit(
          state.copyWith(
            status: CommonStateStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (_) {
        // Refresh to get updated read status
        _pagination.pagingController.items?.forEach((element) {
          _pagination.updateFast(
            (n) => n.id == element.id,
            (n) => n.copyWith(isRead: true),
          );
        });
        emit(state.copyWith(status: CommonStateStatus.success));
      },
    );
  }

  Future<void> _onDeleteNotification(
    _DeleteNotification event,
    Emitter<NotificationState> emit,
  ) async {
    final result = await _repo.deleteNotification(event.notificationId).run();

    result.match(
      (failure) => emit(
        state.copyWith(
          status: CommonStateStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) {
        // Optimistic remove
        _pagination.removeFast((n) => n.id == event.notificationId);
        emit(state.copyWith(status: CommonStateStatus.success));
      },
    );
  }

  FutureOr<void> _onUpdateUnreadNotificationCount(
    _UpdateUnreadNotificationCount event,
    Emitter<NotificationState> emit,
  ) async {
    final result = await _repo.getUnreadNotificationCount().run();
    result.fold(
      (failure) {
        log('Failed to get unread notification count: ${failure.message}');
      },
      (count) {
        emit(state.copyWith(unreadNotificationCount: count));
      },
    );
  }

  void _onRefresh(_Refresh event, Emitter<NotificationState> emit) {
    _pagination.refresh();
  }

  @override
  Future<void> close() {
    _pagination.dispose();
    _notificationsChannel?.unsubscribe();
    _reconnectionTimer?.cancel();
    // Remove the observer when the bloc is closed
    WidgetsBinding.instance.removeObserver(this);
    return super.close();
  }
}
