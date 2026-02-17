import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/features/search/model/search_result_model.dart';
import 'package:naija_impact/features/search/view_model/search_cubit.dart';
import 'package:naija_impact/features/search/view_model/search_state.dart';
import 'package:naija_impact/r.dart';

class CustomSearchDelegate extends SearchDelegate<String> {
  CustomSearchDelegate({this.initialTab});
  final SearchCubit _searchCubit = getIt<SearchCubit>();
  Timer? _debounceTimer;
  String _lastQuery = '';

  final int? initialTab;

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _performSearch(String searchQuery) {
    // Cancel previous timer
    _debounceTimer?.cancel();

    // Only search if query has changed
    if (searchQuery == _lastQuery) return;

    _lastQuery = searchQuery;

    // Clear results if query is empty
    if (searchQuery.trim().isEmpty) {
      _searchCubit.clearResults();
      return;
    }

    // Debounce: wait 300ms before triggering search for better responsiveness
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (searchQuery.trim().isNotEmpty) {
        _searchCubit.search(searchQuery);
      }
    });
  }

  @override
  String get searchFieldLabel => 'Search here';

  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      scaffoldBackgroundColor: Theme.of(context).colorScheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: theme.colorScheme.surfaceContainer,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leadingWidth: 80,
        titleSpacing: 5,
        iconTheme: IconThemeData(
          color: theme.colorScheme.onSurface,
        ),
        titleTextStyle: TextStyle(
          color: theme.colorScheme.onSurface,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
          fontSize: 17,
        ),
        border: InputBorder.none,
      ),
      textTheme: theme.textTheme.copyWith(
        titleLarge: TextStyle(
          color: theme.colorScheme.onSurface,
          fontSize: 17,
        ),
      ),
    );
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
          child: Icon(
            CupertinoIcons.clear_circled_solid,
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.5),
            size: 20,
          ),
        ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return CupertinoNavigationBarBackButton(
      previousPageTitle: 'Close',
      onPressed: () => close(context, ''),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return Center(
        child: Text(
          'Enter a search term',
          style: TextStyle(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      );
    }

    // Trigger search when showing results
    _performSearch(query);

    return BlocBuilder<SearchCubit, SearchState>(
      bloc: _searchCubit,
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) {
        return state.when(
          initial: (_) => _buildEmptyState(context),
          loading: (_) => _buildLoadingState(context, query),
          success: (results, _) => _buildSuccessState(context, results),
          error: (message, _) => _buildErrorState(context, message),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return _buildSearchHistory(context);
    }

    // Trigger search for suggestions with debouncing
    _performSearch(query);

    return BlocBuilder<SearchCubit, SearchState>(
      bloc: _searchCubit,
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) {
        return state.when(
          initial: (_) => _buildEmptyState(context),
          loading: (_) => _buildLoadingState(context, query),
          success: (results, _) => _buildSuccessState(context, results),
          error: (message, _) => _buildErrorState(context, message),
        );
      },
    );
  }

  Widget _buildSearchHistory(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      bloc: _searchCubit,
      buildWhen: (previous, current) => previous != current,
      builder: (context, state) {
        final history = state.when(
          initial: (history) => history,
          loading: (history) => history,
          success: (_, history) => history,
          error: (_, history) => history,
        );

        if (history.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  CupertinoIcons.search,
                  size: 64,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.3),
                ),
                const SizedBox(height: 16),
                Text(
                  'Search for groups and users',
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          itemCount: history.length + 1,
          separatorBuilder: (context, index) => const SizedBox.shrink(),
          itemBuilder: (context, index) {
            if (index == 0) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      spacing: 10,
                      children: [
                        SvgPicture.asset(
                          AssetIcons.recent1,
                          colorFilter: ColorFilter.mode(
                            Theme.of(
                              context,
                            ).colorScheme.primary,
                            BlendMode.srcIn,
                          ),
                        ),
                        const Text(
                          'Recent Searches',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            // color: Theme.of(
                            //   context,
                            // ).colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),

                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: _searchCubit.clearHistory,
                      child: const Text(
                        'Clear all',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            final historyItem = history[index - 1];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).dividerColor,
                  ),
                ),
                child: ListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.only(left: 16, right: 6),
                  leading: SvgPicture.asset(
                    AssetIcons.recent1,
                    colorFilter: ColorFilter.mode(
                      Theme.of(
                        context,
                      ).colorScheme.onSurface,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: Text(
                    historyItem,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 16),
                  ),
                  trailing: CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () =>
                        _searchCubit.deleteFromHistory(historyItem),
                    child: Icon(
                      CupertinoIcons.xmark,
                      size: 18,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                  onTap: () {
                    query = historyItem.trim();
                    context.router.push(
                      SearchRoute(
                        query: historyItem,
                        initialTab: initialTab ?? 0,
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AssetIcons.search,
            colorFilter: const ColorFilter.mode(
              Colors.grey,
              BlendMode.srcIn,
            ),
            height: 64,
            width: 64,
          ),
          const SizedBox(height: 10),
          Text(
            'No results found',
            style: TextStyle(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(BuildContext context, String searchQuery) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(
            'Searching for "$searchQuery"...',
            style: TextStyle(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessState(
    BuildContext context,
    List<SearchResultModel> results,
  ) {
    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              CupertinoIcons.search,
              size: 64,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No results found',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Try searching with different keywords',
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      itemCount: results.length,
      separatorBuilder: (context, index) => const SizedBox.shrink(),
      itemBuilder: (context, index) {
        final result = results[index];
        return ListTile(
          leading: Container(
            height: 35,
            width: 35,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(25),
              // border: Border.all(
              //   color: Theme.of(context).colorScheme.primary,
              //   width: 1,
              // ),
            ),
            child: SvgPicture.asset(
              AssetIcons.search,
              height: 15,
              width: 15,
              colorFilter: const ColorFilter.mode(
                CupertinoColors.systemGrey,
                BlendMode.srcIn,
              ),
              // color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          title: Row(
            children: [
              Flexible(
                child: Text(
                  result.title?.isNotEmpty == true
                      ? result.title!
                      : result.subtitle ?? 'Untitled',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
              if (result.isVerified) ...[
                2.toSizedBoxHorizontal,
                SvgPicture.asset(AssetIcons.search, width: 14, height: 14),
              ],
            ],
          ),
          onTap: () {
            // Add the clicked result's title to history
            final historyItem = result.title?.isNotEmpty == true
                ? result.title!
                : result.subtitle ?? query;
            _searchCubit.addToHistory(historyItem);
            // close(context, result.id);
            context.router.push(
              SearchRoute(
                query: historyItem,
                initialTab: initialTab ?? 0,
              ),
            );
          },
        );
      },
    );
  }

  // Widget _buildResultIcon(BuildContext context, SearchResultType type) {
  //   IconData icon;
  //   Color color;

  //   switch (type) {
  //     case SearchResultType.group:
  //       icon = CupertinoIcons.group;
  //       color = Colors.blue;
  //       break;
  //     case SearchResultType.groupPost:
  //       icon = CupertinoIcons.doc_text;
  //       color = Colors.green;
  //       break;
  //     case SearchResultType.user:
  //       icon = CupertinoIcons.person;
  //       color = Colors.orange;
  //       break;
  //     case SearchResultType.post:
  //       icon = CupertinoIcons.text_bubble;
  //       color = Colors.purple;
  //       break;
  //   }

  //   return Icon(
  //     icon,
  //     color: color,
  //     size: 24,
  //   );
  // }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              CupertinoIcons.exclamationmark_triangle,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Search Error',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
