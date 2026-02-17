// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lms_course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LmsCourseModel _$LmsCourseModelFromJson(Map<String, dynamic> json) =>
    _LmsCourseModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      coverImageUrl: json['cover_image_url'] as String?,
      title: json['title'] as String,
      categoryId: json['category_id'] as String?,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      isFree: json['is_free'] as bool? ?? true,
      description: json['description'] as String?,
      videoUrl: json['video_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      courseCategoryName: json['course_category_name'] as String?,
      courseCategoryDescription: json['course_category_description'] as String?,
      authUserEnrolled: json['auth_user_enrolled'] as bool? ?? false,
      authUserIsCourseCreator:
          json['auth_user_is_course_creator'] as bool? ?? false,
      userFullname: json['user_fullname'] as String?,
      userImageUrl: json['user_image_url'] as String?,
      userUsername: json['user_username'] as String?,
      userProfession: json['user_profession'] as String?,
      userIsVerified: json['user_is_verified'] as bool? ?? false,
      enrollmentCount: (json['enrollment_count'] as num?)?.toInt() ?? 0,
      courseOutline: (json['course_outline'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$LmsCourseModelToJson(_LmsCourseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'cover_image_url': instance.coverImageUrl,
      'title': instance.title,
      'category_id': instance.categoryId,
      'amount': instance.amount,
      'is_free': instance.isFree,
      'description': instance.description,
      'video_url': instance.videoUrl,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'course_category_name': instance.courseCategoryName,
      'course_category_description': instance.courseCategoryDescription,
      'auth_user_enrolled': instance.authUserEnrolled,
      'auth_user_is_course_creator': instance.authUserIsCourseCreator,
      'user_fullname': instance.userFullname,
      'user_image_url': instance.userImageUrl,
      'user_username': instance.userUsername,
      'user_profession': instance.userProfession,
      'user_is_verified': instance.userIsVerified,
      'enrollment_count': instance.enrollmentCount,
      'course_outline': instance.courseOutline,
    };
