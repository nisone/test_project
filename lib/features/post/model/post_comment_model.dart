import 'package:freezed_annotation/freezed_annotation.dart';

part 'post_comment_model.freezed.dart';
part 'post_comment_model.g.dart';

@freezed
abstract class PostCommentModel with _$PostCommentModel {
  const factory PostCommentModel({
    required String id,
    @JsonKey(name: 'post_id') required String postId,
    @JsonKey(name: 'user_id') required String userId,
    required String comment,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'media_url') String? mediaUrl,
    @JsonKey(name: 'media_type') String? mediaType,
    // User details
    @JsonKey(name: 'user_fullname') String? userFullname,
    @JsonKey(name: 'user_username') String? userUsername,
    @JsonKey(name: 'user_profession') String? userProfession,
    @JsonKey(name: 'user_profile_image_url') String? userProfileImageUrl,
    @JsonKey(name: 'user_is_verified') @Default(false) bool userIsVerified,
    // Stats
    @JsonKey(name: 'reaction_count') @Default(0) int reactionCount,
    // Auth user details
    @JsonKey(name: 'auth_user_has_reacted')
    @Default(false)
    bool authUserHasReacted,
  }) = _PostCommentModel;

  factory PostCommentModel.fromJson(Map<String, dynamic> json) =>
      _$PostCommentModelFromJson(json);
}
