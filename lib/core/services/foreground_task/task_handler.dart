import 'dart:collection';
import 'dart:developer';
import 'dart:io';

import 'package:blurhash_dart/blurhash_dart.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:image/image.dart' as img;
import 'package:mime/mime.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/services/foreground_task/background_task.dart';
import 'package:naija_impact/core/services/media_service.dart';
import 'package:naija_impact/core/services/shared_initializer.dart';
import 'package:naija_impact/features/foreground_task/models/foreground_task_status.dart';
import 'package:naija_impact/features/learn/repo/lms_course_repo.dart';
import 'package:naija_impact/features/post/repo/post_repo.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

@pragma('vm:entry-point')
Future<void> startCallback() async {
  await initializeSharedServices();
  FlutterForegroundTask.setTaskHandler(NaijaImpactTaskHandler());
}

class NaijaImpactTaskHandler extends TaskHandler {
  static const double _progressInitial = 0.1;
  static const double _progressMediaStart = 0.2;
  static const double _progressMediaEnd = 0.8;
  static const double _progressSaving = 0.9;

  final Uuid _uuid = const Uuid();
  final Map<String, BackgroundTask> _activeTasks = {};

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {
    log('Foreground task started.');
  }

  @override
  void onRepeatEvent(DateTime timestamp) {}

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {
    log('Foreground task destroyed. Is timeout: $isTimeout');
    _activeTasks.clear();
  }

  @override
  Future<void> onReceiveData(Object data) async {
    try {
      if (data is! Map<String, dynamic>) {
        log('Invalid data received in TaskHandler: $data');
        return;
      }

      final action = data['action'] as String?;
      if (action == null) return;

      log('Received action: "$action"');

      switch (action) {
        case 'createPost':
          final taskId = _uuid.v4();
          final task = BackgroundTask(
            id: taskId,
            action: action,
            payload: data['post_data'] as Map<String, dynamic>,
            type: BannerType.post,
          );
          _activeTasks[taskId] = task;
          await _handleCreatePost(task);
        case 'updatePost':
          final taskId = _uuid.v4();
          final task = BackgroundTask(
            id: taskId,
            action: action,
            payload: data['post_data'] as Map<String, dynamic>,
            type: BannerType.post,
          );
          _activeTasks[taskId] = task;
          await _handleUpdatePost(task);
        case 'createCourse':
          final taskId = _uuid.v4();
          final task = BackgroundTask(
            id: taskId,
            action: action,
            payload: data['course_data'] as Map<String, dynamic>,
            type: BannerType.course,
          );
          _activeTasks[taskId] = task;
          await _handleCreateCourse(task);
        case 'updateCourse':
          final taskId = _uuid.v4();
          final task = BackgroundTask(
            id: taskId,
            action: action,
            payload: data['course_data'] as Map<String, dynamic>,
            type: BannerType.course,
          );
          _activeTasks[taskId] = task;
          await _handleUpdateCourse(task);
        case 'retry':
          final taskIdToRetry = data['taskId'] as String?;
          if (taskIdToRetry != null) {
            await _handleRetry(taskIdToRetry);
          } else {
            log('Retry action received without taskId.');
          }
        default:
          log('Unknown action received: $action');
      }
    } catch (e, stackTrace) {
      log('Uncaught exception in onReceiveData: $e\n$stackTrace');
    }
  }

