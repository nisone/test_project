import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Enhanced file picker with proper error handling and Android version support
Future<FilePickerResult?> pickFiles(
  FileType type, {
  int? compressionQuality,
  bool allowMultiple = true,
  dynamic Function(FilePickerStatus)? onFileLoading,
}) async {
  try {
    // Try to request permissions but don't fail if denied (scoped storage handles this)
    await _requestPermissionsIfNeeded(type);

    final result = await FilePicker.platform.pickFiles(
      allowMultiple: allowMultiple,
      withData: false,
      onFileLoading: onFileLoading,
      compressionQuality: compressionQuality ?? 50,
      type: type,
    );

    // Validate the result and file paths
    if (result != null && result.files.isNotEmpty) {
      // Filter out files with null paths
      final validFiles = result.files
          .where((file) => file.path != null)
          .toList();

      if (validFiles.isEmpty) {
        if (kDebugMode) {
          print('No valid file paths found');
        }
        return null;
      }

      // Return a new result with only valid files
      return FilePickerResult(validFiles);
    }

    return result;
  } catch (e, stackTrace) {
    if (kDebugMode) {
      print('Error picking files: $e');
      print('Stack trace: $stackTrace');
    }
    // Return null instead of throwing to prevent app crashes
    return null;
  }
}

/// Request appropriate permissions but don't fail if denied (scoped storage handles this)
Future<void> _requestPermissionsIfNeeded(FileType fileType) async {
  if (!Platform.isAndroid) {
    return; // No special permissions needed for iOS
  }

  try {
    // Modern Android versions (10+) use scoped storage and file picker can work without explicit permissions
    // We'll still try to request permissions for better user experience, but won't fail if denied

    final permissionsToRequest = <Permission>[];

    // Try granular permissions first (Android 13+), fall back to storage permission
    switch (fileType) {
      case FileType.image:
        permissionsToRequest.add(Permission.photos);
      case FileType.video:
        permissionsToRequest.add(Permission.videos);
      case FileType.media:
        permissionsToRequest.addAll([Permission.photos, Permission.videos]);
      case FileType.any:
      case FileType.custom:
        // For any/custom file types, try both media permissions
        permissionsToRequest.addAll([Permission.photos, Permission.videos]);
      default:
        // For other file types, try storage permission
        permissionsToRequest.add(Permission.storage);
    }

    // Request permissions but continue regardless of result
    final statuses = await permissionsToRequest.request();

    // If granular permissions failed, try storage permission as fallback
    if (!statuses.values.any(
      (status) =>
          status == PermissionStatus.granted ||
          status == PermissionStatus.limited,
    )) {
      await Permission.storage.request();

      if (kDebugMode) {
        print('Requested storage permission as fallback');
      }
    }

    if (kDebugMode) {
      print(
        'Permission request completed. File picker will proceed regardless of permission status.',
      );
    }
  } catch (e) {
    if (kDebugMode) {
      print('Error requesting permissions: $e');
    }
    // Continue anyway - modern Android file picker works with scoped storage
  }
}

/// Safe file upload with proper error handling
Future<String?> uploadImageToStorage(File file, {required String path}) async {
  try {
    // Validate file exists and is readable
    if (!await file.exists()) {
      if (kDebugMode) {
        print('File does not exist: ${file.path}');
      }
      return null;
    }

    final bytes = await file.readAsBytes();
    final fileExt = file.path.split('.').last.toLowerCase();

    // Validate file extension
    if (fileExt.isEmpty) {
      if (kDebugMode) {
        print('Invalid file extension');
      }
      return null;
    }

    final fileName = '${DateTime.now().toIso8601String()}.$fileExt';
    final filePath = fileName;

    await getIt<SupabaseClient>().storage
        .from(path)
        .uploadBinary(
          filePath,
          bytes,
          retryAttempts: 3,
          fileOptions: FileOptions(
            contentType: _getContentType(fileExt),
          ),
        );

    final imageUrlResponse = getIt<SupabaseClient>().storage
        .from(path)
        .getPublicUrl(filePath);
    return imageUrlResponse;
  } catch (e, stackTrace) {
    if (kDebugMode) {
      print('Error uploading file: $e');
      print('Stack trace: $stackTrace');
    }
    return null;
  }
}

/// Get appropriate content type based on file extension
String _getContentType(String fileExt) {
  switch (fileExt.toLowerCase()) {
    case 'jpg':
    case 'jpeg':
      return 'image/jpeg';
    case 'png':
      return 'image/png';
    case 'gif':
      return 'image/gif';
    case 'webp':
      return 'image/webp';
    case 'mp4':
      return 'video/mp4';
    case 'mov':
      return 'video/quicktime';
    default:
      return 'application/octet-stream';
  }
}
