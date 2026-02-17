part of 'create_course_bloc.dart';

@freezed
sealed class CreateCourseEvent with _$CreateCourseEvent {
  const factory CreateCourseEvent.createCourse({
    required HashMap<String, dynamic> data,
    File? coverImageFile,
    File? videoFile,
  }) = _CreateCourse;

  const factory CreateCourseEvent.updateCourse({
    required String courseId,
    required HashMap<String, dynamic> data,
    File? coverImageFile,
    File? videoFile,
    String? removedCoverImageUrl,
    String? removedVideoUrl,
  }) = _UpdateCourse;

  const factory CreateCourseEvent.searchCategories(String query) =
      _SearchCategories;

  const factory CreateCourseEvent.clearSearchedCategories() =
      _ClearSearchedCategories;

  const factory CreateCourseEvent.getCategories() = _GetCategories;

  const factory CreateCourseEvent.validateTitle(String title) = _ValidateTitle;

  const factory CreateCourseEvent.validateCategory(String category) =
      _ValidateCategory;

  const factory CreateCourseEvent.validateAmount({
    required String amount,
    required bool isFree,
  }) = _ValidateAmount;

  const factory CreateCourseEvent.validateDescription(String description) =
      _ValidateDescription;

  const factory CreateCourseEvent.validateCoverImage({required bool hasImage}) =
      _ValidateCoverImage;

  const factory CreateCourseEvent.setShowErrorMessage() = _SetShowErrorMessage;

  const factory CreateCourseEvent.clearValidationErrors() =
      _ClearValidationErrors;

  const factory CreateCourseEvent.setCourse(LmsCourseModel course) = _SetCourse;
}
