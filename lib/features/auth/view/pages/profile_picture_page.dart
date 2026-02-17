import 'dart:async';
import 'dart:collection';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_svg.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/status_bar_icons.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/core/utils/picker.dart';
import 'package:naija_impact/features/auth/view_model/auth_bloc/auth_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/r.dart';

@Preview(group: 'Auth', name: 'Profile picture page', size: Size(402, 874))
Widget profilePicturePagePreview() {
  return const ProfilePicturePage();
}

@RoutePage()
class ProfilePicturePage extends StatefulWidget {
  const ProfilePicturePage({super.key});

  @override
  State<ProfilePicturePage> createState() => _ProfilePicturePageState();
}

class _ProfilePicturePageState extends State<ProfilePicturePage> {
  final _page = 'profile-picture-page';
  File? _selectedImage;
  bool _isUploading = false;
  late final AuthBloc _authBloc;

  @override
  void initState() {
    super.initState();
    _authBloc = getIt<AuthBloc>();
  }

  @override
  void dispose() {
    _authBloc.close();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final result = await pickFiles(
      FileType.image,
      allowMultiple: false,
    );

    if (result != null && result.files.isNotEmpty) {
      final filePath = result.files.first.path;
      if (filePath != null) {
        setState(() {
          _selectedImage = File(filePath);
        });
      }
    }
  }

  Future<void> _uploadAndContinue() async {
    if (_selectedImage == null) {
      AppSnackBar.showFailureSnackBar(
        context,
        context.l10n.authSelectImage,
      );
      return;
    }

    setState(() {
      _isUploading = true;
    });

    try {
      final imageUrl = await uploadImageToStorage(
        _selectedImage!,
        path: StorageConstants.media,
      );

      if (imageUrl != null && mounted) {
        _authBloc.add(
          AuthEvent.updateProfilePicture(
            HashMap.from({
              'image_url': imageUrl,
            }),
          ),
        );
      } else {
        if (mounted) {
          setState(() {
            _isUploading = false;
          });
          AppSnackBar.showFailureSnackBar(
            context,
            context.l10n.authUploadFailed,
          );
        }
      }
    } on Exception {
      if (mounted) {
        setState(() {
          _isUploading = false;
        });
        AppSnackBar.showFailureSnackBar(
          context,
          context.l10n.authUploadError,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    StatusBarIcons.setIconsColor(context);
    return BlocConsumer<AuthBloc, AuthState>(
      bloc: _authBloc,
      listener: (BuildContext context, AuthState state) {
        if (state.status == CommonStateStatus.success) {
          unawaited(context.replaceRoute(const SuccessRoute()));
        } else if (state.status == CommonStateStatus.failure) {
          setState(() {
            _isUploading = false;
          });
          AppSnackBar.showFailureSnackBar(
            context,
            state.failureMessage,
          );
        }
      },
      builder: (BuildContext context, AuthState state) {
        final isLoading =
            _isUploading || state.status == CommonStateStatus.loading;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    48.toSizedBoxVertical,

                    // Profile picture text
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: AppText(
                          text: context.l10n.authProfilePicture,
                          fontWeight: FontWeight.bold,
                          fontSize: 34,
                        ),
                      ),
                    ),

                    // Image placeholder or selected image
                    Center(
                      child: GestureDetector(
                        onTap: isLoading ? null : _pickImage,
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.surfaceContainerHighest,
                          backgroundImage: _selectedImage != null
                              ? FileImage(_selectedImage!)
                              : null,
                          child: _selectedImage == null
                              ? const AppSvg(
                                  assetName: AssetIcons.imagePlaceholder,
                                  dimension: 50,
                                )
                              : null,
                        ),
                      ),
                    ),
                    95.toSizedBoxVertical,

                    AppButton.primaryButton(
                      context: context,
                      isLoading: isLoading,
                      isDisable: _selectedImage == null,
                      text: context.l10n.authContinue,
                      onPressed: _uploadAndContinue,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
