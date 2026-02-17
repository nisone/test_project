import 'dart:collection';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/services/media_service.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/core/utils/picker.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';

@RoutePage()
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({required this.profileModel, super.key});
  final ProfileModel profileModel;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  // File? _imageFile;
  String? imageUrl;
  bool _isUploading = false;
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _professionController = TextEditingController();
  // final TextEditingController _locationController = TextEditingController();
  // late final ProfileBloc _profileBloc;

  @override
  void initState() {
    // _profileBloc = getIt<ProfileBloc>();
    _usernameController.text = '@${widget.profileModel.username}';
    _fullNameController.text = widget.profileModel.fullname;
    _bioController.text = widget.profileModel.bio ?? '';
    _professionController.text = widget.profileModel.profession ?? '';
    // _locationController.text = widget.profileModel. ?? '';
    super.initState();
  }

  @override
  void dispose() {
    // _profileBloc.close();
    _usernameController.dispose();
    _fullNameController.dispose();
    _bioController.dispose();
    _professionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: CupertinoNavigationBar(
        previousPageTitle: 'Back',
        trailing: CupertinoButton(
          sizeStyle: CupertinoButtonSize.small,
          padding: EdgeInsets.zero,
          onPressed: () {
            if (_fullNameController.text.isEmpty) {
              AppSnackBar.showFailureSnackBar(
                context,
                'Full name can not be empty',
              );
              return;
            }
            context.read<ProfileBloc>().add(
              ProfileEvent.updateProfile(
                HashMap.from({
                  'fullname': _fullNameController.text,
                  'bio': _bioController.text,
                  'profession': _professionController.text,
                  'profile_image_url':
                      imageUrl ?? widget.profileModel.profileImageUrl,
                }),
              ),
            );
          },
          child: const Text('Update'),
        ),
        backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
        middle: Text(
          'Edit Profile',
          style:
              theme.textTheme.headlineSmall?.copyWith(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ) ??
              TextStyle(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
      body: BlocListener<ProfileBloc, ProfileState>(
        // bloc: _profileBloc,
        listener: (context, state) {
          if (state.status == CommonStateStatus.loading) {
            EasyLoading.show(
              status: 'Updating profile',
              maskType: EasyLoadingMaskType.none,
            );
          }
          if (state.status == CommonStateStatus.success) {
            EasyLoading.dismiss();
            AppSnackBar.showSuccessSnackBar(
              context,
              'Profile updated successfully',
              onClose: () {
                Navigator.pop(context);
              },
            );
          }
          if (state.status == CommonStateStatus.failure) {
            EasyLoading.dismiss();
            AppSnackBar.showFailureSnackBar(
              context,
              'An error occured, please try again',
            );
          }
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                5.toSizedBoxVertical,
                Container(
                  height: 92,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: BoxBorder.all(color: theme.dividerColor),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          setState(() {
                            _isUploading = true;
                          });
                          final file = await pickFiles(
                            FileType.image,
                            allowMultiple: false,
                          );
                          if (file != null) {
                            await MediaService()
                                .uploadFile(
                                  File(file.files.first.path!),
                                  folder: StorageConstants.media,
                                )
                                .then((url) {
                                  setState(() {
                                    imageUrl = url;
                                  });
                                });
                            setState(() {
                              _isUploading = false;
                            });
                          }
                          setState(() {
                            _isUploading = false;
                          });
                          return;
                        },
                        child: CircleAvatar(
                          radius: 40,
                          backgroundImage: CachedNetworkImageProvider(
                            imageUrl == null
                                ? widget.profileModel.profileImageUrl!
                                : imageUrl!,
                          ),
                          child: _isUploading
                              ? const Center(
                                  child: SizedBox(
                                    height: 30,
                                    width: 30,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                    ),
                                  ),
                                )
                              : const Icon(
                                  CupertinoIcons.photo_camera,
                                  size: 30,
                                  color: Colors.white,
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
                10.toSizedBoxVertical,
                Column(
                  crossAxisAlignment: .start,
                  spacing: 5,
                  children: [
                    const AppText(
                      text: 'Full Name',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),

                    AppTextField(
                      borderSideColor: theme.disabledColor,
                      fillColor: Colors.transparent,
                      maxLength: 20,
                      controller: _fullNameController,
                    ),
                  ],
                ),
                5.toSizedBoxVertical,

                Column(
                  crossAxisAlignment: .start,
                  spacing: 5,
                  children: [
                    const AppText(
                      text: 'Username',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),

                    AppTextField(
                      borderSideColor: theme.disabledColor,
                      fillColor: Colors.transparent,
                      maxLength: 20,
                      controller: _usernameController,
                      readOnly: true,
                    ),
                  ],
                ),
                5.toSizedBoxVertical,

                Column(
                  crossAxisAlignment: .start,
                  spacing: 5,
                  children: [
                    const AppText(
                      text: 'Bio',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),

                    AppTextField(
                      borderSideColor: theme.disabledColor,
                      fillColor: Colors.transparent,
                      maxLength: 200,
                      maxLines: 3,
                      controller: _bioController,
                    ),
                  ],
                ),
                5.toSizedBoxVertical,

                Column(
                  crossAxisAlignment: .start,
                  spacing: 5,
                  children: [
                    const AppText(
                      text: 'Profession',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),

                    AppTextField(
                      borderSideColor: theme.disabledColor,
                      fillColor: Colors.transparent,
                      maxLength: 20,
                      controller: _professionController,
                    ),
                  ],
                ),
                // 5.toSizedBoxVertical,

                // Column(
                //   crossAxisAlignment: .start,
                //   spacing: 5,
                //   children: [
                //     const AppText(
                //       text: 'Location',
                //       fontSize: 20,
                //       fontWeight: FontWeight.w600,
                //     ),

                //     AppTextField(
                //       borderSideColor: theme.disabledColor,
                //       fillColor: Colors.transparent,
                //       maxLength: 20,
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
