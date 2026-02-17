import 'package:freezed_annotation/freezed_annotation.dart';

part 'hashtag_model.freezed.dart';
part 'hashtag_model.g.dart';

@freezed
abstract class HashtagModel with _$HashtagModel {
  const factory HashtagModel({
    required String id,
    required String name,
    @JsonKey(name: 'post_count') @Default(0) int postCount,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _HashtagModel;

  factory HashtagModel.fromJson(Map<String, dynamic> json) =>
      _$HashtagModelFromJson(json);
}
