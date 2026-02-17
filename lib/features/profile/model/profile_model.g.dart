// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) =>
    _ProfileModel(
      id: json['id'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
      fullname: json['fullname'] as String,
      role: json['role'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      profession: json['profession'] as String?,
      bio: json['bio'] as String?,
      profileImageUrl: json['profile_image_url'] as String?,
      isVerified: json['is_verified'] as bool? ?? false,
      followingCount: (json['following_count'] as num?)?.toInt() ?? 0,
      followersCount: (json['followers_count'] as num?)?.toInt() ?? 0,
      postCount: (json['post_count'] as num?)?.toInt() ?? 0,
      authUserBlocked: json['auth_user_blocked'] as bool? ?? false,
      authUserIsFollowing: json['auth_user_is_following'] as bool? ?? false,
    );

Map<String, dynamic> _$ProfileModelToJson(_ProfileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
      'fullname': instance.fullname,
      'role': instance.role,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'profession': instance.profession,
      'bio': instance.bio,
      'profile_image_url': instance.profileImageUrl,
      'is_verified': instance.isVerified,
      'following_count': instance.followingCount,
      'followers_count': instance.followersCount,
      'post_count': instance.postCount,
      'auth_user_blocked': instance.authUserBlocked,
      'auth_user_is_following': instance.authUserIsFollowing,
    };
