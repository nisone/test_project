import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/post/repo/post_repo.dart';

@injectable
class FeedPostsPagination extends CustomPagination<PostModel> {
  FeedPostsPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final PostRepo _repository;
  String? _searchQuery;

  void setSearchQuery(String searchQuery) {
    _searchQuery = searchQuery;
  }

  @override
  Future<List<PostModel>> fetchPage(int pageKey, int pageSize) async {
    final params = HashMap<String, dynamic>()
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    if (_searchQuery != null) {
      params['search_query'] = _searchQuery!;
    }

    final result = await _repository.getFeedPosts(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
