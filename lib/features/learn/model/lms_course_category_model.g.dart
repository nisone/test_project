// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lms_course_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LmsCourseCategoryModel _$LmsCourseCategoryModelFromJson(
  Map<String, dynamic> json,
) => _LmsCourseCategoryModel(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$LmsCourseCategoryModelToJson(
  _LmsCourseCategoryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'created_at': instance.createdAt.toIso8601String(),
};
