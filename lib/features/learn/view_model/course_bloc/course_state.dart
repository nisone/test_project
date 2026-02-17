part of 'course_bloc.dart';

@freezed
sealed class CourseState with _$CourseState {
  const factory CourseState({
    @Default(CommonStateStatus.initial) CommonStateStatus status,
    LmsCourseModel? course,
    @Default([]) List<LmsCourseCategoryModel> categories,
    String? failureMessage,
    @Default(false) bool isEnrollmentLoading,
  }) = _CourseState;
}