  Future<void> _handleCreatePost(BackgroundTask task) async {
    task.updateStatusAndNotify(
      'progress',
      'Preparing post...',
      progress: _progressInitial,
    );

    try {
      final postRepo = getIt<PostRepo>();
      final mediaService = getIt<MediaService>();
      final postData = HashMap<String, dynamic>.from(task.payload);
      final mediaUploads = <Map<String, dynamic>>[];

      // Process media files
      if (postData.containsKey('media_files') &&
          postData['media_files'] is List) {
        final mediaPaths = (postData['media_files'] as List).cast<String>();
        if (mediaPaths.isNotEmpty) {
          task.updateStatusAndNotify(
            'progress',
            'Uploading media...',
            progress: _progressMediaStart,
          );

          // Check if any file is a video
          final hasVideo = mediaPaths.any((path) {
            final mediaType = _getMediaTypeFromFilePath(path);
            return mediaType == 'video';
          });

          if (hasVideo) {
            final videoPath = mediaPaths.firstWhere((path) {
              final mediaType = _getMediaTypeFromFilePath(path);
              return mediaType == 'video';
            });

            final videoFile = File(videoPath);

            if (!await videoFile.exists()) {
              log('Video file not found: $videoPath');
            } else {
              task.updateStatusAndNotify(
                'progress',
                'Compressing and uploading video...',
                progress: _progressMediaStart + 0.2,
              );

              final videoData = await mediaService.uploadVideo(
                videoFile,
                folder: 'media',
              );

              mediaUploads.add({
                'media_url': videoData['url'],
                'media_type': 'video',
                'thumbnail_url': videoData['thumbnail_url'],
              });

              task.updateStatusAndNotify(
                'progress',
                'Video uploaded successfully',
                progress: _progressMediaEnd,
              );
            }
          } else {
            // Image-only upload
            final progressRange = _progressMediaEnd - _progressMediaStart;
            final progressStep = progressRange / mediaPaths.length;

            for (var i = 0; i < mediaPaths.length; i++) {
              final path = mediaPaths[i];
              final file = File(path);
              if (!await file.exists()) {
                log('File not found: $path. Skipping.');
                continue;
              }

              final detectedType = _getMediaTypeFromFilePath(path);
              final mediaType = detectedType == 'video' ? 'video' : 'image';
              String? blurHash;

              if (mediaType == 'image') {
                blurHash = await _generateBlurHashFromFile(file);
              }

              final startProgress = _progressMediaStart + (i * progressStep);
              task.updateStatusAndNotify(
                'progress',
                'Uploading file ${i + 1} of ${mediaPaths.length}',
                progress: startProgress,
              );

              final url = await mediaService.uploadFile(file, folder: 'media');

              mediaUploads.add({
                'media_url': url,
                'media_type': mediaType,
                if (blurHash != null) 'blurhash': blurHash,
              });

              task.updateStatusAndNotify(
                'progress',
                'Uploaded file ${i + 1} of ${mediaPaths.length}',
                progress: startProgress + progressStep,
              );
            }
          }
        }
      }

      // Extract hashtags and mentions before removing from postData
      final hashtags = postData.containsKey('hashtags')
          ? (postData['hashtags'] as List).cast<String>()
          : <String>[];
      final mentions = postData.containsKey('mentions')
          ? (postData['mentions'] as List).cast<String>()
          : <String>[];

      // Prepare final data for repository (remove non-column fields)
      postData
        ..remove('media_files')
        ..remove('hashtags')
        ..remove('mentions');

      // Call repository
      task.updateStatusAndNotify(
        'progress',
        'Uploading post...',
        progress: _progressSaving,
      );

      log('Calling createPost repository method with processed data...');

      // First create the post
      final postResult = await postRepo.createPost(postData).run();

      await postResult.match(
        (failure) async {
          task.errorMessage = failure.message;
          task.updateStatusAndNotify('failure', 'Error: ${failure.message}');
          _activeTasks.remove(task.id);
        },
        (post) async {
          // If there are media uploads, add them to the post
          if (mediaUploads.isNotEmpty) {
            final mediaData = mediaUploads
                .map((m) => HashMap<String, dynamic>.from(m))
                .toList();

            final mediaResult =
                await postRepo.addPostMedias(post.id, mediaData).run();

            mediaResult.match(
              (failure) {
                log('Media upload failed but post created: ${failure.message}');
              },
              (_) {
                log('Media added to post successfully');
              },
            );
          }

          // Handle hashtags
          if (hashtags.isNotEmpty) {
            log('Processing ${hashtags.length} hashtags...');
            final hashtagResult = await postRepo.upsertHashtags(hashtags).run();
            await hashtagResult.match(
              (failure) async {
                log('Failed to upsert hashtags: ${failure.message}');
              },
              (hashtagModels) async {
                if (hashtagModels.isNotEmpty) {
                  final hashtagIds =
                      hashtagModels.map((h) => h.id).toList();
                  await postRepo.addPostHashtags(post.id, hashtagIds).run();
                  log('Added ${hashtagIds.length} hashtags to post');
                }
              },
            );
          }

          // Handle mentions
          if (mentions.isNotEmpty) {
            log('Processing ${mentions.length} mentions...');
            final userIdsResult =
                await postRepo.getUserIdsByUsernames(mentions).run();
            await userIdsResult.match(
              (failure) async {
                log('Failed to resolve mentions: ${failure.message}');
              },
              (usernameToIdMap) async {
                final userIds = usernameToIdMap.values.toList();
                if (userIds.isNotEmpty) {
                  await postRepo.addPostMentions(post.id, userIds).run();
                  log('Added ${userIds.length} mentions to post');
                }
              },
            );
          }

          task.updateStatusAndNotify('success', 'Post created successfully!');
          _activeTasks.remove(task.id);
          _scheduleServiceStop();
        },
      );
    } catch (e, stackTrace) {
      task.errorMessage = 'An unexpected error occurred: $e';
      task.updateStatusAndNotify(
        'failure',
        'Error: An unexpected error occurred.',
      );
      _activeTasks.remove(task.id);
      log('An unexpected error in _handleCreatePost: $e\n$stackTrace');
    } finally {
      await _cleanupMediaFiles(task.payload);
    }
  }

