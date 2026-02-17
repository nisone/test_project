import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/services/foreground_task/forground_task_service.dart';
import 'package:naija_impact/features/foreground_task/models/foreground_task_status.dart';

part 'foreground_task_banner_event.dart';
part 'foreground_task_banner_state.dart';
part 'foreground_task_banner_bloc.freezed.dart';

@injectable
class ForegroundTaskBannerBloc
    extends Bloc<ForegroundTaskBannerEvent, ForegroundTaskBannerState> {
  ForegroundTaskBannerBloc(this._foregroundTaskService)
      : super(const ForegroundTaskBannerState()) {
    _taskDataSubscription =
        _foregroundTaskService.taskDataStream.listen((data) {
      if (data is Map<String, dynamic>) {
        add(ForegroundTaskBannerEvent.updateStatus(
          ForegroundTaskStatus.fromJson(data),
        ));
      } else {
        add(ForegroundTaskBannerEvent.updateStatus(
          ForegroundTaskStatus(
            type: BannerType.post,
            status: 'failure',
            message: 'Unexpected data format',
            taskId: '',
          ),
        ));
      }
    });

    on<ForegroundTaskBannerEvent>((event, emit) {
      event.map(
        showBanner: (_) {
          emit(state.copyWith(isVisible: true));
        },
        hideBanner: (_) {
          emit(state.copyWith(isVisible: false));
        },
        updateStatus: (e) {
          emit(state.copyWith(isVisible: true, statusData: e.status));

          if (e.status.status == 'success') {
            Future.delayed(const Duration(seconds: 3), () {
              add(const ForegroundTaskBannerEvent.hideBanner());
            });
          }
        },
        retryTask: (_) {
          if (state.statusData != null) {
            _foregroundTaskService.sendDataToTask({
              'action': 'retry',
              'taskId': state.statusData!.taskId,
            });
          }
        },
      );
    });
  }

  final ForegroundTaskService _foregroundTaskService;
  StreamSubscription<dynamic>? _taskDataSubscription;

  @override
  Future<void> close() {
    _taskDataSubscription?.cancel();
    return super.close();
  }
}
