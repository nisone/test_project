import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/service/model/service_model.dart';
import 'package:naija_impact/features/service/repo/service_repo.dart';

@injectable
class UserServicesPagination extends CustomPagination<ServiceModel> {
  UserServicesPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final ServiceRepo _repository;

  String? _userId;

  String? get userId => _userId;
  set userId(String? value) => _userId = value;

  @override
  Future<List<ServiceModel>> fetchPage(int pageKey, int pageSize) async {
    if (_userId == null) return [];

    final params = HashMap<String, dynamic>()
      ..['user_id'] = _userId
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize;

    final result = await _repository.getUserServices(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
