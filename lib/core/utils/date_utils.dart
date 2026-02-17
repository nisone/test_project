class AppDateUtils {
  /// Formats a DateTime to a "time ago" string format
  /// Examples: "4d", "2h", "30m", "45s", "now"
  static String timeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else if (difference.inSeconds > 5) {
      return '${difference.inSeconds}s';
    } else {
      return 'now';
    }
  }
}
