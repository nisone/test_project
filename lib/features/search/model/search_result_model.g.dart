// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SearchResultModel _$SearchResultModelFromJson(Map<String, dynamic> json) =>
    _SearchResultModel(
      id: json['id'] as String,
      type: $enumDecode(_$SearchResultTypeEnumMap, json['type']),
      title: json['title'] as String?,
      subtitle: json['subtitle'] as String?,
      isVerified: json['is_verified'] as bool? ?? false,
      imageUrl: json['image_url'] as String?,
      relevance: (json['relevance'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$SearchResultModelToJson(_SearchResultModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$SearchResultTypeEnumMap[instance.type]!,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'is_verified': instance.isVerified,
      'image_url': instance.imageUrl,
      'relevance': instance.relevance,
    };

const _$SearchResultTypeEnumMap = {
  SearchResultType.post: 'post',
  SearchResultType.user: 'user',
  SearchResultType.lms: 'lms',
};
