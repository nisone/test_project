import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';

class LearnPostCardWidget extends StatelessWidget {
  const LearnPostCardWidget({
    required this.course,
    required this.onEnrollPressed,
    this.onTap,
    super.key,
  });
  final LmsCourseModel course;
  final VoidCallback onEnrollPressed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                  const Center(
                    child: Icon(
                      CupertinoIcons.lock,
                      size: 24,
                      color: Colors.white,
                    ),
                  ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CupertinoButton.filled(
                    sizeStyle: CupertinoButtonSize.small,
                    onPressed: null,
                    child: AppText(
                      text: course.courseCategoryName ?? 'Uncategorized',
                      fontSize: 15,
                      color: theme.primary,
                    ),
                  ),

                  8.toVert,

                  Row(
                    spacing: 8,
                    children: [
                      SizedBox.square(
                        dimension: 40,
                        child: CircleAvatar(
                          backgroundImage: course.userImageUrl != null
                              ? CachedNetworkImageProvider(course.userImageUrl!)
                              : null,
                          child: course.userImageUrl == null
                              ? const Icon(Icons.person)
                              : null,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          spacing: 2,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: course.title,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            Row(
                              spacing: 2,
                              children: [
                                AppText(
                                  text: course.userFullname ?? 'Unknown',
                                  fontSize: 12,
                                ),
                                if (course.userIsVerified)
                                  Icon(
                                    CupertinoIcons.checkmark_seal_fill,
                                    size: 16,
                                    color: theme.primary,
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  16.toVert,
                  if (course.description != null)
                    AppText(
                      overflow: TextOverflow.ellipsis,
                      text: course.description!,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  8.toVert,
                  Row(
                    spacing: 11,
                    children: [
                      Row(
                        spacing: 4,
                        children: [
                          const Icon(
                            CupertinoIcons.person_2_fill,
                            size: 16,
                          ),
                          AppText(
                            text: '${course.enrollmentCount}',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
                    ],
                  ),
                  18.toVert,
                  if (course.authUserIsCourseCreator)
                    CupertinoButton.filled(
                      sizeStyle: CupertinoButtonSize.medium,
                      color: theme.primary,
                      onPressed: () {
                        unawaited(
                          context.pushRoute(CreateCourseRoute(course: course)),
                        );
                      },
                      child: AppText(
                        text: 'Edit Course',
                        fontSize: 15,
                        color: theme.onPrimary,
                      ),
                    )
                  else if (course.authUserEnrolled)
                    CupertinoButton.filled(
                      sizeStyle: CupertinoButtonSize.medium,
                      color: theme.primary,
                      onPressed: onTap,
                      child: AppText(
                        text: 'View Course',
                        fontSize: 15,
                        color: theme.onPrimary,
                      ),
                    )
                  else if (!course.isFree)
                    CupertinoButton.filled(
                      sizeStyle: CupertinoButtonSize.medium,
                      color: const Color(0xFFF2994A),
                      onPressed: onEnrollPressed,
                      child: AppText(
                        text: 'Unlock now for ${course.amount.toNaira}',
                        fontSize: 15,
                        color: theme.onPrimary,
                      ),
                    )
                  else
                    CupertinoButton.filled(
                      sizeStyle: CupertinoButtonSize.medium,
                      color: theme.primary,
                      onPressed: onEnrollPressed,
                      child: AppText(
                        text: 'Enroll now for Free',
                        fontSize: 15,
                        color: theme.onPrimary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
