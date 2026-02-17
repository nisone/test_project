// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'funding_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FundingModel _$FundingModelFromJson(Map<String, dynamic> json) =>
    _FundingModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      coverImageUrl: json['cover_image_url'] as String?,
      title: json['title'] as String,
      categoryId: json['category_id'] as String?,
      goalAmount: (json['goal_amount'] as num).toDouble(),
      impact: json['impact'] as String?,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      fundingType: $enumDecodeNullable(
        _$FundingTypeEnumMap,
        json['funding_type'],
      ),
      createdBy: _profileFromJson(json['created_by']),
      amountRaised: (json['amount_raised'] as num?)?.toDouble() ?? 0,
      totalDonors: (json['total_donors'] as num?)?.toInt() ?? 0,
      categoryName: json['category_name'] as String?,
      categoryDescription: json['category_description'] as String?,
    );

Map<String, dynamic> _$FundingModelToJson(_FundingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'cover_image_url': instance.coverImageUrl,
      'title': instance.title,
      'category_id': instance.categoryId,
      'goal_amount': instance.goalAmount,
      'impact': instance.impact,
      'description': instance.description,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'funding_type': _$FundingTypeEnumMap[instance.fundingType],
      'created_by': instance.createdBy,
      'amount_raised': instance.amountRaised,
      'total_donors': instance.totalDonors,
      'category_name': instance.categoryName,
      'category_description': instance.categoryDescription,
    };

const _$FundingTypeEnumMap = {
  FundingType.project: 'project',
  FundingType.campaign: 'campaign',
};
