import 'dart:collection';
import 'dart:developer';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/services/foreground_task/forground_task_service.dart';

part 'create_post_event.dart';
part 'create_post_state.dart';
part 'create_post_bloc.freezed.dart';

@injectable
class CreatePostBloc extends Bloc<CreatePostEvent, CreatePostState> {
  CreatePostBloc(this._foregroundTaskService)
    : super(const CreatePostState.initial()) {
    on<CreatePostEvent>((event, emit) async {
      await event.map(
        createPost: (e) => _onCreatePost(e, emit),
        updatePost: (e) => _onUpdatePost(e, emit),
      );
    });
  }

  final ForegroundTaskService _foregroundTaskService;

  Future<void> _onCreatePost(
    _CreatePost event,
    Emitter<CreatePostState> emit,
  ) async {
    emit(const CreatePostState.submitting());
    log('CreatePostBloc: Starting post creation...');

    try {
      // Start the foreground task service
      log('CreatePostBloc: Starting foreground task service...');
      await _foregroundTaskService.startForegroundTask();

      // Small delay to ensure the service is fully ready
      // await Future<void>.delayed(const Duration(milliseconds: 500));
      log('CreatePostBloc: Foreground task service started');

      // Prepare post data
      final postData = <String, dynamic>{
        ...event.data,
      };

      // Convert File objects to paths for the background isolate
      if (event.mediaFiles != null && event.mediaFiles!.isNotEmpty) {
        final mediaPaths = event.mediaFiles!.map((f) => f.path).toList();
        postData['media_files'] = mediaPaths;
        log('CreatePostBloc: Added ${mediaPaths.length} media files');
      }

      // Add hashtags if present
      if (event.hashtags != null && event.hashtags!.isNotEmpty) {
        postData['hashtags'] = event.hashtags;
        log('CreatePostBloc: Added ${event.hashtags!.length} hashtags');
      }

      // Add mentions if present
      if (event.mentions != null && event.mentions!.isNotEmpty) {
        postData['mentions'] = event.mentions;
        log('CreatePostBloc: Added ${event.mentions!.length} mentions');
      }

      // Send data to the task handler
      log('CreatePostBloc: Sending data to task handler...');
      _foregroundTaskService.sendDataToTask({
        'action': 'createPost',
        'post_data': postData,
      });

      log('CreatePostBloc: Data sent successfully');
      emit(const CreatePostState.submitted());
    } catch (e, stackTrace) {
      log('CreatePostBloc: Error creating post: $e\n$stackTrace');
      emit(CreatePostState.failure(e.toString()));
    }
  }

  Future<void> _onUpdatePost(
    _UpdatePost event,
    Emitter<CreatePostState> emit,
  ) async {
    emit(const CreatePostState.submitting());

    try {
      await _foregroundTaskService.startForegroundTask();

      final postData = <String, dynamic>{
        'post_id': event.postId,
        ...event.data,
      };

      if (event.mediaFiles != null && event.mediaFiles!.isNotEmpty) {
        final mediaPaths = event.mediaFiles!.map((f) => f.path).toList();
        postData['media_files'] = mediaPaths;
      }

      // Add hashtags if present
      if (event.hashtags != null && event.hashtags!.isNotEmpty) {
        postData['hashtags'] = event.hashtags;
      }

      // Add mentions if present
      if (event.mentions != null && event.mentions!.isNotEmpty) {
        postData['mentions'] = event.mentions;
      }

      // Add removed media info for deletion
      if (event.removedMedias != null && event.removedMedias!.isNotEmpty) {
        postData['removed_medias'] = event.removedMedias;
      }

      _foregroundTaskService.sendDataToTask({
        'action': 'updatePost',
        'post_data': postData,
      });

      emit(const CreatePostState.submitted());
    } catch (e) {
      emit(CreatePostState.failure(e.toString()));
    }
  }
}
