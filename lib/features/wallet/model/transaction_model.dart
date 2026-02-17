import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

/// Transaction type enum matching the PostgreSQL enum
enum TransactionType {
  @JsonValue('topup')
  topup,
  @JsonValue('withdrawal')
  withdrawal,
  @JsonValue('transfer')
  transfer,
  @JsonValue('gift')
  gift,
  @JsonValue('receive')
  receive,
  @JsonValue('course_purchase')
  coursePurchase,
  @JsonValue('course_sale')
  courseSale,
}

/// Transaction status enum matching the PostgreSQL enum
enum TransactionStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('success')
  success,
  @JsonValue('failed')
  failed,
  @JsonValue('rejected')
  rejected,
}

@freezed
abstract class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'user_id') required String userId,
    required double amount,
    String? ref,
    TransactionType? type,
    TransactionStatus? status,
    @JsonKey(name: 'account_name') String? accountName,
    @JsonKey(name: 'account_number') String? accountNumber,
    @JsonKey(name: 'bank_code') String? bankCode,
    @JsonKey(name: 'bank_name') String? bankName,
    @JsonKey(name: 'other_user_id') String? otherUserId,
    // Joined field for display purposes (when fetching with user details)
    @JsonKey(name: 'other_user') Map<String, dynamic>? otherUser,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
}
