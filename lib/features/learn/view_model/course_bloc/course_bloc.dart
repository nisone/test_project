import 'dart:async';
import 'dart:collection';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/features/learn/model/lms_course_category_model.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/repo/lms_course_repo.dart';
import 'package:naija_impact/features/learn/view/pagination/courses_pagination.dart';
import 'package:naija_impact/features/wallet/repository/wallet_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'course_event.dart';
part 'course_state.dart';
part 'course_bloc.freezed.dart';

@injectable
class CourseBloc extends Bloc<CourseEvent, CourseState> {
  CourseBloc(
    this.coursesPagination,
    this.userCoursesPagination,
    this.enrolledCoursesPagination,
    this.coursesByNamePagination,
    this._courseRepo,
    this._walletRepo,
    this._supabaseClient,
  ) : super(const CourseState()) {
    _registerEventHandlers();
  }

  final CoursesPagination coursesPagination;
  final UserCoursesPagination userCoursesPagination;
  final EnrolledCoursesPagination enrolledCoursesPagination;
  final CoursesByNamePagination coursesByNamePagination;
  final LmsCourseRepo _courseRepo;
  final WalletRepo _walletRepo;
  final SupabaseClient _supabaseClient;

  String? get _currentUserId => _supabaseClient.auth.currentUser?.id;

  void _registerEventHandlers() {
    on<_CreateCourse>(_onCreateCourse, transformer: droppable());
    on<_UpdateCourse>(_onUpdateCourse, transformer: droppable());
    on<_DeleteCourse>(_onDeleteCourse, transformer: droppable());
    on<_GetCourse>(_onGetCourse, transformer: restartable());
    on<_EnrollInCourse>(_onEnrollInCourse, transformer: droppable());
    on<_UnenrollFromCourse>(_onUnenrollFromCourse, transformer: droppable());
    on<_GetCategories>(_onGetCategories, transformer: droppable());
    on<_CreateCategory>(_onCreateCategory, transformer: droppable());
    on<_PurchaseAndEnroll>(_onPurchaseAndEnroll, transformer: droppable());
  }

