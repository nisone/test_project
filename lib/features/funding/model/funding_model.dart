import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';

part 'funding_model.freezed.dart';
part 'funding_model.g.dart';

/// Funding type enum matching the PostgreSQL enum
enum FundingType {
  @JsonValue('project')
  project,
  @JsonValue('campaign')
  campaign,
}

@freezed
abstract class FundingModel with _$FundingModel {
  const factory FundingModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'cover_image_url') String? coverImageUrl,
    required String title,
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'goal_amount') required double goalAmount,
    String? impact,
    String? description,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'funding_type') FundingType? fundingType,
    // Joined field from user_detail_view
    @JsonKey(name: 'created_by', fromJson: _profileFromJson)
    ProfileModel? createdBy,
    // Computed fields from funding_detail_view
    @JsonKey(name: 'amount_raised') @Default(0) double amountRaised,
    @JsonKey(name: 'total_donors') @Default(0) int totalDonors,
    // Category fields from funding_categories
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'category_description') String? categoryDescription,
  }) = _FundingModel;

  factory FundingModel.fromJson(Map<String, dynamic> json) =>
      _$FundingModelFromJson(json);
}

ProfileModel? _profileFromJson(dynamic json) {
  if (json == null) return null;
  if (json is Map<String, dynamic>) {
    return ProfileModel.fromJson(json);
  }
  return null;
}
