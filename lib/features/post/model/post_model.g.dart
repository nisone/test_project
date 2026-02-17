// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostModel _$PostModelFromJson(Map<String, dynamic> json) => _PostModel(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  content: json['content'] as String,
  postType: json['post_type'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  userFullname: json['user_fullname'] as String?,
  username: json['username'] as String?,
  userProfession: json['user_profession'] as String?,
  userProfileImageUrl: json['user_profile_image_url'] as String?,
  userIsVerified: json['user_is_verified'] as bool? ?? false,
  viewsCount: (json['views_count'] as num?)?.toInt() ?? 0,
  commentCount: (json['comment_count'] as num?)?.toInt() ?? 0,
  reactionCount: (json['reaction_count'] as num?)?.toInt() ?? 0,
  shareCount: (json['share_count'] as num?)?.toInt() ?? 0,
  authUserHasReacted: json['auth_user_has_reacted'] as bool? ?? false,
  authUserHasViewed: json['auth_user_has_viewed'] as bool? ?? false,
  medias:
      (json['medias'] as List<dynamic>?)
          ?.map((e) => PostMediaModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$PostModelToJson(_PostModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'content': instance.content,
      'post_type': instance.postType,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'user_fullname': instance.userFullname,
      'username': instance.username,
      'user_profession': instance.userProfession,
      'user_profile_image_url': instance.userProfileImageUrl,
      'user_is_verified': instance.userIsVerified,
      'views_count': instance.viewsCount,
      'comment_count': instance.commentCount,
      'reaction_count': instance.reactionCount,
      'share_count': instance.shareCount,
      'auth_user_has_reacted': instance.authUserHasReacted,
      'auth_user_has_viewed': instance.authUserHasViewed,
      'medias': instance.medias,
    };
