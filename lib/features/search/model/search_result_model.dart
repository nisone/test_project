import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_result_model.freezed.dart';
part 'search_result_model.g.dart';

@freezed
abstract class SearchResultModel with _$SearchResultModel {
  const factory SearchResultModel({
    required String id,
    required SearchResultType type,
    String? title,
    String? subtitle,
    @JsonKey(name: 'is_verified', defaultValue: false) required bool isVerified,
    @JsonKey(name: 'image_url') String? imageUrl,
    double? relevance,
  }) = _SearchResultModel;

  factory SearchResultModel.fromJson(Map<String, dynamic> json) =>
      _$SearchResultModelFromJson(json);
}

enum SearchResultType {
  @JsonValue('post')
  post,
  @JsonValue('user')
  user,
  @JsonValue('lms')
  lms
  ;

  String get displayName {
    switch (this) {
      case SearchResultType.post:
        return 'Post';
      case SearchResultType.user:
        return 'User';
      case SearchResultType.lms:
        return 'LMS';
    }
  }
}
