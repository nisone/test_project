import 'dart:collection';
import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/services/foreground_task/forground_task_service.dart';
import 'package:naija_impact/features/learn/model/lms_course_category_model.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/repo/lms_course_repo.dart';

part 'create_course_event.dart';
part 'create_course_state.dart';
part 'create_course_bloc.freezed.dart';

@injectable
class CreateCourseBloc extends Bloc<CreateCourseEvent, CreateCourseState> {
  CreateCourseBloc(
    this._foregroundTaskService,
    this._courseRepo,
  ) : super(const CreateCourseState()) {
    on<_CreateCourse>(_onCreateCourse);
    on<_UpdateCourse>(_onUpdateCourse);
    on<_SearchCategories>(_onSearchCategories);
    on<_ClearSearchedCategories>(_onClearSearchedCategories);
    on<_GetCategories>(_onGetCategories);
    on<_ValidateTitle>(_onValidateTitle);
    on<_ValidateCategory>(_onValidateCategory);
    on<_ValidateAmount>(_onValidateAmount);
    on<_ValidateDescription>(_onValidateDescription);
    on<_ValidateCoverImage>(_onValidateCoverImage);
    on<_SetShowErrorMessage>(_onSetShowErrorMessage);
    on<_ClearValidationErrors>(_onClearValidationErrors);
    on<_SetCourse>(_onSetCourse);
  }

  final ForegroundTaskService _foregroundTaskService;
  final LmsCourseRepo _courseRepo;

  Future<void> _onCreateCourse(
    _CreateCourse event,
    Emitter<CreateCourseState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true));
    log('CreateCourseBloc: Starting course creation...');

    try {
      await _foregroundTaskService.startForegroundTask();
      log('CreateCourseBloc: Foreground task service started');

      final courseData = <String, dynamic>{
        ...event.data,
      };

      // Convert File to path for the background isolate
      if (event.coverImageFile != null) {
        courseData['cover_image_file'] = event.coverImageFile!.path;
        log('CreateCourseBloc: Added cover image file');
      }

      if (event.videoFile != null) {
        courseData['video_file'] = event.videoFile!.path;
        log('CreateCourseBloc: Added video file');
      }

      log('CreateCourseBloc: Sending data to task handler...');
      _foregroundTaskService.sendDataToTask({
        'action': 'createCourse',
        'course_data': courseData,
      });

      log('CreateCourseBloc: Data sent successfully');
      emit(state.copyWith(isSubmitting: false, isSubmitted: true));
    } catch (e, stackTrace) {
      log('CreateCourseBloc: Error creating course: $e\n$stackTrace');
      emit(
        state.copyWith(
          isSubmitting: false,
          failureMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onUpdateCourse(
    _UpdateCourse event,
    Emitter<CreateCourseState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true));

    try {
      await _foregroundTaskService.startForegroundTask();

      final courseData = <String, dynamic>{
        'course_id': event.courseId,
        ...event.data,
      };

      if (event.coverImageFile != null) {
        courseData['cover_image_file'] = event.coverImageFile!.path;
      }

      if (event.videoFile != null) {
        courseData['video_file'] = event.videoFile!.path;
      }

      // Add removed media URLs for deletion
      if (event.removedCoverImageUrl != null) {
        courseData['removed_cover_image_url'] = event.removedCoverImageUrl;
      }

      if (event.removedVideoUrl != null) {
        courseData['removed_video_url'] = event.removedVideoUrl;
      }

      _foregroundTaskService.sendDataToTask({
        'action': 'updateCourse',
        'course_data': courseData,
      });

      emit(state.copyWith(isSubmitting: false, isSubmitted: true));
    } catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          failureMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onSearchCategories(
    _SearchCategories event,
    Emitter<CreateCourseState> emit,
  ) async {
    emit(state.copyWith(isSearchingCategories: true));

    final result = await _courseRepo.searchCategories(event.query).run();
    result.match(
      (failure) {
        emit(
          state.copyWith(
            isSearchingCategories: false,
            searchedCategories: [],
          ),
        );
      },
      (categories) {
        emit(
          state.copyWith(
            isSearchingCategories: false,
            searchedCategories: categories,
          ),
        );
      },
    );
  }

  void _onClearSearchedCategories(
    _ClearSearchedCategories event,
    Emitter<CreateCourseState> emit,
  ) {
    emit(state.copyWith(searchedCategories: []));
  }

  Future<void> _onGetCategories(
    _GetCategories event,
    Emitter<CreateCourseState> emit,
  ) async {
    emit(state.copyWith(isLoadingCategories: true));

    final result = await _courseRepo.getCategories().run();
    result.match(
      (failure) {
        emit(
          state.copyWith(
            isLoadingCategories: false,
            categories: [],
          ),
        );
      },
      (categories) {
        emit(
          state.copyWith(
            isLoadingCategories: false,
            categories: categories,
          ),
        );
      },
    );
  }

  void _onValidateTitle(
    _ValidateTitle event,
    Emitter<CreateCourseState> emit,
  ) {
    String? error;
    if (event.title.trim().isEmpty) {
      error = 'Title is required';
    } else if (event.title.trim().length < 3) {
      error = 'Title must be at least 3 characters';
    }
    emit(state.copyWith(titleError: error));
  }

  void _onValidateCategory(
    _ValidateCategory event,
    Emitter<CreateCourseState> emit,
  ) {
    String? error;
    if (event.category.trim().isEmpty) {
      error = 'Category is required';
    }
    emit(state.copyWith(categoryError: error));
  }

  void _onValidateAmount(
    _ValidateAmount event,
    Emitter<CreateCourseState> emit,
  ) {
    String? error;
    if (!event.isFree) {
      if (event.amount.trim().isEmpty) {
        error = 'Amount is required for paid courses';
      } else {
        final parsed = double.tryParse(event.amount.replaceAll(',', ''));
        if (parsed == null || parsed <= 0) {
          error = 'Please enter a valid amount';
        }
      }
    }
    emit(state.copyWith(amountError: error));
  }

  void _onValidateDescription(
    _ValidateDescription event,
    Emitter<CreateCourseState> emit,
  ) {
    String? error;
    if (event.description.trim().isEmpty) {
      error = 'Description is required';
    } else if (event.description.trim().length < 10) {
      error = 'Description must be at least 10 characters';
    }
    emit(state.copyWith(descriptionError: error));
  }

  void _onValidateCoverImage(
    _ValidateCoverImage event,
    Emitter<CreateCourseState> emit,
  ) {
    String? error;
    if (!event.hasImage) {
      error = 'Cover image is required';
    }
    emit(state.copyWith(coverImageError: error));
  }

  void _onSetShowErrorMessage(
    _SetShowErrorMessage event,
    Emitter<CreateCourseState> emit,
  ) {
    emit(state.copyWith(showErrorMessage: true));
  }

  void _onClearValidationErrors(
    _ClearValidationErrors event,
    Emitter<CreateCourseState> emit,
  ) {
    emit(
      state.copyWith(
        titleError: null,
        categoryError: null,
        amountError: null,
        descriptionError: null,
        coverImageError: null,
        failureMessage: null,
        showErrorMessage: false,
        isSubmitted: false,
      ),
    );
  }

  void _onSetCourse(
    _SetCourse event,
    Emitter<CreateCourseState> emit,
  ) {
    emit(state.copyWith(course: event.course));
  }
}
