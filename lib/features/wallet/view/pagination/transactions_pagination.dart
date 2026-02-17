import 'dart:developer';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/core.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/wallet/model/transaction_model.dart';
import 'package:naija_impact/features/wallet/repository/wallet_repository.dart';

@injectable
class TransactionsPagination extends CustomPagination<TransactionModel> {
  TransactionsPagination(
    this._repository,
  ) : super(firstPageKey: 1, pageSize: DatabaseConstants.pageSize);

  final WalletRepo _repository;

  @override
  Future<List<TransactionModel>> fetchPage(int pageKey, int pageSize) async {
    final result = await _repository
        .getTransactions(
          userId: sessionNotifier.value!.user.id,
          limit: pageSize,
          offset: computeOffset(pageKey, pageSize),
        )
        .run();

    return result.fold(
      (failure) {
        log(failure.message, error: failure);
        throw Exception(failure.message);
      },
      (list) => list,
    );
  }
}
