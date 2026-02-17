// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceModel _$ServiceModelFromJson(Map<String, dynamic> json) =>
    _ServiceModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      address: json['address'] as String,
      price: (json['price'] as num).toDouble(),
      email: json['email'] as String?,
      phoneNumber: json['phone_number'] as String?,
      categoryId: json['category_id'] as String?,
      categoryName: json['category_name'] as String?,
      categoryType: $enumDecodeNullable(
        _$ServiceTypeEnumMap,
        json['category_type'],
      ),
      imageUrl: json['image_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      userFullname: json['user_fullname'] as String?,
      userProfileImageUrl: json['user_profile_image_url'] as String?,
      userIsVerified: json['user_is_verified'] as bool? ?? false,
      userProfession: json['user_profession'] as String?,
      viewsCount: (json['views_count'] as num?)?.toInt() ?? 0,
      reviewCount: (json['review_count'] as num?)?.toInt() ?? 0,
      averageRating: (json['average_rating'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$ServiceModelToJson(_ServiceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'title': instance.title,
      'description': instance.description,
      'address': instance.address,
      'price': instance.price,
      'email': instance.email,
      'phone_number': instance.phoneNumber,
      'category_id': instance.categoryId,
      'category_name': instance.categoryName,
      'category_type': _$ServiceTypeEnumMap[instance.categoryType],
      'image_url': instance.imageUrl,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'user_fullname': instance.userFullname,
      'user_profile_image_url': instance.userProfileImageUrl,
      'user_is_verified': instance.userIsVerified,
      'user_profession': instance.userProfession,
      'views_count': instance.viewsCount,
      'review_count': instance.reviewCount,
      'average_rating': instance.averageRating,
    };

const _$ServiceTypeEnumMap = {
  ServiceType.artisan: 'artisan',
  ServiceType.professional: 'professional',
};
