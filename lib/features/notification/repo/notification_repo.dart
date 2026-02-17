import 'dart:async';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/error/failure.dart';
import 'package:naija_impact/features/notification/model/notification_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class NotificationRepo {
  /// Get paginated notifications for current user
  TaskEither<Failure, List<NotificationModel>> getNotifications({
    required int offset,
    int limit,
    NotificationCategory? category,
    bool? isRead,
  });

  /// Get unread count for current user
  TaskEither<Failure, int> getUnreadCount();

  /// Mark single notification as read (inserts into notification_reads)
  TaskEither<Failure, Unit> markAsRead(String notificationId);

  /// Mark all notifications as read (bulk insert)
  TaskEither<Failure, Unit> markAllAsRead();

  /// Delete a notification
  TaskEither<Failure, Unit> deleteNotification(String notificationId);

  /// Subscribe to real-time notifications
  Stream<List<NotificationModel>> subscribeToNotifications();

  TaskEither<Failure, int> getUnreadNotificationCount();
}

@Injectable(as: NotificationRepo)
class NotificationRepoImpl implements NotificationRepo {
  NotificationRepoImpl({required SupabaseClient client}) : _client = client;

  final SupabaseClient _client;

  String? get _currentUserId => _client.auth.currentUser?.id;

  @override
  TaskEither<Failure, List<NotificationModel>> getNotifications({
    required int offset,
    int limit = 15,
    NotificationCategory? category,
    bool? isRead,
  }) {
    return TaskEither.tryCatch(
      () async {
        var query = _client
            .from(DatabaseConstants.notificationDetailView)
            .select()
            .eq('user_id', _currentUserId!);

        // Filter by category if provided
        if (category != null) {
          query = query.eq('category', category.value);
        }

        // Optional: filter by read status
        if (isRead != null) {
          query = query.eq('is_read', isRead);
        }

        final response = await query
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);
        return response.map(NotificationModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, int> getUnreadCount() {
    return TaskEither.tryCatch(
      () async {
        // Count notifications where no read record exists for current user
        final response = await _client
            .from(DatabaseConstants.notificationsTable)
            .select()
            .eq('user_id', _currentUserId!)
            .not(
              'id',
              'in',
              _client
                  .from(DatabaseConstants.notificationReadsTable)
                  .select('notification_id')
                  .eq('user_id', _currentUserId!),
            )
            .count(CountOption.exact);

        return response.count;
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> markAsRead(String notificationId) {
    return TaskEither.tryCatch(
      () async {
        // Insert into notification_reads (created_at serves as read timestamp)
        await _client.from(DatabaseConstants.notificationReadsTable).upsert(
          {
            'notification_id': notificationId,
            'user_id': _currentUserId!,
          },
          onConflict: 'notification_id,user_id',
        );
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> markAllAsRead() {
    return TaskEither.tryCatch(
      () async {
        // Simply call the RPC function we just created
        await _client.rpc(DatabaseConstants.markAllNotificationsAsRead);

        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> deleteNotification(String notificationId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.notificationsTable)
            .delete()
            .eq('id', notificationId)
            .eq('user_id', _currentUserId!);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: error.toString(),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  Stream<List<NotificationModel>> subscribeToNotifications() {
    return _client
        .from(DatabaseConstants.notificationsTable)
        .stream(primaryKey: ['id'])
        .eq('user_id', _currentUserId!)
        .order('created_at')
        .asyncMap((data) async {
          // For realtime, we need to fetch from view to get computed fields
          final ids = data.map((d) => d['id'] as String).toList();
          if (ids.isEmpty) return <NotificationModel>[];

          final detailedData = await _client
              .from(DatabaseConstants.notificationDetailView)
              .select()
              .inFilter('id', ids);

          return detailedData.map(NotificationModel.fromJson).toList();
        });
  }

  @override
  TaskEither<Failure, int> getUnreadNotificationCount() {
    return TaskEither.tryCatch(
      () async {
        final count = await _client
            .from(DatabaseConstants.notificationDetailView)
            .select('id')
            .eq('user_id', _currentUserId!)
            .eq('is_read', false)
            .count(CountOption.exact);
        return count.count;
      },
      (error, stackTrace) =>
          Failure.unknown(message: error.toString(), stackTrace: stackTrace),
    );
  }
}