  Future<void> _onCreateCourse(
    _CreateCourse event,
    Emitter<CourseState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _courseRepo.createCourse(event.data).run();
    result.match(
      (failure) {
        emit(
          state.copyWith(
            status: CommonStateStatus.failure,
            failureMessage: failure.message,
          ),
        );
      },
      (course) {
        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            course: course,
          ),
        );
      },
    );
  }

  Future<void> _onUpdateCourse(
    _UpdateCourse event,
    Emitter<CourseState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _courseRepo
        .updateCourse(event.courseId, event.data)
        .run();
    result.match(
      (failure) {
        emit(
          state.copyWith(
            status: CommonStateStatus.failure,
            failureMessage: failure.message,
          ),
        );
      },
      (course) {
        updateCourseInPaginatedLists(
          courseId: event.courseId,
          updateFn: (_) => course,
        );
        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            course: course,
          ),
        );
      },
    );
  }

  Future<void> _onDeleteCourse(
    _DeleteCourse event,
    Emitter<CourseState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _courseRepo.deleteCourse(event.courseId).run();
    result.match(
      (failure) {
        event.onFailure?.call();
        emit(
          state.copyWith(
            status: CommonStateStatus.failure,
            failureMessage: failure.message,
          ),
        );
      },
      (_) {
        removeCourseFromPaginatedLists(event.courseId);
        event.onSuccess?.call();
        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            course: null,
          ),
        );
      },
    );
  }

  Future<void> _onGetCourse(
    _GetCourse event,
    Emitter<CourseState> emit,
  ) async {
    emit(state.copyWith(status: CommonStateStatus.loading));

    final result = await _courseRepo.getCourse(event.courseId).run();
    result.match(
      (failure) {
        emit(
          state.copyWith(
            status: CommonStateStatus.failure,
            failureMessage: failure.message,
          ),
        );
      },
      (course) {
        emit(
          state.copyWith(
            status: CommonStateStatus.success,
            course: course,
          ),
        );
      },
    );
  }

  Future<void> _onEnrollInCourse(
    _EnrollInCourse event,
    Emitter<CourseState> emit,
  ) async {
    emit(state.copyWith(isEnrollmentLoading: true));

    // Optimistic update
    updateCourseInPaginatedLists(
      courseId: event.courseId,
      updateFn: (course) => course.copyWith(authUserEnrolled: true),
    );

    final result = await _courseRepo.enrollInCourse(event.courseId).run();
    result.match(
      (failure) {
        // Revert optimistic update
        updateCourseInPaginatedLists(
          courseId: event.courseId,
          updateFn: (course) => course.copyWith(authUserEnrolled: false),
        );
        event.onFailure?.call();
        emit(
          state.copyWith(
            isEnrollmentLoading: false,
            failureMessage: failure.message,
          ),
        );
      },
      (_) {
        event.onSuccess?.call();
        emit(state.copyWith(isEnrollmentLoading: false));
      },
    );
  }

  Future<void> _onUnenrollFromCourse(
    _UnenrollFromCourse event,
    Emitter<CourseState> emit,
  ) async {
    emit(state.copyWith(isEnrollmentLoading: true));

    // Optimistic update
    updateCourseInPaginatedLists(
      courseId: event.courseId,
      updateFn: (course) => course.copyWith(authUserEnrolled: false),
    );

    final result = await _courseRepo.unenrollFromCourse(event.courseId).run();
    result.match(
      (failure) {
        // Revert optimistic update
        updateCourseInPaginatedLists(
          courseId: event.courseId,
          updateFn: (course) => course.copyWith(authUserEnrolled: true),
        );
        event.onFailure?.call();
        emit(
          state.copyWith(
            isEnrollmentLoading: false,
            failureMessage: failure.message,
          ),
        );
      },
      (_) {
        event.onSuccess?.call();
        emit(state.copyWith(isEnrollmentLoading: false));
      },
    );
  }

  Future<void> _onGetCategories(
    _GetCategories event,
    Emitter<CourseState> emit,
  ) async {
    final result = await _courseRepo.getCategories().run();
    result.match(
      (failure) {
        emit(
          state.copyWith(
            failureMessage: failure.message,
          ),
        );
      },
      (categories) {
        emit(state.copyWith(categories: categories));
      },
    );
  }

  Future<void> _onCreateCategory(
    _CreateCategory event,
    Emitter<CourseState> emit,
  ) async {
    final result = await _courseRepo.createCategory(event.data).run();
    result.match(
      (failure) {
        event.onFailure?.call();
      },
      (category) {
        emit(state.copyWith(categories: [...state.categories, category]));
        event.onSuccess?.call();
      },
    );
  }

  Future<void> _onPurchaseAndEnroll(
    _PurchaseAndEnroll event,
    Emitter<CourseState> emit,
  ) async {
    emit(state.copyWith(isEnrollmentLoading: true));

    // 1. Verify PIN
    final pinResult = await _walletRepo
        .verifyPin(
          userId: _currentUserId!,
          pin: event.pin,
        )
        .run();

    final pinValid = pinResult.fold(
      (failure) => false,
      (isValid) => isValid,
    );

    if (!pinValid) {
      event.onPinError?.call();
      emit(state.copyWith(isEnrollmentLoading: false));
      return;
    }

    // 2. Purchase course (this handles wallet debit + enrollment atomically)
    final result = await _courseRepo
        .purchaseCourse(
          courseId: event.courseId,
          amount: event.amount,
        )
        .run();

    result.match(
      (failure) {
        if (failure.message.contains('Insufficient')) {
          event.onInsufficientBalance?.call();
        } else {
          event.onFailure?.call();
        }
        emit(
          state.copyWith(
            isEnrollmentLoading: false,
            failureMessage: failure.message,
          ),
        );
      },
      (_) {
        // Update course in paginated lists to show enrolled
        updateCourseInPaginatedLists(
          courseId: event.courseId,
          updateFn: (course) => course.copyWith(authUserEnrolled: true),
        );
        event.onSuccess?.call();
        emit(state.copyWith(isEnrollmentLoading: false));
      },
    );
  }

  void updateCourseInPaginatedLists({
    required String courseId,
    required LmsCourseModel Function(LmsCourseModel) updateFn,
  }) {
    // Update in courses pagination
    coursesPagination.updateFast(
      (c) => c.id == courseId,
      updateFn,
    );

    // Update in user courses pagination
    userCoursesPagination.updateFast(
      (c) => c.id == courseId,
      updateFn,
    );

    // Update in courses by name pagination (search results)
    coursesByNamePagination.updateFast(
      (c) => c.id == courseId,
      updateFn,
    );
  }

  void removeCourseFromPaginatedLists(String courseId) {
    coursesPagination.removeFast((course) => course.id == courseId);
    userCoursesPagination.removeFast((course) => course.id == courseId);
    coursesByNamePagination.removeFast((course) => course.id == courseId);
  }

  void addCourseToPagination(LmsCourseModel course) {
    coursesPagination.addFast(course, atIndex: 0);
  }
}