  Future<void> _handleUpdatePost(BackgroundTask task) async {
    task.updateStatusAndNotify(
      'progress',
      'Updating post...',
      progress: _progressInitial,
    );

    try {
      final postRepo = getIt<PostRepo>();
      final mediaService = getIt<MediaService>();
      final postData = HashMap<String, dynamic>.from(task.payload);
      final postId = postData['post_id'] as String;
      final mediaUploads = <Map<String, dynamic>>[];

      // Process new media files
      if (postData.containsKey('media_files') &&
          postData['media_files'] is List) {
        final mediaPaths = (postData['media_files'] as List).cast<String>();
        if (mediaPaths.isNotEmpty) {
          task.updateStatusAndNotify(
            'progress',
            'Uploading new media...',
            progress: _progressMediaStart,
          );

          final hasVideo = mediaPaths.any((path) {
            final mediaType = _getMediaTypeFromFilePath(path);
            return mediaType == 'video';
          });

          if (hasVideo) {
            final videoPath = mediaPaths.firstWhere((path) {
              final mediaType = _getMediaTypeFromFilePath(path);
              return mediaType == 'video';
            });

            final videoFile = File(videoPath);

            if (!await videoFile.exists()) {
              log('Video file not found: $videoPath');
            } else {
              task.updateStatusAndNotify(
                'progress',
                'Compressing and uploading video...',
                progress: _progressMediaStart + 0.2,
              );

              final videoData = await mediaService.uploadVideo(
                videoFile,
                folder: 'media',
              );

              mediaUploads.add({
                'media_url': videoData['url'],
                'media_type': 'video',
                'thumbnail_url': videoData['thumbnail_url'],
              });
            }
          } else {
            final progressRange = _progressMediaEnd - _progressMediaStart;
            final progressStep = progressRange / mediaPaths.length;

            for (var i = 0; i < mediaPaths.length; i++) {
              final path = mediaPaths[i];
              final file = File(path);
              if (!await file.exists()) {
                continue;
              }

              final detectedType = _getMediaTypeFromFilePath(path);
              final mediaType = detectedType == 'video' ? 'video' : 'image';

              final startProgress = _progressMediaStart + (i * progressStep);
              task.updateStatusAndNotify(
                'progress',
                'Uploading file ${i + 1} of ${mediaPaths.length}',
                progress: startProgress,
              );

              final url = await mediaService.uploadFile(file, folder: 'media');

              mediaUploads.add({
                'media_url': url,
                'media_type': mediaType,
              });
            }
          }
        }
      }

      // Extract hashtags and mentions before removing from postData
      final hashtags = postData.containsKey('hashtags')
          ? (postData['hashtags'] as List).cast<String>()
          : <String>[];
      final mentions = postData.containsKey('mentions')
          ? (postData['mentions'] as List).cast<String>()
          : <String>[];

      // Extract removed medias before removing from postData
      final removedMedias = postData.containsKey('removed_medias')
          ? (postData['removed_medias'] as List)
              .map((m) => Map<String, String>.from(m as Map))
              .toList()
          : <Map<String, String>>[];

      // Prepare final data for repository
      postData
        ..remove('media_files')
        ..remove('post_id')
        ..remove('hashtags')
        ..remove('mentions')
        ..remove('removed_medias');

      task.updateStatusAndNotify(
        'progress',
        'Saving changes...',
        progress: _progressSaving,
      );

      final result = await postRepo.updatePost(postId, postData).run();

      await result.match(
        (failure) async {
          task.errorMessage = failure.message;
          task.updateStatusAndNotify('failure', 'Error: ${failure.message}');
          _activeTasks.remove(task.id);
        },
        (post) async {
          // If there are new media uploads, add them
          if (mediaUploads.isNotEmpty) {
            final mediaData = mediaUploads
                .map((m) => HashMap<String, dynamic>.from(m))
                .toList();

            await postRepo.addPostMedias(post.id, mediaData).run();
          }

          // Handle hashtags (for update, we add new ones - existing links remain)
          if (hashtags.isNotEmpty) {
            log('Processing ${hashtags.length} hashtags for update...');
            final hashtagResult = await postRepo.upsertHashtags(hashtags).run();
            await hashtagResult.match(
              (failure) async {
                log('Failed to upsert hashtags: ${failure.message}');
              },
              (hashtagModels) async {
                if (hashtagModels.isNotEmpty) {
                  final hashtagIds = hashtagModels.map((h) => h.id).toList();
                  await postRepo.addPostHashtags(post.id, hashtagIds).run();
                  log('Added ${hashtagIds.length} hashtags to post');
                }
              },
            );
          }

          // Handle mentions (for update, we add new ones - existing links remain)
          if (mentions.isNotEmpty) {
            log('Processing ${mentions.length} mentions for update...');
            final userIdsResult =
                await postRepo.getUserIdsByUsernames(mentions).run();
            await userIdsResult.match(
              (failure) async {
                log('Failed to resolve mentions: ${failure.message}');
              },
              (usernameToIdMap) async {
                final userIds = usernameToIdMap.values.toList();
                if (userIds.isNotEmpty) {
                  await postRepo.addPostMentions(post.id, userIds).run();
                  log('Added ${userIds.length} mentions to post');
                }
              },
            );
          }

          // Handle removed media
          if (removedMedias.isNotEmpty) {
            log('Processing ${removedMedias.length} media removals...');
            for (final media in removedMedias) {
              final mediaId = media['id'];
              final mediaUrl = media['media_url'];
              final thumbnailUrl = media['thumbnail_url'];

              if (mediaId != null) {
                // Delete from database
                final deleteResult =
                    await postRepo.deletePostMedia(mediaId).run();
                deleteResult.match(
                  (failure) {
                    log('Failed to delete media $mediaId: ${failure.message}');
                  },
                  (_) {
                    log('Deleted media $mediaId from database');
                  },
                );
              }

              // Delete from storage
              final urlsToDelete = <String>[
                if (mediaUrl != null) mediaUrl,
                if (thumbnailUrl != null) thumbnailUrl,
              ];
              if (urlsToDelete.isNotEmpty) {
                await mediaService.deleteFromUrls(urlsToDelete);
                log('Deleted ${urlsToDelete.length} files from storage');
              }
            }
          }

          task.updateStatusAndNotify('success', 'Post updated successfully!');
          _activeTasks.remove(task.id);
          _scheduleServiceStop();
        },
      );
    } catch (e, stackTrace) {
      task.errorMessage = 'An unexpected error occurred: $e';
      task.updateStatusAndNotify(
        'failure',
        'Error: An unexpected error occurred.',
      );
      _activeTasks.remove(task.id);
      log('An unexpected error in _handleUpdatePost: $e\n$stackTrace');
    } finally {
      await _cleanupMediaFiles(task.payload);
    }
  }

