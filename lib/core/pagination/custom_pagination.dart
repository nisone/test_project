import 'dart:async';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

/// Abstract class for reusable infinite scroll pagination with optimistic updates.
///
/// Extend this class and implement [fetchPage] for your data source.
abstract class CustomPagination<T> {
  CustomPagination({
    required this.firstPageKey,
    required this.pageSize,
  }) {
    pagingController = PagingController<int, T>(
      getNextPageKey: (state) {
        // If no pages have been fetched yet, return the first page key.
        // This ensures the initial fetch is triggered.
        final pages = state.pages;
        if (pages == null || pages.isEmpty) {
          return firstPageKey;
        }
        // If the last page is empty or has fewer items than pageSize,
        // there are no more pages to fetch.
        final lastPage = pages.lastOrNull;
        if (lastPage == null ||
            lastPage.isEmpty ||
            lastPage.length < pageSize) {
          return null;
        }
        return state.nextIntPageKey;
      },
      fetchPage: (pageKey) async => fetchPage(pageKey, pageSize),
    );
  }

  /// The paging controller to be used in your widgets.
  late final PagingController<int, T> pagingController;

  /// The initial page key (usually 1).
  final int firstPageKey;

  /// The page size for each fetch.
  final int pageSize;

  /// Subclasses must implement this to fetch a page of data.
  Future<List<T>> fetchPage(int pageKey, int pageSize);

  /// Optimistically add an item to the current list.
  void addFast(T item, {int? atIndex}) {
    final items = List<T>.from(
      PagingControllerExtension<int, T>(pagingController).items ?? [],
    );
    if (atIndex != null && atIndex >= 0 && atIndex <= items.length) {
      items.insert(atIndex, item);
    } else {
      items.add(item);
    }
    _replaceItems(items);
  }

  /// Optimistically remove an item from the current list.
  void removeFast(bool Function(T) test) {
    final items = List<T>.from(
      PagingControllerExtension<int, T>(pagingController).items ?? [],
    )..removeWhere(test);
    _replaceItems(items);
  }

  /// Optimistically update an item in the current list.
  void updateFast(bool Function(T) test, T Function(T) updateFn) {
    final items = List<T>.from(
      PagingControllerExtension<int, T>(pagingController).items ?? [],
    );
    final index = items.indexWhere(test);
    if (index != -1) {
      items[index] = updateFn(items[index]);
      _replaceItems(items);
    }
  }

  /// Replace all items in the controller with a new list.
  void _replaceItems(List<T> newItems) {
    pagingController.value = PagingState<int, T>(
      pages: [newItems],
      keys: [firstPageKey],
      hasNextPage: false,
    );
  }

  /// Utility: computes offset for pagination.
  /// Example: pageKey = 1, pageSize = 15 → offset = 0.
  /// Example: pageKey = 2, pageSize = 15 → offset = 15.
  int computeOffset(int pageKey, int pageSize) => (pageKey - 1) * pageSize;

  /// Refreshes the pagination.
  void refresh() => pagingController.refresh();

  /// Disposes the paging controller.
  void dispose() => pagingController.dispose();
}

/// Mixin for pagination classes that require search query functionality.
///
/// This mixin adds a [searchQuery] property and a [setSearchQuery] method
/// that automatically refreshes the pagination when the query changes.
///
/// Example usage:
/// ```dart
/// class SearchPostsPagination extends CustomPagination<PostModel>
///     with SearchMixin {
///   @override
///   Future<List<PostModel>> fetchPage(int pageKey, int pageSize) async {
///     if (searchQuery == null || searchQuery!.isEmpty) {
///       return [];
///     }
///     // Use searchQuery in your fetch logic
///   }
/// }
/// ```
mixin SearchMixin<T> on CustomPagination<T> {
  String? _searchQuery;

  /// The current search query. Returns null if no query is set.
  String? get searchQuery => _searchQuery;

  /// Set the search query. When set to a non-empty value, the pagination
  /// will fetch results matching the query. Setting to null or empty will
  /// clear the search. Calling this will refresh data.
  void setSearchQuery(String? query) {
    final newQuery = query?.trim();
    if (newQuery == _searchQuery) return;
    _searchQuery = (newQuery?.isEmpty ?? true) ? null : newQuery;
    // Refresh the paging controller so the new search results are loaded.
    pagingController.refresh();
  }

  /// Clear the search query and refresh the pagination.
  void clearSearch() => setSearchQuery(null);
}

/// Mixin for pagination classes that require post type filtering.
///
/// This mixin adds a [postTypeFilter] property and a [setPostTypeFilter] method
/// that automatically refreshes the pagination when the filter changes.
///
/// Example usage:
/// ```dart
/// class SearchPostsPagination extends CustomPagination<PostModel>
///     with SearchMixin<PostModel>, PostTypeFilterMixin<PostModel> {
///   @override
///   Future<List<PostModel>> fetchPage(int pageKey, int pageSize) async {
///     // Use postTypeFilter in your fetch logic
///     final result = await repository.searchPosts(
///       searchQuery!,
///       postType: postTypeFilter, // 'post', 'funding', 'course', or null
///     );
///   }
/// }
/// ```
mixin PostTypeFilterMixin<T> on CustomPagination<T> {
  String? _postTypeFilter;

  /// The current post type filter. Returns null if no filter is set.
  /// Valid values: 'post', 'funding', 'course', or null for all types.
  String? get postTypeFilter => _postTypeFilter;

  /// Set the post type filter. Valid values are 'post', 'funding', 'course',
  /// or null for all types. Calling this will refresh data.
  void setPostTypeFilter(String? type) {
    if (type == _postTypeFilter) return;
    _postTypeFilter = type;
    // Refresh the paging controller so the new filtered results are loaded.
    pagingController.refresh();
  }

  /// Clear the post type filter and refresh the pagination.
  void clearPostTypeFilter() => setPostTypeFilter(null);
}
