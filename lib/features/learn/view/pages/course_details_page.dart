import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/view/widgets/unlock_course_bottom_sheet.dart';
import 'package:naija_impact/features/learn/view_model/course_bloc/course_bloc.dart';
import 'package:naija_impact/r.dart';

@RoutePage()
class CourseDetailsPage extends StatefulWidget {
  const CourseDetailsPage({
    super.key,
    this.course,
    this.courseId,
  }) : assert(
         course != null || courseId != null,
         'Either course or courseId must be provided',
       );

  final LmsCourseModel? course;
  final String? courseId;

  @override
  State<CourseDetailsPage> createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {
  LmsCourseModel? _course;
  late final CourseBloc _courseBloc;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _courseBloc = getIt<CourseBloc>();
    if (widget.course != null) {
      _course = widget.course;
    } else {
      _fetchCourseDetails();
    }
  }

  Future<void> _fetchCourseDetails() async {
    if (widget.courseId == null) return;
    setState(() => _isLoading = true);
    // Note: Assuming CourseBloc has a method or event to get a single course.
    // Based on previous analysis, there is a _GetCourse event.
    _courseBloc.add(CourseEvent.getCourse(widget.courseId!));
  }

  @override
  void dispose() {
    _courseBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return BlocProvider.value(
      value: _courseBloc,
      child: BlocListener<CourseBloc, CourseState>(
        listener: (context, state) {
          if (state.status == CommonStateStatus.success &&
              state.course != null) {
            setState(() {
              _course = state.course;
              _isLoading = false;
            });
          } else if (state.status == CommonStateStatus.failure) {
            setState(() => _isLoading = false);
            AppSnackBar.showFailureSnackBar(
              context,
              state.failureMessage ?? 'Failed to load course details',
            );
          }
        },
        child: Scaffold(
          appBar: CupertinoNavigationBar(
            border: Border.all(color: const Color(0x00000000)),
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            previousPageTitle: 'back',
            middle: const AppText(
              text: 'Course Details',
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.43,
            ),
          ),
          body: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: AppLoadingIndicator());
    }

    if (_course == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppText(text: 'Course not found'),
            TextButton(
              onPressed: _fetchCourseDetails,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final theme = Theme.of(context).colorScheme;
    final course = _course!;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Image
          Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: course.coverImageUrl != null
                    ? CachedNetworkImage(
                        imageUrl: course.coverImageUrl!,
                        height: 150,
                        width: double.maxFinite,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          height: 150,
                          width: double.maxFinite,
                          color: theme.surfaceContainerHighest,
                          child: const Center(
                            child: CupertinoActivityIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          height: 150,
                          width: double.maxFinite,
                          color: theme.surfaceContainerHighest,
                          child: const Icon(Icons.image_not_supported),
                        ),
                      )
                    : Container(
                        height: 150,
                        width: double.maxFinite,
                        color: theme.primaryContainer,
                      ),
              ),
              if (!course.authUserIsCourseCreator && !course.authUserEnrolled)
                CupertinoButton.filled(
                  sizeStyle: CupertinoButtonSize.medium,
                  color: const Color(0xFFF2994A),
                  onPressed: () {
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
                          _course = course.copyWith(authUserEnrolled: true);
                          setState(() {});
                          AppSnackBar.showSuccessSnackBar(
                            context,
                            'Enrolled successfully!',
                          );
                        },
                      ),
                    );
                  },
                  child: AppText(
                    text: 'Unlock now for ${course.amount.toNaira}',
                    fontSize: 15,
                    color: theme.onPrimary,
                  ),
                )
              else if (course.authUserEnrolled ||
                  course.authUserIsCourseCreator)
                CupertinoButton.filled(
                  sizeStyle: CupertinoButtonSize.medium,
                  color: theme.primary,
                  onPressed: () {
                    unawaited(
                      context.pushRoute(
                        CourseContentRoute(
                          course: course,
                        ),
                      ),
                    );
                  },
                  child: AppText(
                    text: 'Start Course',
                    fontSize: 15,
                    color: theme.onPrimary,
                  ),
                ),
            ],
          ),

          16.toVert,

          // Title
          AppText(
            text: course.title,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),

          8.toVert,

          // Description
          if (course.description != null)
            Text(
              course.description!,
              style: TextStyle(
                fontSize: 15,
                color: theme.onSurfaceVariant,
              ),
            ),

          16.toVert,

          // Stats
          Row(
            spacing: 20,
            children: [
              Row(
                spacing: 6,
                children: [
                  Icon(
                    Icons.people,
                    size: 18,
                    color: theme.onSurfaceVariant,
                  ),
                  AppText(
                    text: '${course.enrollmentCount}',
                    fontSize: 14,
                    color: theme.onSurfaceVariant,
                  ),
                ],
              ),
              Row(
                spacing: 6,
                children: [
                  Icon(
                    CupertinoIcons.time,
                    size: 18,
                    color: theme.onSurfaceVariant,
                  ),
                  AppText(
                    text: '2 hrs', // MOCK DATA
                    fontSize: 14,
                    color: theme.onSurfaceVariant,
                  ),
                ],
              ),
            ],
          ),

          14.toVert,

          // Instructor Card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.surfaceContainerHighest.withOpacity(0.3),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.outlineVariant.withOpacity(0.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppText(
                  text: 'Instructor',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                12.toVert,
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: course.userImageUrl != null
                          ? CachedNetworkImageProvider(
                              course.userImageUrl!,
                            )
                          : null,
                      child: course.userImageUrl == null
                          ? const Icon(Icons.person)
                          : null,
                    ),
                    12.toSizedBoxHorizontal,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: AppText(
                                  text: course.userFullname ?? 'Unknown',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              if (course.userIsVerified) ...[
                                4.toSizedBoxHorizontal,
                                Icon(
                                  CupertinoIcons.checkmark_seal_fill,
                                  size: 14,
                                  color: theme.primary,
                                ),
                              ],
                              if (course.userUsername != null) ...[
                                4.toSizedBoxHorizontal,
                                Flexible(
                                  child: AppText(
                                    text: '@${course.userUsername}',
                                    fontSize: 14,
                                    color: theme.onSurfaceVariant,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          2.toVert,
                          AppText(
                            text: course.userProfession ?? 'Unknown',
                            fontSize: 13,
                            color: theme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          8.toVert,

          if (course.courseOutline != null && course.courseOutline!.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.surfaceContainerHighest.withValues(
                  alpha: 0.3,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: theme.outlineVariant.withValues(alpha: 0.5),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppText(
                    text: "What you'll learn",
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  16.toVert,
                  ...course.courseOutline!.map(_buildLearnItem),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildLearnItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
            AssetIcons.checkmark,
            height: 24,
            width: 24,
          ),
          12.toSizedBoxHorizontal,
          Expanded(
            child: AppText(
              text: text,
              fontSize: 15,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}
