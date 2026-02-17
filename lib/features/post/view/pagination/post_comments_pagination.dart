import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/post/model/post_comment_model.dart';
import 'package:naija_impact/features/post/repo/post_comment_repo.dart';

@injectable
class PostCommentsPagination extends CustomPagination<PostCommentModel> {
  PostCommentsPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final PostCommentRepo _repository;

  String? _postId;
  String? previousPostId;

  String? get postId => _postId;
  set postId(String? value) => _postId = value;
  void setPreviousPostId(String id) {
    previousPostId = id;
  }

  @override
  Future<List<PostCommentModel>> fetchPage(int pageKey, int pageSize) async {
    if (_postId == null) return [];

    final params = HashMap<String, dynamic>()
      ..['post_id'] = _postId
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    final result = await _repository.getPostComments(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
