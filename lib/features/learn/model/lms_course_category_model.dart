import 'package:freezed_annotation/freezed_annotation.dart';

part 'lms_course_category_model.freezed.dart';
part 'lms_course_category_model.g.dart';

@freezed
abstract class LmsCourseCategoryModel with _$LmsCourseCategoryModel {
  const factory LmsCourseCategoryModel({
    required String id,
    required String name,
    String? description,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _LmsCourseCategoryModel;

  factory LmsCourseCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$LmsCourseCategoryModelFromJson(json);
}
