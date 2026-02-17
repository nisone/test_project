import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/ui_component/video_player_widget.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/view/widgets/course_payment_sheet.dart';
import 'package:naija_impact/features/learn/view/widgets/reusable_video_player.dart';
import 'package:naija_impact/features/learn/view/widgets/unlock_course_bottom_sheet.dart';
import 'package:naija_impact/features/learn/view_model/course_bloc/course_bloc.dart';
import 'package:naija_impact/r.dart';

@RoutePage()
class CourseContentPage extends StatefulWidget {
  const CourseContentPage({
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
  State<CourseContentPage> createState() => _CourseContentPageState();
}

class _CourseContentPageState extends State<CourseContentPage> {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Image
          ReusableVideoPlayer(
            videoUrl: course.videoUrl ?? '',
            placeholderUrl: course.coverImageUrl,
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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

  void _handleEnroll(BuildContext context, LmsCourseModel course) {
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
            setState(() {
              _course = _course?.copyWith(authUserEnrolled: true);
            });
          },
        ),
      );
    } else {
      // Paid course
      UnlockCourseBottomSheet.show(
        context,
        course,
        courseBloc: _courseBloc,
      );
    }
  }
}
