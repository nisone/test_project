import 'dart:collection';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/failure/failure.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/search/model/search_result_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class SearchRepo {
  /// Search across posts, users and lms_courses
  /// Returns a list of search results ordered by relevance..
  TaskEither<Failure, List<SearchResultModel>> search(
    String query, {
    int limit = 20,
  });
  TaskEither<Failure, List<ProfileModel>> getFilteredProfiles(
    HashMap<String, dynamic> query,
  );
  TaskEither<Failure, List<PostModel>> getFilteredPosts(
    HashMap<String, dynamic> query,
  );
  TaskEither<Failure, List<LmsCourseModel>> getFilteredLmsCourses(
    HashMap<String, dynamic> query,
  );
}

@LazySingleton(as: SearchRepo)
class SearchRepoImpl implements SearchRepo {
  final SupabaseClient _supabase;

  SearchRepoImpl(this._supabase);

  @override
  TaskEither<Failure, List<SearchResultModel>> search(
    String query, {
    int limit = 20,
  }) {
    return TaskEither.tryCatch(
      () async {
        final response = await _supabase.rpc(
          'search_all',
          params: {
            'search_query': query,
            'result_limit': limit,
          },
        );

        final results = (response as List)
            .map(
              (item) =>
                  SearchResultModel.fromJson(item as Map<String, dynamic>),
            )
            .toList();

        return results;
      },
      (error, stackTrace) {
        if (error is PostgrestException) {
          return Failure.unknown(
            message: error.message,
            stackTrace: stackTrace,
          );
        }
        return Failure.unknown(
          message: error.toString(),
          stackTrace: stackTrace,
        );
      },
    );
  }

  @override
  TaskEither<Failure, List<LmsCourseModel>> getFilteredLmsCourses(
    HashMap<String, dynamic> query,
  ) {
    return TaskEither.tryCatch(
      () async {
        final limit = query['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = query['offset'] as int? ?? 0;
        final response = await _supabase
            .from(DatabaseConstants.userDetailView)
            .select()
            .or(
              '''username.ilike.%${query['search']}.ilike.%${query['search']}%, fullname.ilike.%${query['search']}%''',
            )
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
  TaskEither<Failure, List<PostModel>> getFilteredPosts(
    HashMap<String, dynamic> query,
  ) {
    return TaskEither.tryCatch(
      () async {
        final limit = query['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = query['offset'] as int? ?? 0;
        final response = await _supabase
            .from(DatabaseConstants.postDetailView)
            .select()
            .or(
              '''title.ilike.%${query['search']}.ilike.%${query['search']}%, description.ilike.%${query['search']}%''',
            )
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);
        return response.map(PostModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<ProfileModel>> getFilteredProfiles(
    HashMap<String, dynamic> query,
  ) {
    return TaskEither.tryCatch(
      () async {
        final limit = query['limit'] as int? ?? DatabaseConstants.pageSize;
        final offset = query['offset'] as int? ?? 0;
        final response = await _supabase
            .from(DatabaseConstants.userDetailView)
            .select()
            .or(
              '''username.ilike.%${query['search']}.ilike.%${query['search']}%, fullname.ilike.%${query['search']}%''',
            )
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);
        return response.map(ProfileModel.fromJson).toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }
}
