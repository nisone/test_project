// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PostMediaModel _$PostMediaModelFromJson(Map<String, dynamic> json) =>
    _PostMediaModel(
      id: json['id'] as String,
      postId: json['post_id'] as String,
      mediaUrl: json['media_url'] as String,
      mediaType: json['media_type'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      blurhash: json['blurhash'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
    );

Map<String, dynamic> _$PostMediaModelToJson(_PostMediaModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'post_id': instance.postId,
      'media_url': instance.mediaUrl,
      'media_type': instance.mediaType,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'blurhash': instance.blurhash,
      'thumbnail_url': instance.thumbnailUrl,
    };
