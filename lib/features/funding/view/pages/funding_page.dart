import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/features/funding/model/models.dart';
import 'package:naija_impact/features/funding/model_view/funding_bloc.dart';
import 'package:naija_impact/features/funding/view/widget/donate_to_project_bottom_sheet.dart';
import 'package:naija_impact/features/funding/view/widget/funding_post_card_widget.dart';
import 'package:naija_impact/features/funding/view/widget/support_campaign_bottom_sheet.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';

@RoutePage()
class FundingPage extends StatefulWidget {
  const FundingPage({super.key});

  @override
  State<FundingPage> createState() => _FundingPageState();
}

class _FundingPageState extends State<FundingPage> {
  final FundingBloc _fundingBloc = getIt<FundingBloc>();
  int _selectedTabIndex = 0;
  bool isLeftSelected = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    final authUserProfile = context.watch<ProfileBloc>().state.profile;
    final cupertinoTheme = CupertinoTheme.of(context);
    final l10n = context.l10n;

    return BlocProvider.value(
      value: _fundingBloc,
      child: Scaffold(
        body: RefreshIndicator.adaptive(
          onRefresh: () async {
            if (_selectedTabIndex == 0) {
              _fundingBloc.fundingCampaignsPagination.pagingController
                  .refresh();
            } else {
              _fundingBloc.fundingProjectsPagination.pagingController.refresh();
            }
          },
          child: CustomScrollView(
            slivers: [
              CupertinoSliverNavigationBar(
                heroTag: l10n.navFunding,
                backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
                largeTitle: Text(l10n.navFunding),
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
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _TabBarDelegate(
                  child: Container(
                    color: theme.surface,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: _buildTabBar(theme),
                  ),
                ),
              ),
              if (_selectedTabIndex == 0)
                PagingListener(
                  controller:
                      _fundingBloc.fundingCampaignsPagination.pagingController,
                  builder: (context, state, fetchNextPage) {
                    return PagedSliverList.separated(
                      state: state,
                      fetchNextPage: fetchNextPage,
                      separatorBuilder: (context, index) {
                        return const SizedBox(
                          height: 8,
                        );
                      },
                      builderDelegate: PagedChildBuilderDelegate<FundingModel>(
                        firstPageProgressIndicatorBuilder: (context) =>
                            const Center(
                              child: AppLoadingIndicator(),
                            ),
                        noItemsFoundIndicatorBuilder: (context) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    CupertinoIcons.doc_text,
                                    size: 48,
                                    color: theme.onSurfaceVariant,
                                  ),
                                  16.toVert,
                                  AppText(
                                    text: 'No campaigns yet',
                                    fontSize: 16,
                                    color: theme.onSurfaceVariant,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        itemBuilder: (context, item, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: InkWell(
                              onTap: () {
                                context.router.push(
                                  FundingDetailRoute(
                                    funding: item,
                                  ),
                                );
                              },
                              child: FundingPostCardWidget(
                                funding: item,
                                onPressed: () {
                                  SupportCampaignBottomSheet.show(
                                    context,
                                    item,
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                )
              else
                PagingListener(
                  controller:
                      _fundingBloc.fundingProjectsPagination.pagingController,
                  builder: (context, state, fetchNextPage) {
                    return PagedSliverList.separated(
                      state: state,
                      fetchNextPage: fetchNextPage,
                      separatorBuilder: (context, index) {
                        return const SizedBox(
                          height: 8,
                        );
                      },
                      builderDelegate: PagedChildBuilderDelegate<FundingModel>(
                        firstPageProgressIndicatorBuilder: (context) =>
                            const Center(
                              child: AppLoadingIndicator(),
                            ),
                        noItemsFoundIndicatorBuilder: (context) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                children: [
                                  Icon(
                                    CupertinoIcons.doc_text,
                                    size: 48,
                                    color: theme.onSurfaceVariant,
                                  ),
                                  16.toVert,
                                  AppText(
                                    text: 'No transactions yet',
                                    fontSize: 16,
                                    color: theme.onSurfaceVariant,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        itemBuilder: (context, item, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: InkWell(
                              onTap: () {
                                context.router.push(
                                  FundingDetailRoute(
                                    funding: item,
                                  ),
                                );
                              },
                              child: FundingPostCardWidget(
                                funding: item,
                                onPressed: () {
                                  DonateToProjectBottomSheet.show(
                                    context,
                                    item,
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          heroTag: 'funding_fab',
          backgroundColor: theme.surfaceContainer,
          foregroundColor: theme.onSurface,
          shape: const CircleBorder(),
          onPressed: () {
            if (_selectedTabIndex != 0) {
              context.router.push(const CreateProjectRoute());
            } else {
              context.router.push(const CreateCampaignRoute());
            }
          },
          child: Icon(
            Icons.add_circle,
            color: theme.primary,
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar(ColorScheme theme) {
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
            alignment: isLeftSelected
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Container(
              height: 28,
              width: 170, // Slightly less than half width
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
          // The Labels
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _selectedTabIndex = 0;
                    isLeftSelected = true;
                  }),
                  behavior: HitTestBehavior.opaque,
                  child: Center(
                    child: Text(
                      'Campaigns',
                      style: TextStyle(
                        color: isLeftSelected ? theme.primary : theme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _selectedTabIndex = 1;
                    isLeftSelected = false;
                  }),
                  behavior: HitTestBehavior.opaque,
                  child: Center(
                    child: Text(
                      'Projects',
                      style: TextStyle(
                        color: isLeftSelected ? theme.onSurface : theme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  _TabBarDelegate({required this.child});

  final Widget child;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  double get maxExtent => 50;

  @override
  double get minExtent => 50;

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) {
    return child != oldDelegate.child;
  }
}
