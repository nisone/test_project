// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_comment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostCommentModel _$PostCommentModelFromJson(Map<String, dynamic> json) =>
    _PostCommentModel(
      id: json['id'] as String,
      postId: json['post_id'] as String,
      userId: json['user_id'] as String,
      comment: json['comment'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      mediaUrl: json['media_url'] as String?,
      mediaType: json['media_type'] as String?,
      userFullname: json['user_fullname'] as String?,
      userUsername: json['user_username'] as String?,
      userProfession: json['user_profession'] as String?,
      userProfileImageUrl: json['user_profile_image_url'] as String?,
      userIsVerified: json['user_is_verified'] as bool? ?? false,
      reactionCount: (json['reaction_count'] as num?)?.toInt() ?? 0,
      authUserHasReacted: json['auth_user_has_reacted'] as bool? ?? false,
    );

Map<String, dynamic> _$PostCommentModelToJson(_PostCommentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'post_id': instance.postId,
      'user_id': instance.userId,
      'comment': instance.comment,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'media_url': instance.mediaUrl,
      'media_type': instance.mediaType,
      'user_fullname': instance.userFullname,
      'user_username': instance.userUsername,
      'user_profession': instance.userProfession,
      'user_profile_image_url': instance.userProfileImageUrl,
      'user_is_verified': instance.userIsVerified,
      'reaction_count': instance.reactionCount,
      'auth_user_has_reacted': instance.authUserHasReacted,
    };
