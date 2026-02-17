// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceCategory _$ServiceCategoryFromJson(Map<String, dynamic> json) =>
    _ServiceCategory(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      serviceType: $enumDecode(_$ServiceTypeEnumMap, json['service_type']),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ServiceCategoryToJson(_ServiceCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'service_type': _$ServiceTypeEnumMap[instance.serviceType]!,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$ServiceTypeEnumMap = {
  ServiceType.artisan: 'artisan',
  ServiceType.professional: 'professional',
};
