import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:naija_impact/features/funding/model/funding_model.dart';
import 'package:naija_impact/features/wallet/model/transaction_model.dart';

part 'funding_transaction_model.freezed.dart';
part 'funding_transaction_model.g.dart';

@freezed
abstract class FundingTransactionModel with _$FundingTransactionModel {
  const factory FundingTransactionModel({
    required String id,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'funding_id') required String fundingId,
    @JsonKey(name: 'funding_type') required FundingType fundingType,
    required double amount,
    required String reference,
    @JsonKey(name: 'transaction_status')
    required TransactionStatus transactionStatus,
  }) = _FundingTransactionModel;

  factory FundingTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$FundingTransactionModelFromJson(json);
}
