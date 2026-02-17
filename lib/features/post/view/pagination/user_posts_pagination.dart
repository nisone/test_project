import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/post/repo/post_repo.dart';

@injectable
class UserPostsPagination extends CustomPagination<PostModel> {
  UserPostsPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final PostRepo _repository;

  String? _userId;

  String? get userId => _userId;
  set userId(String? value) => _userId = value;

  @override
  Future<List<PostModel>> fetchPage(int pageKey, int pageSize) async {
    if (_userId == null) return [];

    final params = HashMap<String, dynamic>()
      ..['user_id'] = _userId
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    final result = await _repository.getUserPosts(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
