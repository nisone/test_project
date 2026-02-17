import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/service/model/service_model.dart';
import 'package:naija_impact/features/service/view_model/service_bloc/service_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class ServiceDetailPage extends StatefulWidget {
  const ServiceDetailPage({this.serviceId, this.service, super.key})
    : assert(
        serviceId != null || service != null,
        'Service ID or Service is required',
      );

  final String? serviceId;
  final ServiceModel? service;

  @override
  State<ServiceDetailPage> createState() => _ServiceDetailPageState();
}

class _ServiceDetailPageState extends State<ServiceDetailPage> {
  ServiceModel? _service;
  late final ServiceBloc _serviceBloc;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _serviceBloc = getIt<ServiceBloc>();
    if (widget.service != null) {
      _service = widget.service;
    } else {
      _fetchServiceDetails();
    }
  }

  Future<void> _fetchServiceDetails() async {
    if (widget.serviceId == null) return;
    setState(() => _isLoading = true);
    _serviceBloc.add(ServiceEvent.getService(serviceId: widget.serviceId!));
  }

  Future<void> _launchPhoneCall() async {
    final phoneNumber = _service?.phoneNumber;
    if (phoneNumber == null || phoneNumber.isEmpty) {
      if (mounted) {
        AppSnackBar.showFailureSnackBar(
          context,
          'No phone number available for this service',
        );
      }
      return;
    }

    final uri = Uri(scheme: 'tel', path: phoneNumber.nigeriaFormattedNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (mounted) {
        AppSnackBar.showFailureSnackBar(
          context,
          'Could not launch phone dialer',
        );
      }
    }
  }

  @override
  void dispose() {
    _serviceBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return BlocProvider.value(
      value: _serviceBloc,
      child: BlocListener<ServiceBloc, ServiceState>(
        listener: (context, state) {
          if (state.status == CommonStateStatus.success &&
              state.service != null) {
            setState(() {
              _service = state.service;
              _isLoading = false;
            });
          } else if (state.status == CommonStateStatus.failure) {
            setState(() => _isLoading = false);
            AppSnackBar.showFailureSnackBar(
              context,
              state.failureMessage ?? 'Failed to load service details',
            );
          }
        },
        child: Scaffold(
          appBar: CupertinoNavigationBar(
            border: Border.all(color: const Color(0x00000000)),
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            previousPageTitle: 'back',
            middle: const AppText(
              text: 'Service',
              fontSize: 17,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.43,
            ),
          ),
          body: SafeArea(child: _buildBody(theme)),
        ),
      ),
    );
  }

  Widget _buildBody(ColorScheme theme) {
    if (_isLoading) {
      return const Center(child: AppLoadingIndicator());
    }

    if (_service == null) {
      return const Center(child: AppText(text: 'Service not found'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Image
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 150,
              width: double.maxFinite,
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: CachedNetworkImageProvider(
                    _service!.imageUrl ?? '',
                  ),
                ),
              ),
            ),
          ),
          18.toVert,

          // Category Tag
          if (_service?.categoryName != null)
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: CupertinoButton.filled(
                sizeStyle: CupertinoButtonSize.small,
                onPressed: null,
                child: AppText(
                  text: _service!.categoryName!,
                  fontSize: 15,
                  color: theme.primary,
                ),
              ),
            ),
          16.toVert,

          // Title
          AppText(
            text: _service?.title ?? 'No Title',
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
          8.toVert,

          // Description
          Text(
            _service?.description ?? 'No Description',

            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          16.toVert,

          // Location
          if (_service != null)
            Row(
              spacing: 4,
              children: [
                const Icon(
                  CupertinoIcons.placemark_fill,
                  size: 16,
                ),
                AppText(
                  text: _service!.address,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          24.toVert,

          // Provider Card
          Container(
            padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border.all(
                width: .33,
                color: Theme.of(context).colorScheme.outline,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    SizedBox.square(
                      dimension: 40,
                      child: CircleAvatar(
                        backgroundImage: _service?.userProfileImageUrl != null
                            ? CachedNetworkImageProvider(
                                _service!.userProfileImageUrl!,
                              )
                            : null,
                        child: _service?.userProfileImageUrl == null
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
                            text: _service!.userFullname ?? 'User',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          AppText(
                            text: _service!.userProfession ?? 'Unknown',
                            fontSize: 12,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                16.toVert,
                CupertinoButton.filled(
                  sizeStyle: CupertinoButtonSize.medium,
                  onPressed: _launchPhoneCall,
                  color: theme.primary,
                  borderRadius: BorderRadius.circular(1000),
                  child: AppText(
                    text: 'Contact',
                    fontSize: 15,
                    color: theme.surfaceContainerLowest,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
