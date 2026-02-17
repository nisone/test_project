import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

/// Notification type enum matching PostgreSQL
enum NotificationType {
  // Social
  @JsonValue('post_reaction')
  postReaction,
  @JsonValue('post_comment')
  postComment,
  @JsonValue('comment_reaction')
  commentReaction,
  @JsonValue('new_follower')
  newFollower,
  @JsonValue('mention')
  mention,
  @JsonValue('post_share')
  postShare,

  // Funding
  @JsonValue('funding_contribution')
  fundingContribution,
  @JsonValue('funding_milestone')
  fundingMilestone,
  @JsonValue('funding_ended')
  fundingEnded,

  // Learning
  @JsonValue('course_published')
  coursePublished,
  @JsonValue('course_enrollment')
  courseEnrollment,
  @JsonValue('course_completed')
  courseCompleted,

  // Service
  @JsonValue('service_request')
  serviceRequest,
  @JsonValue('service_completed')
  serviceCompleted,
  @JsonValue('service_review')
  serviceReview,

  // Wallet
  @JsonValue('wallet_deposit')
  walletDeposit,
  @JsonValue('wallet_withdrawal')
  walletWithdrawal,

  // Chat
  @JsonValue('chat_message')
  chatMessage,

  // System
  @JsonValue('system')
  system,
  @JsonValue('welcome')
  welcome,
}

/// Notification category for UI filtering
enum NotificationCategory {
  @JsonValue('socials')
  socials,
  @JsonValue('funds')
  funds,
  @JsonValue('learn')
  learn,
  @JsonValue('services')
  services,
  @JsonValue('system')
  system,
}

/// Reference type for navigation
enum ReferenceType {
  @JsonValue('post')
  post,
  @JsonValue('comment')
  comment,
  @JsonValue('user')
  user,
  @JsonValue('funding')
  funding,
  @JsonValue('course')
  course,
  @JsonValue('service')
  service,
  @JsonValue('wallet')
  wallet,
  @JsonValue('chat')
  chat,
}

/// Extension to map category enum to string for repository queries
extension NotificationCategoryExtension on NotificationCategory {
  String get value {
    switch (this) {
      case NotificationCategory.socials:
        return 'socials';
      case NotificationCategory.funds:
        return 'funds';
      case NotificationCategory.learn:
        return 'learn';
      case NotificationCategory.services:
        return 'services';
      case NotificationCategory.system:
        return 'system';
    }
  }
}

/// Payload for notification navigation (stored in data JSONB)
@freezed
abstract class NotificationPayload with _$NotificationPayload {
  const factory NotificationPayload({
    @JsonKey(name: 'resource_type') required String resourceType,
    @JsonKey(name: 'resource_id') required String resourceId,
    Triggerer? triggerer,
    Map<String, dynamic>? content,
  }) = _NotificationPayload;

  factory NotificationPayload.fromJson(Map<String, dynamic> json) =>
      _$NotificationPayloadFromJson(json);
}

@freezed
abstract class Triggerer with _$Triggerer {
  const factory Triggerer({
    required String id,
    String? name,
    @JsonKey(name: 'image_url') String? imageUrl,
  }) = _Triggerer;

  factory Triggerer.fromJson(Map<String, dynamic> json) =>
      _$TriggererFromJson(json);
}

/// Main notification model matching notification_detail_view
@freezed
abstract class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'actor_id') String? actorId,
    required NotificationType type,
    required NotificationCategory category,
    required String title,
    String? body,
    NotificationPayload? data,
    @JsonKey(name: 'reference_id') String? referenceId,
    @JsonKey(name: 'reference_type') ReferenceType? referenceType,
    required String status,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,

    // Joined actor fields from view
    @JsonKey(name: 'actor_fullname') String? actorFullname,
    @JsonKey(name: 'actor_username') String? actorUsername,
    @JsonKey(name: 'actor_profile_image_url') String? actorProfileImageUrl,
    @JsonKey(name: 'actor_is_verified') @Default(false) bool actorIsVerified,

    // Computed field from notification_reads via view
    @JsonKey(name: 'is_read') @Default(false) bool isRead,

    // Computed unread count
    @JsonKey(name: 'user_unread_count') @Default(0) int userUnreadCount,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);
}

/// Model for creating notification read records
@freezed
abstract class NotificationRead with _$NotificationRead {
  const factory NotificationRead({
    required String id,
    @JsonKey(name: 'notification_id') required String notificationId,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _NotificationRead;

  factory NotificationRead.fromJson(Map<String, dynamic> json) =>
      _$NotificationReadFromJson(json);
}
