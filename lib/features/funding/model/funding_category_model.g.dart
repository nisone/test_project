// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'funding_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FundingCategoryModel _$FundingCategoryModelFromJson(
  Map<String, dynamic> json,
) => _FundingCategoryModel(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$FundingCategoryModelToJson(
  _FundingCategoryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'created_at': instance.createdAt.toIso8601String(),
};
