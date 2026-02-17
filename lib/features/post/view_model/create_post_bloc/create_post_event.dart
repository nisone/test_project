part of 'create_post_bloc.dart';

@freezed
sealed class CreatePostEvent with _$CreatePostEvent {
  const factory CreatePostEvent.createPost({
    required HashMap<String, dynamic> data,
    List<File>? mediaFiles,
    List<String>? hashtags,
    List<String>? mentions,
  }) = _CreatePost;

  const factory CreatePostEvent.updatePost({
    required String postId,
    required HashMap<String, dynamic> data,
    List<File>? mediaFiles,
    List<String>? hashtags,
    List<String>? mentions,
    List<Map<String, String>>? removedMedias,
  }) = _UpdatePost;
}
