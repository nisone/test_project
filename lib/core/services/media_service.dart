import 'dart:developer';
import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:video_compress/video_compress.dart';

@lazySingleton
class MediaService {
  final SupabaseClient _supabase = getIt<SupabaseClient>();

  Future<String> uploadFile(
    File file, {
    required String folder,
    int? width = 800,
    int? height = 700,
    int? quality = 70,
    bool transform = true,
  }) async {
    final fileName = file.path.split('/').last;
    final filePath =
        '$folder/${DateTime.now().millisecondsSinceEpoch}-$fileName';
    try {
      await _supabase.storage.from(StorageConstants.media).upload(
            filePath,
            file,
            retryAttempts: 5,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: true),
          );
      return _supabase.storage.from(StorageConstants.media).getPublicUrl(
            filePath,
            transform: transform
                ? TransformOptions(
                    quality: quality,
                  )
                : null,
          );
    } catch (e) {
      throw Exception('Failed to upload file: $e');
    }
  }

  String getFilePublicUrl(
    String filePath, {
    required String folder,
    int? width = 800,
    int? height = 700,
    int? quality = 80,
    bool transform = true,
  }) {
    final response = _supabase.storage.from(folder).getPublicUrl(
          filePath,
          transform: transform
              ? TransformOptions(
                  width: width,
                  height: height,
                  quality: quality,
                )
              : null,
        );
    return response;
  }

  Future<Map<String, String>> uploadVideo(
    File file, {
    required String folder,
    int width = 500,
    int height = 700,
    int quality = 70,
  }) async {
    try {
      final compressedVideoPath = await compressVideo(file.path);
      final thumbnail = await getVideoThumbnail(
        compressedVideoPath,
        width: width,
        height: height,
      );

      final compressedVideoFile = File(compressedVideoPath);
      final files = <File>[compressedVideoFile, thumbnail];
      final paths = <String>[];

      for (final file in files) {
        final timestamp = DateTime.now().millisecondsSinceEpoch;
        final fileName = file.path.split('/').last;
        final storagePath = '$folder/$timestamp-$fileName';

        await _supabase.storage.from(StorageConstants.media).upload(
              storagePath,
              file,
              retryAttempts: 3,
              fileOptions:
                  const FileOptions(cacheControl: '3600', upsert: true),
            );
        paths.add(storagePath);
      }

      return {
        'url': _supabase.storage
            .from(StorageConstants.media)
            .getPublicUrl(paths[0]),
        'media_type': 'video',
        'thumbnail_url':
            _supabase.storage.from(StorageConstants.media).getPublicUrl(
                  paths[1],
                  transform: TransformOptions(
                    width: width,
                    height: height,
                    quality: quality,
                  ),
                ),
      };
    } catch (e) {
      throw Exception('Failed to upload video: $e');
    }
  }

  Future<String> compressVideo(
    String path, {
    VideoQuality quality = VideoQuality.Res640x480Quality,
  }) async {
    final compressedVideo =
        await VideoCompress.compressVideo(path, quality: quality);
    return compressedVideo!.path!;
  }

  Future<File> getVideoThumbnail(
    String path, {
    int width = 500,
    int height = 700,
  }) async {
    final thumbnail = await VideoCompress.getFileThumbnail(
      path,
      quality: 70,
    );
    return thumbnail;
  }

  Future<bool> deleteFromUrl(String publicUrl) async {
    return deleteFromUrls([publicUrl]);
  }

  Future<bool> deleteFromUrls(List<String> publicUrls) async {
    try {
      if (publicUrls.isEmpty) return false;

      final bucketToFiles = <String, List<String>>{};

      for (final url in publicUrls) {
        final uri = Uri.parse(url);

        final fullPath =
            uri.pathSegments.skipWhile((s) => s != 'public').skip(1).join('/');

        final bucket = fullPath.split('/').first;
        final filePath = fullPath.substring(bucket.length + 1);

        bucketToFiles.putIfAbsent(bucket, () => []).add(filePath);
      }

      for (final entry in bucketToFiles.entries) {
        await _supabase.storage.from(entry.key).remove(entry.value);
      }

      return true;
    } catch (e) {
      log('Failed to delete files: $e');
      return false;
    }
  }
}
