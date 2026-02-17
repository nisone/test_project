/// Utility class for file operations
class FileUtils {
  /// Format file size from bytes to human-readable format (KB or MB)
  static String formatFileSize(int? bytes) {
    if (bytes == null || bytes == 0) return '0 MB';

    final megabytes = bytes / (1024 * 1024);

    if (megabytes < 1) {
      final kilobytes = bytes / 1024;
      return '${kilobytes.toStringAsFixed(1)} KB';
    }

    return '${megabytes.toStringAsFixed(2)} MB';
  }
}
