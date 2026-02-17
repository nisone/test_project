import 'dart:collection';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/features/funding/model/funding_model.dart';

class FundingPostCardWidget extends StatelessWidget {
  const FundingPostCardWidget({
    required this.funding,
    super.key,
    this.onPressed,
  });
  final FundingModel funding;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 0.3, color: theme.surfaceDim),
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
                color: theme.surfaceContainerLowest,
                image: DecorationImage(
                  image: CachedNetworkImageProvider(
                    funding.coverImageUrl ?? '',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    CupertinoButton.filled(
                      sizeStyle: CupertinoButtonSize.small,
                      onPressed: null,
                      child: AppText(
                        text: funding.categoryName ?? '',
                        fontSize: 15,
                        color: theme.primary,
                      ),
                    ),

                    if (funding.impact != null && funding.impact!.isNotEmpty)
                      AppText(
                        text: 'Impact: ${funding.impact}',
                        fontSize: 12,
                        color: theme.outline,
                      ),
                  ],
                ),
                8.toVert,

                AppText(
                  text: funding.title,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                4.toVert,
                AppText(
                  text: 'By ${funding.createdBy?.fullname ?? ''}',
                  fontSize: 12,
                ),
                20.toVert,
                LinearProgressIndicator(
                  value: (funding.amountRaised) / (funding.goalAmount),
                  minHeight: 6,
                  color: theme.primary,
                  borderRadius: BorderRadius.circular(3),
                  backgroundColor: theme.surfaceDim,
                ),
                18.toVert,
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Satoshi',
                      color: theme.onSurface,
                    ),
                    children: [
                      TextSpan(
                        text: funding.amountRaised.toNaira,
                        style: TextStyle(
                          color: theme.primary,
                        ),
                      ),
                      const TextSpan(
                        text: ' raised of ',
                      ),
                      TextSpan(
                        text: funding.goalAmount.toNaira,
                      ),
                    ],
                  ),
                ),

                12.toVert,
                AppButton.primaryButton(
                  onPressed: onPressed,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  foregroundColor: theme.surfaceContainerLowest,
                  context: context,
                  text: funding.fundingType == FundingType.campaign
                      ? 'Support this campaign'
                      : 'Donate Now',
                  borderRadius: 1000,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
