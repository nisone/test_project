part of 'foreground_task_banner_bloc.dart';

@freezed
abstract class ForegroundTaskBannerState with _$ForegroundTaskBannerState {
  const factory ForegroundTaskBannerState({
    @Default(false) bool isVisible,
    ForegroundTaskStatus? statusData,
  }) = _ForegroundTaskBannerState;
}
