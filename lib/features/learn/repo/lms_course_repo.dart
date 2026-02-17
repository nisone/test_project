import 'dart:collection';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/error/failure.dart';
import 'package:naija_impact/features/learn/model/lms_course_category_model.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class LmsCourseRepo {
  TaskEither<Failure, LmsCourseModel> createCourse(
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, LmsCourseModel> updateCourse(
    String courseId,
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, Unit> deleteCourse(String courseId);
  TaskEither<Failure, LmsCourseModel> getCourse(String courseId);
  TaskEither<Failure, List<LmsCourseModel>> getCourses(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, List<LmsCourseModel>> getUserCourses(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, List<LmsCourseModel>> getEnrolledCourses(
    HashMap<String, dynamic> params,
  );
  TaskEither<Failure, Unit> enrollInCourse(String courseId);
  TaskEither<Failure, Unit> unenrollFromCourse(String courseId);
  TaskEither<Failure, List<LmsCourseCategoryModel>> getCategories();
  TaskEither<Failure, LmsCourseCategoryModel> createCategory(
    HashMap<String, dynamic> data,
  );
  TaskEither<Failure, List<LmsCourseCategoryModel>> searchCategories(
    String query,
  );
  TaskEither<Failure, Unit> purchaseCourse({
    required String courseId,
    required double amount,
  });
  TaskEither<Failure, List<LmsCourseModel>> getCoursesByName(
    HashMap<String, dynamic> params,
  );
}

@Injectable(as: LmsCourseRepo)
class LmsCourseRepoImpl implements LmsCourseRepo {
  LmsCourseRepoImpl({required SupabaseClient client}) : _client = client;

  final SupabaseClient _client;

  String? get _currentUserId => _client.auth.currentUser?.id;

  @override
  TaskEither<Failure, LmsCourseModel> createCourse(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.lmsCoursesTable)
            .insert(data)
            .select()
            .single();

        final courseId = response['id'] as String;

        final detailResponse = await _client
            .from(DatabaseConstants.lmsCoursesDetailView)
            .select()
            .eq('id', courseId)
            .single();

        return LmsCourseModel.fromJson(detailResponse);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, LmsCourseModel> updateCourse(
    String courseId,
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.lmsCoursesTable)
            .update(data)
            .eq('id', courseId)
            .eq('user_id', _currentUserId!);

        final response = await _client
            .from(DatabaseConstants.lmsCoursesDetailView)
            .select()
            .eq('id', courseId)
            .single();

        return LmsCourseModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> deleteCourse(String courseId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.lmsCoursesTable)
            .delete()
            .eq('id', courseId)
            .eq('user_id', _currentUserId!);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, LmsCourseModel> getCourse(String courseId) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.lmsCoursesDetailView)
            .select()
            .eq('id', courseId)
            .single();

        return LmsCourseModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<LmsCourseModel>> getCourses(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;
        final categoryId = params['category_id'] as String?;
        final isFree = params['is_free'] as bool?;

        var query = _client
            .from(DatabaseConstants.lmsCoursesDetailView)
            .select();

        if (categoryId != null) {
          query = query.eq('category_id', categoryId);
        }

        if (isFree != null) {
          query = query.eq('is_free', isFree);
        }

        final response = await query
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return response.map(LmsCourseModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<LmsCourseModel>> getUserCourses(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final userId = params['user_id'] as String;
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;

        final response = await _client
            .from(DatabaseConstants.lmsCoursesDetailView)
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return response.map(LmsCourseModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<LmsCourseModel>> getEnrolledCourses(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        // final userId = params['user_id'] as String;
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;

        final response = await _client
            .from(DatabaseConstants.lmsCoursesDetailView)
            .select()
            .eq('auth_user_enrolled', true)
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return response.map(LmsCourseModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> enrollInCourse(String courseId) {
    return TaskEither.tryCatch(
      () async {
        await _client.from(DatabaseConstants.lmsCoursesEnrollmentTable).insert({
          'course_id': courseId,
          'user_id': _currentUserId,
        });
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> unenrollFromCourse(String courseId) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.lmsCoursesEnrollmentTable)
            .delete()
            .eq('course_id', courseId)
            .eq('user_id', _currentUserId!);
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<LmsCourseCategoryModel>> getCategories() {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.lmsCoursesCategoriesTable)
            .select()
            .order('name', ascending: true);

        return response.map(LmsCourseCategoryModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, LmsCourseCategoryModel> createCategory(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.lmsCoursesCategoriesTable)
            .insert(data)
            .select()
            .single();

        return LmsCourseCategoryModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<LmsCourseCategoryModel>> searchCategories(
    String query,
  ) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.lmsCoursesCategoriesTable)
            .select()
            .ilike('name', '%$query%')
            .order('name', ascending: true)
            .limit(10);

        return response.map(LmsCourseCategoryModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> purchaseCourse({
    required String courseId,
    required double amount,
  }) {
    return TaskEither.tryCatch(
      () async {
        await _client.rpc<void>(
          'purchase_course',
          params: {
            'p_course_id': courseId,
            'p_amount': amount,
          },
        );
        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<LmsCourseModel>> getCoursesByName(
    HashMap<String, dynamic> params,
  ) {
    return TaskEither.tryCatch(
      () async {
        final query = params['query'] as String;
        final limit = params['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = params['offset'] as int? ?? 0;

        final response = await _client
            .from(DatabaseConstants.lmsCoursesDetailView)
            .select()
            .or('title.ilike.%$query%,description.ilike.%$query%')
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return response.map(LmsCourseModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }
}
