import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:naija_impact/features/service/model/service_category.dart';

part 'service_model.freezed.dart';
part 'service_model.g.dart';

@freezed
abstract class ServiceModel with _$ServiceModel {
  const factory ServiceModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String title,
    required String description,
    required String address,
    required double price,
    String? email,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'category_name') String? categoryName,
    @JsonKey(name: 'category_type') ServiceType? categoryType,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    // User details
    @JsonKey(name: 'user_fullname') String? userFullname,
    @JsonKey(name: 'user_profile_image_url') String? userProfileImageUrl,
    @JsonKey(name: 'user_is_verified') @Default(false) bool userIsVerified,
    @JsonKey(name: 'user_profession') String? userProfession,
    // Stats
    @JsonKey(name: 'views_count') @Default(0) int viewsCount,
    @JsonKey(name: 'review_count') @Default(0) int reviewCount,
    @JsonKey(name: 'average_rating') @Default(0.0) double averageRating,
  }) = _ServiceModel;

  factory ServiceModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceModelFromJson(json);
}