  Future<void> _handleCreateCourse(BackgroundTask task) async {
    task.updateStatusAndNotify(
      'progress',
      'Preparing course...',
      progress: _progressInitial,
    );

    try {
      final courseRepo = getIt<LmsCourseRepo>();
      final mediaService = getIt<MediaService>();
      final courseData = HashMap<String, dynamic>.from(task.payload);

      // Process cover image
      if (courseData.containsKey('cover_image_file') &&
          courseData['cover_image_file'] != null) {
        final coverImagePath = courseData['cover_image_file'] as String;
        final file = File(coverImagePath);

        if (await file.exists()) {
          task.updateStatusAndNotify(
            'progress',
            'Uploading cover image...',
            progress: _progressMediaStart,
          );

          final url = await mediaService.uploadFile(file, folder: 'courses');
          courseData['cover_image_url'] = url;

          task.updateStatusAndNotify(
            'progress',
            'Cover image uploaded',
            progress: _progressMediaStart + 0.2,
          );
        }
        courseData.remove('cover_image_file');
      }

      // Process video
      if (courseData.containsKey('video_file') &&
          courseData['video_file'] != null) {
        final videoPath = courseData['video_file'] as String;
        final videoFile = File(videoPath);

        if (await videoFile.exists()) {
          task.updateStatusAndNotify(
            'progress',
            'Compressing and uploading video...',
            progress: _progressMediaStart + 0.3,
          );

          final videoData = await mediaService.uploadVideo(
            videoFile,
            folder: 'courses',
          );

          courseData['video_url'] = videoData['url'];

          task.updateStatusAndNotify(
            'progress',
            'Video uploaded successfully',
            progress: _progressMediaEnd,
          );
        }
        courseData.remove('video_file');
      }

      task.updateStatusAndNotify(
        'progress',
        'Creating course...',
        progress: _progressSaving,
      );

      log('Calling createCourse repository method with processed data...');

      final result = await courseRepo.createCourse(courseData).run();

      result.match(
        (failure) {
          task.errorMessage = failure.message;
          task.updateStatusAndNotify('failure', 'Error: ${failure.message}');
          _activeTasks.remove(task.id);
        },
        (course) {
          task.updateStatusAndNotify(
            'success',
            'Course created successfully!',
          );
          _activeTasks.remove(task.id);
          _scheduleServiceStop();
        },
      );
    } catch (e, stackTrace) {
      task.errorMessage = 'An unexpected error occurred: $e';
      task.updateStatusAndNotify(
        'failure',
        'Error: An unexpected error occurred.',
      );
      _activeTasks.remove(task.id);
      log('An unexpected error in _handleCreateCourse: $e\n$stackTrace');
    } finally {
      await _cleanupCourseMediaFiles(task.payload);
    }
  }

