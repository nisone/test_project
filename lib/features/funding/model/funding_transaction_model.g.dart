// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'funding_transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FundingTransactionModel _$FundingTransactionModelFromJson(
  Map<String, dynamic> json,
) => _FundingTransactionModel(
  id: json['id'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  userId: json['user_id'] as String,
  fundingId: json['funding_id'] as String,
  fundingType: $enumDecode(_$FundingTypeEnumMap, json['funding_type']),
  amount: (json['amount'] as num).toDouble(),
  reference: json['reference'] as String,
  transactionStatus: $enumDecode(
    _$TransactionStatusEnumMap,
    json['transaction_status'],
  ),
);

Map<String, dynamic> _$FundingTransactionModelToJson(
  _FundingTransactionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'created_at': instance.createdAt.toIso8601String(),
  'user_id': instance.userId,
  'funding_id': instance.fundingId,
  'funding_type': _$FundingTypeEnumMap[instance.fundingType]!,
  'amount': instance.amount,
  'reference': instance.reference,
  'transaction_status': _$TransactionStatusEnumMap[instance.transactionStatus]!,
};

const _$FundingTypeEnumMap = {
  FundingType.project: 'project',
  FundingType.campaign: 'campaign',
};

const _$TransactionStatusEnumMap = {
  TransactionStatus.pending: 'pending',
  TransactionStatus.success: 'success',
  TransactionStatus.failed: 'failed',
  TransactionStatus.rejected: 'rejected',
};
