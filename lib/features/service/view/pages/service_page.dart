import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/features/service/model/service_category.dart';
import 'package:naija_impact/features/service/model/service_model.dart';
import 'package:naija_impact/features/service/view/widget/service_post_card_widget.dart';
import 'package:naija_impact/features/service/view_model/service_bloc/service_bloc.dart';

@RoutePage()
class ServicePage extends StatefulWidget {
  const ServicePage({super.key});

  @override
  State<ServicePage> createState() => _ServicePageState();
}

class _ServicePageState extends State<ServicePage> {
  late final ServiceBloc _serviceBloc;

  // Tab options with category names
  final List<Map<String, String?>> _tabOptions = [
    {'label': 'Artisans', 'categoryName': 'artisans'},
    {'label': 'Professionals', 'categoryName': 'professional'},
  ];

  @override
  void initState() {
    _serviceBloc = getIt<ServiceBloc>();
    _serviceBloc.servicesPagination.categoryType = ServiceType.artisan;
    super.initState();
  }

  @override
  void dispose() {
    _serviceBloc.close();
    super.dispose();
  }

  void _onTabChanged(int index) {
    setState(() {
      _selectedTabIndex = index;
    });

    // Update pagination category filter
    _serviceBloc.servicesPagination.categoryType = index == 0
        ? ServiceType.artisan
        : ServiceType.professional;

    // Refresh the pagination
    _serviceBloc.servicesPagination.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    final authUserProfile = context.watch<ProfileBloc>().state.profile;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            heroTag: 'service_nav_bar',

            leading: GestureDetector(
              onTap: () => context.router.push(const MenuRoute()),
              child: CircleAvatar(
                radius: 14,
                backgroundColor: theme.primary,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: CircleAvatar(
                    radius: 12,
                    backgroundImage: CachedNetworkImageProvider(
                      authUserProfile?.profileImageUrl ?? '',
                    ),
                  ),
                ),
              ),
            ),
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            largeTitle: const Text('Services'),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 4),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverTabBarDelegate(
              child: Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  // vertical: 8,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    4.toVert,
                    _buildTabBar(theme, _onTabChanged),
                  ],
                ),
              ),
            ),
          ),
          if (_selectedTabIndex == 0)
            PagingListener(
              controller: _serviceBloc.servicesPagination.pagingController,
              builder: (context, state, fetchNextPage) {
                return PagedSliverList(
                  state: state,
                  fetchNextPage: fetchNextPage,
                  builderDelegate: PagedChildBuilderDelegate<ServiceModel>(
                    itemBuilder: (context, item, index) {
                      return InkWell(
                        onTap: () {
                          unawaited(
                            context.router.push(
                              ServiceDetailRoute(
                                service: item,
                              ),
                            ),
                          );
                        },
                        child: ServicePostCardWidget(
                          service: item,
                        ),
                      );
                    },
                  ),
                );
              },
            )
          else
            PagingListener(
              controller: _serviceBloc.servicesPagination.pagingController,
              builder: (context, state, fetchNextPage) {
                return PagedSliverList(
                  state: state,
                  fetchNextPage: fetchNextPage,
                  builderDelegate: PagedChildBuilderDelegate<ServiceModel>(
                    itemBuilder: (context, item, index) {
                      return InkWell(
                        onTap: () {
                          unawaited(
                            context.router.push(
                              ServiceDetailRoute(
                                service: item,
                              ),
                            ),
                          );
                        },
                        child: ServicePostCardWidget(
                          service: item,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: theme.surfaceContainer,
        foregroundColor: theme.onSurface,
        shape: const CircleBorder(),
        onPressed: () {
          context.router.push(const CreateServiceRoute());
        },
        child: Icon(
          Icons.add_circle,
          color: theme.primary,
        ),
      ),
    );
  }

  // Variables
  int _selectedTabIndex = 0;

  // Tarbar helper function
  Widget _buildTabBar(ColorScheme theme, void Function(int) onTabChanged) {
    return Container(
      padding: const EdgeInsets.all(4),
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.surfaceContainer,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Stack(
        alignment: AlignmentGeometry.center,
        children: [
          // The Sliding White "Thumb"
          AnimatedAlign(
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeInOut,
            alignment: _selectedTabIndex == 0
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Container(
              height: 28,
              width:
                  MediaQuery.of(context).size.width / _tabOptions.length - 20,
              decoration: BoxDecoration(
                color: theme.surface,
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),

          Row(
            children: _tabOptions.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              final isSelected = _selectedTabIndex == index;

              return Expanded(
                child: GestureDetector(
                  onTap: () => onTabChanged(index),
                  behavior: HitTestBehavior.opaque,
                  child: Center(
                    child: Text(
                      option['label']!,
                      style: TextStyle(
                        letterSpacing: -0.08,
                        color: isSelected ? theme.primary : theme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverTabBarDelegate({required this.child});

  final Widget child;

  @override
  double get minExtent => 50;

  @override
  double get maxExtent => 50;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) {
    return child != oldDelegate.child;
  }
}
