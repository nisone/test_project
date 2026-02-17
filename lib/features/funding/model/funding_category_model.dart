import 'package:freezed_annotation/freezed_annotation.dart';

part 'funding_category_model.freezed.dart';
part 'funding_category_model.g.dart';

@freezed
abstract class FundingCategoryModel with _$FundingCategoryModel {
  const factory FundingCategoryModel({
    required String id,
    required String name,
    String? description,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _FundingCategoryModel;

  factory FundingCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$FundingCategoryModelFromJson(json);
}
