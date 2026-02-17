part of 'post_bloc.dart';

@freezed
class PostEvent with _$PostEvent {
  const factory PostEvent.createPost({
    required HashMap<String, dynamic> data,
    List<HashMap<String, dynamic>>? medias,
  }) = _CreatePost;

  const factory PostEvent.updatePost({
    required String postId,
    required HashMap<String, dynamic> data,
  }) = _UpdatePost;

  const factory PostEvent.deletePost(
    String postId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _DeletePost;

  const factory PostEvent.getPost(String postId) = _GetPost;

  const factory PostEvent.reactToPost(
    String postId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _ReactToPost;

  const factory PostEvent.unreactToPost(
    String postId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _UnreactToPost;

  const factory PostEvent.viewPost(String postId) = _ViewPost;

  const factory PostEvent.sharePost(
    String postId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _SharePost;
  const factory PostEvent.updateCommentCount(String postId) =
      _UpdateCommentCount;
  const factory PostEvent.reportPost(
    String postId,
    String userId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _ReportPost;
}
