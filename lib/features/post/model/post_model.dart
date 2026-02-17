import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:naija_impact/features/post/model/post_media_model.dart';

part 'post_model.freezed.dart';
part 'post_model.g.dart';

@freezed
abstract class PostModel with _$PostModel {
  const factory PostModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String content,
    @JsonKey(name: 'post_type') required String postType,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    // User details
    @JsonKey(name: 'user_fullname') String? userFullname,
    String? username,
    @JsonKey(name: 'user_profession') String? userProfession,
    @JsonKey(name: 'user_profile_image_url') String? userProfileImageUrl,
    @JsonKey(name: 'user_is_verified') @Default(false) bool userIsVerified,
    // Stats
    @JsonKey(name: 'views_count') @Default(0) int viewsCount,
    @JsonKey(name: 'comment_count') @Default(0) int commentCount,
    @JsonKey(name: 'reaction_count') @Default(0) int reactionCount,
    @JsonKey(name: 'share_count') @Default(0) int shareCount,
    // Auth user details
    @JsonKey(name: 'auth_user_has_reacted')
    @Default(false)
    bool authUserHasReacted,
    @JsonKey(name: 'auth_user_has_viewed')
    @Default(false)
    bool authUserHasViewed,
    // Media (populated separately)
    @Default([]) List<PostMediaModel> medias,
  }) = _PostModel;

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelFromJson(json);
}
