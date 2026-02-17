import 'package:freezed_annotation/freezed_annotation.dart';

part 'lms_course_model.freezed.dart';
part 'lms_course_model.g.dart';

@freezed
abstract class LmsCourseModel with _$LmsCourseModel {
  const factory LmsCourseModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'cover_image_url') String? coverImageUrl,
    required String title,
    @JsonKey(name: 'category_id') String? categoryId,
    @Default(0.0) double amount,
    @JsonKey(name: 'is_free') @Default(true) bool isFree,
    String? description,
    @JsonKey(name: 'video_url') String? videoUrl,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    // From view joins
    @JsonKey(name: 'course_category_name') String? courseCategoryName,
    @JsonKey(name: 'course_category_description')
    String? courseCategoryDescription,
    @JsonKey(name: 'auth_user_enrolled') @Default(false) bool authUserEnrolled,
    @JsonKey(name: 'auth_user_is_course_creator')
    @Default(false)
    bool authUserIsCourseCreator,
    // User info
    @JsonKey(name: 'user_fullname') String? userFullname,
    @JsonKey(name: 'user_image_url') String? userImageUrl,
    @JsonKey(name: 'user_username') String? userUsername,
    @JsonKey(name: 'user_profession') String? userProfession,
    @JsonKey(name: 'user_is_verified') @Default(false) bool userIsVerified,
    // Enrollment stats
    @JsonKey(name: 'enrollment_count') @Default(0) int enrollmentCount,
    @JsonKey(name: 'course_outline') List<String>? courseOutline,
  }) = _LmsCourseModel;

  factory LmsCourseModel.fromJson(Map<String, dynamic> json) =>
      _$LmsCourseModelFromJson(json);
}
