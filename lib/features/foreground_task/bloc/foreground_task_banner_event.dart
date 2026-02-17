part of 'foreground_task_banner_bloc.dart';

@freezed
class ForegroundTaskBannerEvent with _$ForegroundTaskBannerEvent {
  const factory ForegroundTaskBannerEvent.showBanner() = _ShowBanner;
  const factory ForegroundTaskBannerEvent.hideBanner() = _HideBanner;
  const factory ForegroundTaskBannerEvent.updateStatus(
    ForegroundTaskStatus status,
  ) = _UpdateStatus;
  const factory ForegroundTaskBannerEvent.retryTask() = _RetryTask;
}
