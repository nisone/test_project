import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/repo/lms_course_repo.dart';

@injectable
class CoursesPagination extends CustomPagination<LmsCourseModel> {
  CoursesPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final LmsCourseRepo _repository;

  String? _categoryId;
  bool? _isFree;

  String? get categoryId => _categoryId;
  bool? get isFree => _isFree;

  void setCategoryFilter(String? categoryId) {
    if (categoryId == _categoryId) return;
    _categoryId = categoryId;
    pagingController.refresh();
  }

  void setFreeFilter({bool? isFree}) {
    if (isFree == _isFree) return;
    _isFree = isFree;
    pagingController.refresh();
  }

  void clearFilters() {
    _categoryId = null;
    _isFree = null;
    pagingController.refresh();
  }

  @override
  Future<List<LmsCourseModel>> fetchPage(int pageKey, int pageSize) async {
    final params = HashMap<String, dynamic>()
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    if (_categoryId != null) {
      params['category_id'] = _categoryId;
    }

    if (_isFree != null) {
      params['is_free'] = _isFree;
    }

    final result = await _repository.getCourses(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}

@injectable
class UserCoursesPagination extends CustomPagination<LmsCourseModel> {
  UserCoursesPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final LmsCourseRepo _repository;

  String? _userId;

  String? get userId => _userId;

  void setUserId(String userId) {
    if (userId == _userId) return;
    _userId = userId;
    pagingController.refresh();
  }

  @override
  Future<List<LmsCourseModel>> fetchPage(int pageKey, int pageSize) async {
    if (_userId == null) {
      return [];
    }

    final params = HashMap<String, dynamic>()
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize
      ..['user_id'] = _userId;

    final result = await _repository.getUserCourses(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}

@injectable
class EnrolledCoursesPagination extends CustomPagination<LmsCourseModel> {
  EnrolledCoursesPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final LmsCourseRepo _repository;

  String? _userId;

  String? get userId => _userId;

  void setUserId(String userId) {
    if (userId == _userId) return;
    _userId = userId;
    pagingController.refresh();
  }

  @override
  Future<List<LmsCourseModel>> fetchPage(int pageKey, int pageSize) async {
    // if (_userId == null) {
    //   return [];
    // }

    final params = HashMap<String, dynamic>()
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize
      ..['user_id'] = _userId;

    final result = await _repository.getEnrolledCourses(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}

@injectable
class CoursesByNamePagination extends CustomPagination<LmsCourseModel> {
  CoursesByNamePagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final LmsCourseRepo _repository;

  String? _searchQuery;

  String? get searchQuery => _searchQuery;

  void setSearchQuery(String query) {
    _searchQuery = query;
    refresh();
  }

  @override
  Future<List<LmsCourseModel>> fetchPage(int pageKey, int pageSize) async {
    if (_searchQuery == null || _searchQuery!.isEmpty) return [];

    final queryParams = HashMap<String, dynamic>()
      ..['query'] = _searchQuery
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    final result = await _repository.getCoursesByName(queryParams).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
