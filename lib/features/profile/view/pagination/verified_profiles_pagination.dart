import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/profile/repo/profile_repo.dart';

@injectable
class VerifiedProfilesPagination extends CustomPagination<ProfileModel> {
  VerifiedProfilesPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final ProfileRepo _repository;

  @override
  Future<List<ProfileModel>> fetchPage(int pageKey, int pageSize) async {
    final queryParams = HashMap<String, dynamic>()
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    final result = await _repository.getVerifiedProfiles(queryParams).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
