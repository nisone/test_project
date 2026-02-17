import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/profile/repo/profile_repo.dart';

@injectable
class SearchProfilesPagination extends CustomPagination<ProfileModel>
    with SearchMixin<ProfileModel> {
  SearchProfilesPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final ProfileRepo _repository;

  @override
  Future<List<ProfileModel>> fetchPage(int pageKey, int pageSize) async {
    if (searchQuery == null || searchQuery!.isEmpty) return [];

    final queryParams = HashMap<String, dynamic>()
      ..['query'] = searchQuery
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    final result = await _repository.getProfilesByName(queryParams).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
