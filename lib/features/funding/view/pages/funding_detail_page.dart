import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/features/funding/model/funding_model.dart';
import 'package:naija_impact/features/funding/model_view/funding_bloc.dart';
import 'package:naija_impact/features/funding/view/widget/donate_to_project_bottom_sheet.dart';
import 'package:naija_impact/features/funding/view/widget/support_campaign_bottom_sheet.dart';

@RoutePage()
class FundingDetailPage extends StatefulWidget {
  const FundingDetailPage({super.key, this.id, this.funding})
    : assert(id != null || funding != null, 'id or funding must be passed');

  final String? id;
  final FundingModel? funding;

  @override
  State<FundingDetailPage> createState() => _FundingDetailPageState();
}

class _FundingDetailPageState extends State<FundingDetailPage> {
  late final FundingBloc _fundingBloc;
  late FundingModel _funding;
  @override
  void initState() {
    _fundingBloc = getIt<FundingBloc>();
    // if widget.funding != null then _funding = widget.funding
    // else fetch usign id using _fundingBloc
    if (widget.funding != null) {
      _funding = widget.funding!;
    } else {
      _fundingBloc.add(
        FundingEvent.getFunding(
          widget.id!,
          onSuccess: (funding) {
            setState(() {
              _funding = funding!;
            });
          },
        ),
      );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accentColor = colorScheme.primary;
    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: CupertinoTheme.of(context).barBackgroundColor,

        previousPageTitle: 'back',
        middle: Text(
          _funding.fundingType == FundingType.campaign
              ? 'Campaign Details'
              : 'Project Details',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 17,
            color: colorScheme.onSurface,
          ),
        ),
        trailing: (authProfileNotifier.value?.id == _funding.createdBy?.id)
            ? CupertinoButton(
                sizeStyle: CupertinoButtonSize.small,
                padding: EdgeInsets.zero,
                onPressed: () async {
                  if (_funding.fundingType == FundingType.campaign) {
                    final result = await context.pushRoute<FundingModel?>(
                      EditCampaignRoute(funding: _funding),
                    );
                    if (result != null) {
                      setState(() {
                        _funding = result;
                      });
                    }
                  } else {
                    final result = await context.pushRoute<FundingModel?>(
                      EditProjectRoute(funding: _funding),
                    );
                    if (result != null) {
                      setState(() {
                        _funding = result;
                      });
                    }
                  }
                },
                child: Text(
                  'Edit',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 17,
                    letterSpacing: -.43,
                  ),
                ),
              )
            : CupertinoButton(
                sizeStyle: CupertinoButtonSize.small,
                padding: EdgeInsets.zero,
                onPressed: () {
                  if (_funding.fundingType == FundingType.campaign) {
                    unawaited(
                      SupportCampaignBottomSheet.show(
                        context,
                        _funding,
                      ),
                    );
                  } else {
                    unawaited(
                      DonateToProjectBottomSheet.show(
                        context,
                        _funding,
                      ),
                    );
                  }
                },
                child: Text(
                  _funding.fundingType == FundingType.campaign
                      ? 'Support'
                      : 'Donate',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 17,
                    letterSpacing: -.43,
                  ),
                ),
              ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
                    image: CachedNetworkImageProvider(
                      _funding.coverImageUrl ?? '',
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
                  AppText(
                    text: _funding.title,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  4.toVert,
                  AppText(
                    text:
                        '${_funding.categoryName} By ${_funding.createdBy?.fullname ?? ''}, ${DateFormat('d MMMM, yyyy').format(_funding.createdAt?.toLocal() ?? DateTime.now())}',
                    fontSize: 12,
                  ),
                  20.toVert,
                  LinearProgressIndicator(
                    value: (_funding.amountRaised) / (_funding.goalAmount),
                    minHeight: 6,
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(3),
                    backgroundColor: colorScheme.surfaceDim,
                  ),
                  18.toVert,
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Satoshi',
                        color: colorScheme.onSurface,
                      ),
                      children: [
                        TextSpan(
                          text: _funding.amountRaised.toNaira,
                          style: TextStyle(
                            color: colorScheme.primary,
                          ),
                        ),
                        const TextSpan(
                          text: ' raised of ',
                        ),
                        TextSpan(
                          text: _funding.goalAmount.toNaira,
                        ),
                      ],
                    ),
                  ),

                  12.toVert,
                  AppButton.primaryButton(
                    onPressed: () {
                      if (_funding.fundingType == FundingType.campaign) {
                        unawaited(
                          SupportCampaignBottomSheet.show(
                            context,
                            _funding,
                          ),
                        );
                      } else {
                        unawaited(
                          DonateToProjectBottomSheet.show(
                            context,
                            _funding,
                          ),
                        );
                      }
                    },
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    foregroundColor: colorScheme.surfaceContainerLowest,
                    context: context,
                    text: _funding.fundingType == FundingType.campaign
                        ? 'Support this campaign'
                        : 'Donate Now',
                    borderRadius: 1000,
                  ),
                  16.toVert,
                  Text(
                    _funding.description ?? '',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurface,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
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
