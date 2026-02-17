import 'package:freezed_annotation/freezed_annotation.dart';

part 'foreground_task_status.freezed.dart';
part 'foreground_task_status.g.dart';

enum BannerType {
  post,
  media,
  download,
  course,
}

@freezed
abstract class ForegroundTaskStatus with _$ForegroundTaskStatus {
  const factory ForegroundTaskStatus({
    @Default(BannerType.post) BannerType type,
    required String taskId,
    required String status,
    @Default(0.0) double progress,
    required String message,
  }) = _ForegroundTaskStatus;

  factory ForegroundTaskStatus.fromJson(Map<String, dynamic> json) =>
      _$ForegroundTaskStatusFromJson(json);
}
