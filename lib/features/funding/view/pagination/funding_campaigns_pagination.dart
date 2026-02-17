import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/funding/model/funding_model.dart';
import 'package:naija_impact/features/funding/repo/funding_repo.dart';

@injectable
class FundingCampaignsPagination extends CustomPagination<FundingModel> {
  FundingCampaignsPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final FundingRepo _repository;

  @override
  Future<List<FundingModel>> fetchPage(int pageKey, int pageSize) async {
    final result = await _repository
        .getFundingsByType(
          fundingType: FundingType.campaign,
          offset: computeOffset(pageKey, pageSize),
          limit: pageSize,
        )
        .run();

    return result.fold(
      (failure) => throw Exception(failure.message),
      (list) => list,
    );
  }
}
