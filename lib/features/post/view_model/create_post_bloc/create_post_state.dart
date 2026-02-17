part of 'create_post_bloc.dart';

@freezed
class CreatePostState with _$CreatePostState {
  const factory CreatePostState.initial() = _Initial;
  const factory CreatePostState.submitting() = _Submitting;
  const factory CreatePostState.submitted() = _Submitted;
  const factory CreatePostState.failure(String message) = _Failure;
}
