// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationPayload _$NotificationPayloadFromJson(Map<String, dynamic> json) =>
    _NotificationPayload(
      resourceType: json['resource_type'] as String,
      resourceId: json['resource_id'] as String,
      triggerer: json['triggerer'] == null
          ? null
          : Triggerer.fromJson(json['triggerer'] as Map<String, dynamic>),
      content: json['content'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$NotificationPayloadToJson(
  _NotificationPayload instance,
) => <String, dynamic>{
  'resource_type': instance.resourceType,
  'resource_id': instance.resourceId,
  'triggerer': instance.triggerer,
  'content': instance.content,
};

_Triggerer _$TriggererFromJson(Map<String, dynamic> json) => _Triggerer(
  id: json['id'] as String,
  name: json['name'] as String?,
  imageUrl: json['image_url'] as String?,
);

Map<String, dynamic> _$TriggererToJson(_Triggerer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image_url': instance.imageUrl,
    };

_NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    _NotificationModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      actorId: json['actor_id'] as String?,
      type: $enumDecode(_$NotificationTypeEnumMap, json['type']),
      category: $enumDecode(_$NotificationCategoryEnumMap, json['category']),
      title: json['title'] as String,
      body: json['body'] as String?,
      data: json['data'] == null
          ? null
          : NotificationPayload.fromJson(json['data'] as Map<String, dynamic>),
      referenceId: json['reference_id'] as String?,
      referenceType: $enumDecodeNullable(
        _$ReferenceTypeEnumMap,
        json['reference_type'],
      ),
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      actorFullname: json['actor_fullname'] as String?,
      actorUsername: json['actor_username'] as String?,
      actorProfileImageUrl: json['actor_profile_image_url'] as String?,
      actorIsVerified: json['actor_is_verified'] as bool? ?? false,
      isRead: json['is_read'] as bool? ?? false,
      userUnreadCount: (json['user_unread_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$NotificationModelToJson(_NotificationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'actor_id': instance.actorId,
      'type': _$NotificationTypeEnumMap[instance.type]!,
      'category': _$NotificationCategoryEnumMap[instance.category]!,
      'title': instance.title,
      'body': instance.body,
      'data': instance.data,
      'reference_id': instance.referenceId,
      'reference_type': _$ReferenceTypeEnumMap[instance.referenceType],
      'status': instance.status,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'actor_fullname': instance.actorFullname,
      'actor_username': instance.actorUsername,
      'actor_profile_image_url': instance.actorProfileImageUrl,
      'actor_is_verified': instance.actorIsVerified,
      'is_read': instance.isRead,
      'user_unread_count': instance.userUnreadCount,
    };

const _$NotificationTypeEnumMap = {
  NotificationType.postReaction: 'post_reaction',
  NotificationType.postComment: 'post_comment',
  NotificationType.commentReaction: 'comment_reaction',
  NotificationType.newFollower: 'new_follower',
  NotificationType.mention: 'mention',
  NotificationType.postShare: 'post_share',
  NotificationType.fundingContribution: 'funding_contribution',
  NotificationType.fundingMilestone: 'funding_milestone',
  NotificationType.fundingEnded: 'funding_ended',
  NotificationType.coursePublished: 'course_published',
  NotificationType.courseEnrollment: 'course_enrollment',
  NotificationType.courseCompleted: 'course_completed',
  NotificationType.serviceRequest: 'service_request',
  NotificationType.serviceCompleted: 'service_completed',
  NotificationType.serviceReview: 'service_review',
  NotificationType.walletDeposit: 'wallet_deposit',
  NotificationType.walletWithdrawal: 'wallet_withdrawal',
  NotificationType.chatMessage: 'chat_message',
  NotificationType.system: 'system',
  NotificationType.welcome: 'welcome',
};

const _$NotificationCategoryEnumMap = {
  NotificationCategory.socials: 'socials',
  NotificationCategory.funds: 'funds',
  NotificationCategory.learn: 'learn',
  NotificationCategory.services: 'services',
  NotificationCategory.system: 'system',
};

const _$ReferenceTypeEnumMap = {
  ReferenceType.post: 'post',
  ReferenceType.comment: 'comment',
  ReferenceType.user: 'user',
  ReferenceType.funding: 'funding',
  ReferenceType.course: 'course',
  ReferenceType.service: 'service',
  ReferenceType.wallet: 'wallet',
  ReferenceType.chat: 'chat',
};

_NotificationRead _$NotificationReadFromJson(Map<String, dynamic> json) =>
    _NotificationRead(
      id: json['id'] as String,
      notificationId: json['notification_id'] as String,
      userId: json['user_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$NotificationReadToJson(_NotificationRead instance) =>
    <String, dynamic>{
      'id': instance.id,
      'notification_id': instance.notificationId,
      'user_id': instance.userId,
      'created_at': instance.createdAt.toIso8601String(),
    };
