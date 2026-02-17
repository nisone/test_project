import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/features/service/model/service_model.dart';

class ServicePostCardWidget extends StatelessWidget {
  const ServicePostCardWidget({required this.service, super.key});
  final ServiceModel service;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(width: 1, color: Theme.of(context).dividerColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                height: 150,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: CachedNetworkImageProvider(service.imageUrl ?? ''),
                  ),
                ),
              ),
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
                      text: service.categoryName ?? 'Category',
                      fontSize: 15,
                      color: theme.primary,
                    ),
                  ),

                  8.toVert,

                  Row(
                    spacing: 8,
                    children: [
                      const SizedBox.square(
                        dimension: 40,
                        child: CircleAvatar(),
                      ),
                      Expanded(
                        child: Column(
                          spacing: 2,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: service.userFullname ?? 'User',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            AppText(
                              text: service.categoryName ?? 'Category',
                              fontSize: 12,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  16.toVert,
                  Text(
                    service.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  8.toVert,
                  Row(
                    spacing: 4,
                    children: [
                      const Icon(
                        CupertinoIcons.placemark_fill,
                        size: 16,
                      ),
                      AppText(
                        text: service.address,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  16.toVert,
                  Row(
                    spacing: 16,
                    children: [
                      CupertinoButton.filled(
                        sizeStyle: CupertinoButtonSize.medium,
                        onPressed: () {},

                        color: theme.primary,
                        borderRadius: BorderRadius.circular(1000),
                        child: AppText(
                          text: 'Contact',
                          fontSize: 15,
                          color: theme.surfaceContainerLowest,
                        ),
                      ),

                      CupertinoButton.filled(
                        sizeStyle: CupertinoButtonSize.medium,
                        onPressed: () {
                          context.pushRoute(
                            ProfileRoute(userNameOrUserId: service.userId),
                          );
                        },
                        color: theme.surfaceContainer,
                        borderRadius: BorderRadius.circular(1000),

                        child: const AppText(
                          text: 'View Profile',
                          fontSize: 15,
                        ),
                      ),
                    ],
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
