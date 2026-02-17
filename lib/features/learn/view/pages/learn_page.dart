import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/custom_sliding_segmented_control.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/foreground_task/models/foreground_task_status.dart';
import 'package:naija_impact/features/foreground_task/widgets/foreground_task_banner.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/view/widgets/learn_post_card_widget.dart';
import 'package:naija_impact/features/learn/view/widgets/unlock_course_bottom_sheet.dart';
import 'package:naija_impact/features/learn/view_model/course_bloc/course_bloc.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';

@RoutePage()
class LearnPage extends StatefulWidget {
  const LearnPage({super.key});

  @override
  State<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends State<LearnPage> {
  late final CourseBloc _courseBloc;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _courseBloc = getIt<CourseBloc>();
  }

  @override
  void dispose() {
    _courseBloc.close();
    super.dispose();
  }

  PagingController<int, LmsCourseModel> _getPagingController() {
    if (_selectedIndex == 0) {
      return _courseBloc.coursesPagination.pagingController;
    } else if (_selectedIndex == 1) {
      _courseBloc.userCoursesPagination.setUserId(
        sessionNotifier.value?.user.id ?? '',
      );
      return _courseBloc.userCoursesPagination.pagingController;
    } else {
      _courseBloc.enrolledCoursesPagination.setUserId(
        sessionNotifier.value?.user.id ?? '',
      );
      return _courseBloc.enrolledCoursesPagination.pagingController;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    final authUserProfile = context.watch<ProfileBloc>().state.profile;

    return Scaffold(
      body: RefreshIndicator.adaptive(
        onRefresh: () async {
          _getPagingController().refresh();
        },
        child: CustomScrollView(
          slivers: [
            CupertinoSliverNavigationBar(
              heroTag: 'learn_nav_bar',
              border: Border.all(color: const Color(0x00000000)),
              backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
              largeTitle: const Text('Learn'),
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
            const SliverToBoxAdapter(
              child: ForegroundTaskBanner(type: BannerType.course),
            ),
            // const SliverToBoxAdapter(
            //   child: SizedBox(height: 4),
            // ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _SegmentedControlDelegate(
                child: Container(
                  color: theme.surface,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: CustomSlidingSegmentedControl(
                    labels: const ['All Courses', 'My Courses', 'Enrolled'],
                    height: 36,
                    activeColor: theme.surface,
                    inactiveTextColor: theme.onSurface,
                    activeTextColor: theme.primary,
                    backgroundColor: theme.surfaceContainer,
                    selectedIndex: _selectedIndex,
                    onChange: (index) {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                  ),
                ),
              ),
            ),
            PagingListener(
              controller: _getPagingController(),
              builder: (context, state, fetchNextPage) {
                return PagedSliverList<int, LmsCourseModel>(
                  state: state,
                  fetchNextPage: fetchNextPage,
                  builderDelegate: PagedChildBuilderDelegate<LmsCourseModel>(
                    itemBuilder: (context, course, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 5,
                        ),
                        child: LearnPostCardWidget(
                          course: course,
                          onTap: () {
                            unawaited(
                              context.router.push(
                                CourseDetailsRoute(course: course),
                              ),
                            );
                          },
                          onEnrollPressed: () {
                            if (course.authUserEnrolled) {
                              return;
                            }

                            if (course.isFree) {
                              // Free course - enroll directly
                              _courseBloc.add(
                                CourseEvent.enrollInCourse(
                                  course.id,
                                  onFailure: () {
                                    AppSnackBar.showFailureSnackBar(
                                      context,
                                      'Failed to enroll in course',
                                    );
                                  },
                                  onSuccess: () {
                                    AppSnackBar.showSuccessSnackBar(
                                      context,
                                      'Enrolled successfully!',
                                    );
                                  },
                                ),
                              );
                            } else {
                              unawaited(
                                UnlockCourseBottomSheet.show(
                                  context,
                                  course,
                                  courseBloc: _courseBloc,
                                ),
                              );
                              // Paid course - show payment sheet
                              // CoursePaymentSheet.show(
                              //   context: context,
                              //   course: course,
                              //   courseBloc: _courseBloc,
                              //   onSuccess: () {
                              //     AppSnackBar.showSuccessSnackBar(
                              //       context,
                              //       'Successfully enrolled in ${course.title}!',
                              //     );
                              //   },
                              // );
                            }
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),
            const SliverToBoxAdapter(
              child: SizedBox(height: 34),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'learn_fab',
        backgroundColor: theme.surfaceContainer,
        foregroundColor: theme.onSurface,
        shape: const CircleBorder(),
        onPressed: () => context.router.push(CreateCourseRoute()),
        child: Icon(
          Icons.add_circle,
          color: theme.primary,
        ),
      ),
    );
  }
}

class _SegmentedControlDelegate extends SliverPersistentHeaderDelegate {
  _SegmentedControlDelegate({required this.child});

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
  bool shouldRebuild(covariant _SegmentedControlDelegate oldDelegate) {
    return child != oldDelegate.child;
  }
}
