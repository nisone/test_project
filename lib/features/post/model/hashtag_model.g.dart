// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hashtag_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HashtagModel _$HashtagModelFromJson(Map<String, dynamic> json) =>
    _HashtagModel(
      id: json['id'] as String,
      name: json['name'] as String,
      postCount: (json['post_count'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$HashtagModelToJson(_HashtagModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'post_count': instance.postCount,
      'created_at': instance.createdAt.toIso8601String(),
    };
