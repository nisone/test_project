import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_media_model.freezed.dart';
part 'post_media_model.g.dart';

@freezed
abstract class PostMediaModel with _$PostMediaModel {
  const factory PostMediaModel({
    required String id,
    @JsonKey(name: 'post_id') required String postId,
    @JsonKey(name: 'media_url') required String mediaUrl,
    @JsonKey(name: 'media_type') required String mediaType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    String? blurhash,
    @JsonKey(name: 'thumbnail_url') String? thumbnailUrl,
  }) = _PostMediaModel;

  factory PostMediaModel.fromJson(Map<String, dynamic> json) =>
      _$PostMediaModelFromJson(json);
}
