// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'foreground_task_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ForegroundTaskStatus _$ForegroundTaskStatusFromJson(
  Map<String, dynamic> json,
) => _ForegroundTaskStatus(
  type:
      $enumDecodeNullable(_$BannerTypeEnumMap, json['type']) ?? BannerType.post,
  taskId: json['taskId'] as String,
  status: json['status'] as String,
  progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
  message: json['message'] as String,
);

Map<String, dynamic> _$ForegroundTaskStatusToJson(
  _ForegroundTaskStatus instance,
) => <String, dynamic>{
  'type': _$BannerTypeEnumMap[instance.type]!,
  'taskId': instance.taskId,
  'status': instance.status,
  'progress': instance.progress,
  'message': instance.message,
};

const _$BannerTypeEnumMap = {
  BannerType.post: 'post',
  BannerType.media: 'media',
  BannerType.download: 'download',
  BannerType.course: 'course',
};
