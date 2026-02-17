import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/failure/failure.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/search/repo/search_repo.dart';
import 'package:naija_impact/features/search/view/pagination/filter_lms_pagination.dart';
import 'package:naija_impact/features/search/view/pagination/filter_post_pagination.dart';
import 'package:naija_impact/features/search/view/pagination/filtered_profile_pagination.dart';
import 'package:naija_impact/features/search/view_model/search_state.dart';

@injectable
class SearchCubit extends HydratedCubit<SearchState> {
  SearchCubit(
    this._searchRepo,
    this.filterPostPagination,
    this.filterProfilePagination,
    this.filterLmsPagination,
  ) : super(const SearchState.initial());
  final SearchRepo _searchRepo;
  final FilterPostPagination filterPostPagination;
  final FilterProfilePagination filterProfilePagination;
  final FilterLmsPagination filterLmsPagination;

  static const int _maxHistoryItems = 7;

  /// Get current search history
  List<String> get searchHistory {
    return state.when(
      initial: (history) => history,
      loading: (history) => history,
      success: (_, history) => history,
      error: (_, history) => history,
    );
  }

  /// Perform search with debouncing capability
  Future<void> search(String query, {int limit = 20}) async {
    if (query.trim().isEmpty) {
      emit(SearchState.initial(searchHistory: searchHistory));
      return;
    }

    emit(SearchState.loading(searchHistory: searchHistory));

    final result = await _searchRepo.search(query, limit: limit).run();

    result.fold(
      (failure) {
        emit(
          SearchState.error(
            message: _getErrorMessage(failure),
            searchHistory: searchHistory,
          ),
        );
      },
      (results) {
        emit(
          SearchState.success(
            results: results,
            searchHistory: searchHistory,
          ),
        );
      },
    );
  }

  /// Add query to search history (max 7 items, most recent first)
  void addToHistory(String query) {
    final currentHistory = List<String>.from(searchHistory);

    // Remove if already exists to avoid duplicates
    currentHistory.remove(query);

    // Add to the beginning
    currentHistory.insert(0, query);

    // Keep only the most recent 7 items
    if (currentHistory.length > _maxHistoryItems) {
      currentHistory.removeRange(_maxHistoryItems, currentHistory.length);
    }

    emit(SearchState.initial(searchHistory: currentHistory));
  }

  /// Delete a specific item from search history
  void deleteFromHistory(String query) {
    final currentHistory = List<String>.from(searchHistory);
    currentHistory.remove(query);

    emit(
      state.when(
        initial: (_) => SearchState.initial(searchHistory: currentHistory),
        loading: (_) => SearchState.loading(searchHistory: currentHistory),
        success: (results, _) => SearchState.success(
          results: results,
          searchHistory: currentHistory,
        ),
        error: (message, _) => SearchState.error(
          message: message,
          searchHistory: currentHistory,
        ),
      ),
    );
  }

  /// Clear all search history
  void clearHistory() {
    emit(
      state.when(
        initial: (_) => const SearchState.initial(searchHistory: []),
        loading: (_) => const SearchState.loading(searchHistory: []),
        success: (results, _) => SearchState.success(
          results: results,
          searchHistory: const [],
        ),
        error: (message, _) => SearchState.error(
          message: message,
          searchHistory: const [],
        ),
      ),
    );
  }

  /// Clear search results but keep history
  void clearResults() {
    emit(SearchState.initial(searchHistory: searchHistory));
  }

  String _getErrorMessage(Failure failure) {
    return failure.when(
      unknown: (message, _) => message,
    );
  }

  void updateFilteredProfile(ProfileModel updatedProfile) {
    filterProfilePagination.updateFast(
      (item) => item.id == updatedProfile.id,
      (_) => updatedProfile,
    );
  }

  void removeFilteredProfile(String profileId) {
    filterProfilePagination.removeFast((item) => item.id == profileId);
  }

  @override
  SearchState? fromJson(Map<String, dynamic> json) {
    try {
      return SearchState.fromJson(json);
    } catch (e) {
      // If deserialization fails, return initial state
      return const SearchState.initial();
    }
  }

  @override
  Map<String, dynamic>? toJson(SearchState state) {
    try {
      // Only persist the search history, not the search results
      return state.when(
        initial: (history) => {
          'runtimeType': 'initial',
          'searchHistory': history,
        },
        loading: (history) => {
          'runtimeType': 'initial',
          'searchHistory': history,
        },
        success: (_, history) => {
          'runtimeType': 'initial',
          'searchHistory': history,
        },
        error: (_, history) => {
          'runtimeType': 'initial',
          'searchHistory': history,
        },
      );
    } catch (e) {
      return null;
    }
  }
}