  Future<void> _handleUpdateCourse(BackgroundTask task) async {
    task.updateStatusAndNotify(
      'progress',
      'Updating course...',
      progress: _progressInitial,
    );

    try {
      final courseRepo = getIt<LmsCourseRepo>();
      final mediaService = getIt<MediaService>();
      final courseData = HashMap<String, dynamic>.from(task.payload);
      final courseId = courseData['course_id'] as String;

      // Process new cover image
      if (courseData.containsKey('cover_image_file') &&
          courseData['cover_image_file'] != null) {
        final coverImagePath = courseData['cover_image_file'] as String;
        final file = File(coverImagePath);

        if (await file.exists()) {
          task.updateStatusAndNotify(
            'progress',
            'Uploading new cover image...',
            progress: _progressMediaStart,
          );

          final url = await mediaService.uploadFile(file, folder: 'courses');
          courseData['cover_image_url'] = url;
        }
        courseData.remove('cover_image_file');
      }

      // Process new video
      if (courseData.containsKey('video_file') &&
          courseData['video_file'] != null) {
        final videoPath = courseData['video_file'] as String;
        final videoFile = File(videoPath);

        if (await videoFile.exists()) {
          task.updateStatusAndNotify(
            'progress',
            'Compressing and uploading new video...',
            progress: _progressMediaStart + 0.3,
          );

          final videoData = await mediaService.uploadVideo(
            videoFile,
            folder: 'courses',
          );

          courseData['video_url'] = videoData['url'];

          task.updateStatusAndNotify(
            'progress',
            'Video uploaded successfully',
            progress: _progressMediaEnd,
          );
        }
        courseData.remove('video_file');
      }

      // Handle removed media URLs
      final removedCoverImageUrl =
          courseData.remove('removed_cover_image_url') as String?;
      final removedVideoUrl = courseData.remove('removed_video_url') as String?;

      courseData.remove('course_id');

      task.updateStatusAndNotify(
        'progress',
        'Saving changes...',
        progress: _progressSaving,
      );

      final result = await courseRepo.updateCourse(courseId, courseData).run();

      await result.match(
        (failure) async {
          task.errorMessage = failure.message;
          task.updateStatusAndNotify('failure', 'Error: ${failure.message}');
          _activeTasks.remove(task.id);
        },
        (course) async {
          // Delete old media from storage if replaced
          final urlsToDelete = <String>[
            if (removedCoverImageUrl != null) removedCoverImageUrl,
            if (removedVideoUrl != null) removedVideoUrl,
          ];
          if (urlsToDelete.isNotEmpty) {
            await mediaService.deleteFromUrls(urlsToDelete);
            log('Deleted ${urlsToDelete.length} old files from storage');
          }

          task.updateStatusAndNotify(
            'success',
            'Course updated successfully!',
          );
          _activeTasks.remove(task.id);
          _scheduleServiceStop();
        },
      );
    } catch (e, stackTrace) {
      task.errorMessage = 'An unexpected error occurred: $e';
      task.updateStatusAndNotify(
        'failure',
        'Error: An unexpected error occurred.',
      );
      _activeTasks.remove(task.id);
      log('An unexpected error in _handleUpdateCourse: $e\n$stackTrace');
    } finally {
      await _cleanupCourseMediaFiles(task.payload);
    }
  }

