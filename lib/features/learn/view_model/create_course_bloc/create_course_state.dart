part of 'create_course_bloc.dart';

@freezed
sealed class CreateCourseState with _$CreateCourseState {
  const factory CreateCourseState({
    @Default(false) bool isSubmitting,
    @Default(false) bool isSubmitted,
    @Default(false) bool isSearchingCategories,
    @Default([]) List<LmsCourseCategoryModel> searchedCategories,
    @Default(false) bool isLoadingCategories,
    @Default([]) List<LmsCourseCategoryModel> categories,
    @Default(false) bool showErrorMessage,
    String? titleError,
    String? categoryError,
    String? amountError,
    String? descriptionError,
    String? coverImageError,
    String? failureMessage,
    LmsCourseModel? course,
  }) = _CreateCourseState;
}
