import 'dart:collection';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/service/model/service_category.dart';
import 'package:naija_impact/features/service/model/service_model.dart';
import 'package:naija_impact/features/service/repo/service_repo.dart';

@injectable
class ServicesPagination extends CustomPagination<ServiceModel> {
  ServicesPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final ServiceRepo _repository;
  String? _categoryName;
  ServiceType? _categoryType;

  // String? get categoryName => _categoryName;
  // set categoryName(String? value) => _categoryName = value;

  ServiceType? get categoryType => _categoryType;
  set categoryType(ServiceType? value) => _categoryType = value;

  @override
  Future<List<ServiceModel>> fetchPage(int pageKey, int pageSize) async {
    final params = HashMap<String, dynamic>()
      ..['offset'] = computeOffset(pageKey, pageSize)
      ..['limit'] = pageSize
      // ..['category_name'] = _categoryName
      ..['category_type'] = _categoryType;

    final result = await _repository.getServices(params).run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
