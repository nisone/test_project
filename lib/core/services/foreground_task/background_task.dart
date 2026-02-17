import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:naija_impact/features/foreground_task/models/foreground_task_status.dart';

class BackgroundTask {
  BackgroundTask({
    required this.id,
    required this.action,
    required this.type,
    required this.payload,
    this.status = 'pending',
    this.errorMessage,
  });

  final String id;
  final String action;
  final BannerType type;
  final Map<String, dynamic> payload;
  String status;
  String? errorMessage;

  void updateStatusAndNotify(
    String newStatus,
    String message, {
    double progress = 0.0,
  }) {
    status = newStatus;
    FlutterForegroundTask.sendDataToMain(
      ForegroundTaskStatus(
        type: type,
        taskId: id,
        status: newStatus,
        message: message,
        progress: progress,
      ).toJson(),
    );
  }
}