  Future<void> _cleanupCourseMediaFiles(Map<String, dynamic> payload) async {
    final filesToCleanup = <String?>[
      payload['cover_image_file'] as String?,
      payload['video_file'] as String?,
    ];

    for (final path in filesToCleanup) {
      if (path == null) continue;
      try {
        final file = File(path);
        if (await file.exists()) {
          await file.delete();
          log('Cleaned up temporary file: $path');
        }
      } catch (e) {
        log('Error cleaning up file $path: $e');
      }
    }
  }

  Future<void> _handleRetry(String taskId) async {
    final task = _activeTasks[taskId];
    if (task == null) {
      log('Attempted to retry non-existent task: $taskId');
      return;
    }

    log('Retrying task: ${task.id} - ${task.action}');
    task.updateStatusAndNotify(
      'initializing',
      'Retrying ${task.action}...',
    );
    task.errorMessage = null;

    try {
      switch (task.action) {
        case 'createPost':
          await _handleCreatePost(task);
        case 'updatePost':
          await _handleUpdatePost(task);
        case 'createCourse':
          await _handleCreateCourse(task);
        case 'updateCourse':
          await _handleUpdateCourse(task);
        default:
          log('Cannot retry unknown action: ${task.action}');
          task.updateStatusAndNotify(
            'failure',
            'Error: Cannot retry unknown action.',
          );
          _activeTasks.remove(task.id);
      }
    } catch (e, stackTrace) {
      log('Error during retry: $e\n$stackTrace');
      task.errorMessage = 'Retry failed: $e';
      task.updateStatusAndNotify(
        'failure',
        'Error: Retry failed.',
      );
      _activeTasks.remove(task.id);
    }
  }

  @override
  void onNotificationButtonPressed(String id) {
    log('onNotificationButtonPressed: $id');
    if (id == 'retry') {
      log('Native notification retry button pressed.');
    }
  }

  @override
  void onNotificationPressed() {
    log('onNotificationPressed');
  }

  @override
  void onNotificationDismissed() {
    log('onNotificationDismissed');
  }

  void _scheduleServiceStop() {
    Future.delayed(const Duration(seconds: 4), () {
      if (_activeTasks.isEmpty) {
        FlutterForegroundTask.stopService();
      }
    });
  }

  Future<void> _cleanupMediaFiles(Map<String, dynamic> payload) async {
    if (payload.containsKey('media_files') && payload['media_files'] is List) {
      final mediaPaths = (payload['media_files'] as List).cast<String>();
      for (final path in mediaPaths) {
        try {
          final file = File(path);
          if (await file.exists()) {
            await file.delete();
            log('Cleaned up temporary file: $path');
          }
        } catch (e) {
          log('Error cleaning up file $path: $e');
        }
      }
    }
  }

  Future<String?> _generateBlurHashFromFile(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      return compute(_generateBlurHashFromBytes, bytes);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Failed to generate blurhash: $e');
      }
      return null;
    }
  }

  String _getMediaTypeFromFilePath(String path) {
    final mimeType = lookupMimeType(path);

    if (mimeType == null) {
      final extension = p.extension(path).toLowerCase();
      if (['.jpg', '.jpeg', '.png', '.webp', '.heic'].contains(extension)) {
        return 'image';
      }
      if (['.mp4', '.mov', '.avi', '.m4v', '.3gp', '.mkv', '.webm']
          .contains(extension)) {
        return 'video';
      }
      if (extension == '.gif') return 'gif';
      return 'other';
    }

    if (mimeType.startsWith('image/')) {
      if (mimeType == 'image/gif') return 'gif';
      return 'image';
    } else if (mimeType.startsWith('video/')) {
      return 'video';
    }
    return 'other';
  }
}

String? _generateBlurHashFromBytes(Uint8List bytes) {
  try {
    final originalImage = img.decodeImage(bytes);
    if (originalImage == null) return null;

    final image = img.copyResize(originalImage, width: 100);

    final blurHash = BlurHash.encode(image);
    return blurHash.hash;
  } catch (e) {
    return null;
  }
}
