part of 'post_comment_bloc.dart';

@freezed
sealed class PostCommentState with _$PostCommentState {
  const factory PostCommentState({
    @Default(CommonStateStatus.initial) CommonStateStatus status,
    PostCommentModel? comment,
    String? failureMessage,
    @Default(false) bool isReactionLoading,
  }) = _PostCommentState;
}
