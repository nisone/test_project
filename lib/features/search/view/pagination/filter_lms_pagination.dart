import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/search/repo/search_repo.dart';

@injectable
class FilterLmsPagination extends CustomPagination<LmsCourseModel> {
  FilterLmsPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final SearchRepo _repository;

  String? searchQuery;

  @override
  Future<List<LmsCourseModel>> fetchPage(int pageKey, int pageSize) async {
    if (searchQuery == null) return [];

    final params = HashMap<String, dynamic>()
      ..['search'] = searchQuery
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    final result = await _repository.getFilteredLmsCourses(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
