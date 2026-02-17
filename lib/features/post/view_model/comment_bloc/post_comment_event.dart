part of 'post_comment_bloc.dart';

@freezed
abstract class PostCommentEvent with _$PostCommentEvent {
  const factory PostCommentEvent.createComment({
    required HashMap<String, dynamic> data,
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _CreateComment;

  const factory PostCommentEvent.updateComment({
    required String commentId,
    required HashMap<String, dynamic> data,
  }) = _UpdateComment;

  const factory PostCommentEvent.deleteComment(
    String commentId, {
    VoidCallback? onSuccess,
    VoidCallback? onFailure,
  }) = _DeleteComment;

  const factory PostCommentEvent.getComment(String commentId) = _GetComment;

  const factory PostCommentEvent.reactToComment(HashMap<String, dynamic> data) =
      _ReactToComment;

  const factory PostCommentEvent.unreactToComment(String commentId) =
      _UnreactToComment;
}
