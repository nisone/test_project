part of 'post_bloc.dart';

@freezed
sealed class PostState with _$PostState {
  const factory PostState({
    @Default(CommonStateStatus.initial) CommonStateStatus status,
    PostModel? post,
    String? failureMessage,
    @Default(false) bool isReactionLoading,
  }) = _PostState;
}
