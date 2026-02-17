class DatabaseConstants {
  static const int pageSize = 15;

  // Tables
  static const String usersTable = 'users';
  static const String userFollowsTable = 'user_follows';
  static const String blockedUsersTable = 'blocked_users';
  static const String postsTable = 'posts';
  static const String postMediasTable = 'post_medias';
  static const String postReactionsTable = 'post_reactions';
  static const String postViewsTable = 'post_views';
  static const String postSharesTable = 'post_shares';
  static const String postCommentsTable = 'post_comments';
  static const String postCommentReactionsTable = 'post_comment_reactions';
  static const String hashtagsTable = 'hashtags';
  static const String postHashtagsTable = 'post_hashtags';
  static const String postMentionsTable = 'post_mentions';
  static const String postReports = 'post_reports';
  static const String fundingTable = 'funding';
  static const String fundingCategoriesTable = 'funding_categories';
  static const String fundingTransactionsTable = 'funding_transactions';
  static const String lmsCoursesTable = 'lms_courses';
  static const String lmsCoursesCategoriesTable = 'lms_courses_categories';
  static const String lmsCoursesEnrollmentTable = 'lms_courses_enrollment';
  static const String servicesTable = 'services';
  static const String servicesCategoriesTable = 'services_categories';

  // Notifications
  static const String notificationsTable = 'notifications';
  static const String notificationReadsTable = 'notification_reads';

  // Views
  static const String userDetailView = 'user_detail_view';
  static const String postDetailView = 'post_detail_view';
  static const String postCommentView = 'post_comment_view';
  static const String fundingDetailView = 'funding_detail_view';
  static const String lmsCoursesDetailView = 'lms_courses_detail_view';
  static const String servicesDetailView = 'service_details_view';
  static const String notificationDetailView = 'notification_detail_view';

  // RPCs
  static const String markAllNotificationsAsRead =
      'mark_all_notifications_as_read';
}

class EdgeFunctionConstants {}

class StorageConstants {
  static const String media = 'media';
}
