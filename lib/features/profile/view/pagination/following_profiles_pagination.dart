import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/profile/repo/profile_repo.dart';

@injectable
class FollowingProfilesPagination extends CustomPagination<ProfileModel> {
  FollowingProfilesPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final ProfileRepo _repository;

  String? _userId;

  String? get userId => _userId;
  set userId(String value) => _userId = value;

  @override
  Future<List<ProfileModel>> fetchPage(int pageKey, int pageSize) async {
    if (_userId == null) return [];

    final queryParams = HashMap<String, dynamic>()
      ..['user_id'] = _userId
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    final result = await _repository.getFollowingProfiles(queryParams).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
