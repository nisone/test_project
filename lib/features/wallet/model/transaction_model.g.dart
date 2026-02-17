// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) =>
    _TransactionModel(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      userId: json['user_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      ref: json['ref'] as String?,
      type: $enumDecodeNullable(_$TransactionTypeEnumMap, json['type']),
      status: $enumDecodeNullable(_$TransactionStatusEnumMap, json['status']),
      accountName: json['account_name'] as String?,
      accountNumber: json['account_number'] as String?,
      bankCode: json['bank_code'] as String?,
      bankName: json['bank_name'] as String?,
      otherUserId: json['other_user_id'] as String?,
      otherUser: json['other_user'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$TransactionModelToJson(_TransactionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt.toIso8601String(),
      'user_id': instance.userId,
      'amount': instance.amount,
      'ref': instance.ref,
      'type': _$TransactionTypeEnumMap[instance.type],
      'status': _$TransactionStatusEnumMap[instance.status],
      'account_name': instance.accountName,
      'account_number': instance.accountNumber,
      'bank_code': instance.bankCode,
      'bank_name': instance.bankName,
      'other_user_id': instance.otherUserId,
      'other_user': instance.otherUser,
    };

const _$TransactionTypeEnumMap = {
  TransactionType.topup: 'topup',
  TransactionType.withdrawal: 'withdrawal',
  TransactionType.transfer: 'transfer',
  TransactionType.gift: 'gift',
  TransactionType.receive: 'receive',
  TransactionType.coursePurchase: 'course_purchase',
  TransactionType.courseSale: 'course_sale',
};

const _$TransactionStatusEnumMap = {
  TransactionStatus.pending: 'pending',
  TransactionStatus.success: 'success',
  TransactionStatus.failed: 'failed',
  TransactionStatus.rejected: 'rejected',
};
