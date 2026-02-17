part of 'course_bloc.dart';

@freezed
class CourseEvent with _$CourseEvent {
  const factory CourseEvent.createCourse({
    required HashMap<String, dynamic> data,
  }) = _CreateCourse;

  const factory CourseEvent.updateCourse({
    required String courseId,
    required HashMap<String, dynamic> data,
  }) = _UpdateCourse;

  const factory CourseEvent.deleteCourse(
    String courseId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _DeleteCourse;

  const factory CourseEvent.getCourse(String courseId) = _GetCourse;

  const factory CourseEvent.enrollInCourse(
    String courseId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _EnrollInCourse;

  const factory CourseEvent.unenrollFromCourse(
    String courseId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _UnenrollFromCourse;

  const factory CourseEvent.getCategories() = _GetCategories;

  const factory CourseEvent.createCategory({
    required HashMap<String, dynamic> data,
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _CreateCategory;

  const factory CourseEvent.purchaseAndEnroll({
    required String courseId,
    required double amount,
    required String pin,
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
    VoidCallback? onInsufficientBalance,
    VoidCallback? onPinError,
  }) = _PurchaseAndEnroll;
}
