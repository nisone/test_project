import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/pagination/custom_pagination.dart';
import 'package:naija_impact/features/notification/model/notification_model.dart';
import 'package:naija_impact/features/notification/repo/notification_repo.dart';

/// Pagination for notifications with SearchMixin support.
///
/// Category is passed explicitly via [setCategory] while SearchMixin
/// is available for future search functionality.
@injectable
class NotificationPagination extends CustomPagination<NotificationModel>
    with SearchMixin<NotificationModel> {
  NotificationPagination(this._repo)
    : super(
        firstPageKey: 1,
        pageSize: 15,
      );

  final NotificationRepo _repo;
  NotificationCategory? _category = NotificationCategory.socials;

  /// Current category filter
  NotificationCategory? get category => _category;

  /// Set the category filter and refresh pagination
  void setCategory(NotificationCategory? category) {
    if (_category == category) return;
    _category = category;
    refresh();
  }

  @override
  Future<List<NotificationModel>> fetchPage(int pageKey, int pageSize) async {
    final offset = computeOffset(pageKey, pageSize);

    final result = await _repo
        .getNotifications(
          offset: offset,
          limit: pageSize,
          category: _category, // Explicit category parameter
        )
        .run();

    return result.getOrElse((_) => []);
  }
}
