import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/search/repo/search_repo.dart';

@injectable
class FilterProfilePagination extends CustomPagination<ProfileModel> {
  FilterProfilePagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final SearchRepo _repository;

  String? searchQuery;

  @override
  Future<List<ProfileModel>> fetchPage(int pageKey, int pageSize) async {
    if (searchQuery == null) return [];

    final params = HashMap<String, dynamic>()
      ..['search'] = searchQuery
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    final result = await _repository.getFilteredProfiles(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
