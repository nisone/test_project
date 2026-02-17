import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/services/media_service.dart';
import 'package:naija_impact/core/services/stream_chat_service.dart';
import 'package:naija_impact/core/utils/picker.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

@RoutePage()
class CreateGroupPage extends StatefulWidget {
  const CreateGroupPage({
    required this.selectedUsers,
    super.key,
  });
  final List<User> selectedUsers;

  @override
  State<CreateGroupPage> createState() => _CreateGroupPageState();
}

class _CreateGroupPageState extends State<CreateGroupPage> {
  final StreamChatService _streamChatService = getIt<StreamChatService>();
  final TextEditingController _groupNameController = TextEditingController();
  final FocusNode _groupNameFocusNode = FocusNode();

  FilePickerResult? _selectedImage;
  bool _isCreating = false;
  String? _error;

  // Permission settings
  bool _membersCanAdd = true;
  bool _requireJoinApproval = false;

  @override
  void dispose() {
    _groupNameController.dispose();
    _groupNameFocusNode.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final result = await pickFiles(FileType.image, allowMultiple: false);
    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _selectedImage = result;
      });
    }
  }

  Future<void> _createGroup() async {
    final groupName = _groupNameController.text.trim();
    if (groupName.isEmpty) {
      setState(() {
        _error = 'Please enter a group name';
      });
      return;
    }

    setState(() {
      _isCreating = true;
      _error = null;
    });

    try {
      String? imageUrl;

      // Upload image if selected
      if (_selectedImage != null && _selectedImage!.files.isNotEmpty) {
        EasyLoading.show(
          status: 'Uploading image...',
          maskType: EasyLoadingMaskType.custom,
        );
        final file = File(_selectedImage!.files.first.path!);
        imageUrl = await MediaService().uploadFile(
          file,
          folder: StorageConstants.media,
        );
        EasyLoading.dismiss();
      }

      // Get member IDs
      final memberIds = widget.selectedUsers.map((user) => user.id).toList();

      // Create group channel using the service
      EasyLoading.show(
        status: 'Creating group...',
        maskType: EasyLoadingMaskType.custom,
      );
      final channel = await _streamChatService.createGroupChannel(
        groupId: DateTime.now().millisecondsSinceEpoch.toString(),
        groupName: groupName,
        groupImage: imageUrl,
        initialMemberIds: memberIds,
        membersCanAdd: _membersCanAdd,
        requireJoinApproval: _requireJoinApproval,
      );
      EasyLoading.dismiss();

      if (channel != null && mounted) {
        // Navigate to the message page with the new channel
        context.router.popUntil(
          (route) => route.settings.name == HomeRoute.name,
        );
        context.router.push(
          MessageRoute(
            channel: channel,
            userName: groupName,
            imageUrl: imageUrl ?? '',
          ),
        );
      } else {
        setState(() {
          _error = 'Failed to create group';
          _isCreating = false;
        });
      }
    } catch (e) {
      EasyLoading.dismiss();
      if (mounted) {
        setState(() {
          _error = 'Error creating group: $e';
          _isCreating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CupertinoNavigationBar(
          backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
          previousPageTitle: 'Back',
          middle: const Text('Settings'),
          border: const Border(),
          trailing: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: _isCreating ? null : _createGroup,
            child: _isCreating
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Group Image Section
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: GestureDetector(
                    onTap: _pickImage,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 45,
                          backgroundColor: CupertinoColors.systemGrey4,
                          backgroundImage: _selectedImage != null
                              ? FileImage(
                                  File(_selectedImage!.files.first.path!),
                                )
                              : null,
                          child: _selectedImage == null
                              ? const Icon(
                                  CupertinoIcons.group_solid,
                                  size: 40,
                                  color: CupertinoColors.white,
                                )
                              : null,
                        ),
                        // Camera icon overlay
                        // Positioned(
                        //   bottom: 0,
                        //   right: 0,
                        //   child: Container(
                        //     width: 28,
                        //     height: 28,
                        //     decoration: BoxDecoration(
                        //       color: Theme.of(context).colorScheme.primary,
                        //       shape: BoxShape.circle,
                        //       border: Border.all(
                        //         color: Theme.of(context)
                        //             .colorScheme
                        //             .inverseSurface,
                        //         width: 2,
                        //       ),
                        //     ),
                        //     child: const Icon(
                        //       CupertinoIcons.camera_fill,
                        //       size: 14,
                        //       color: CupertinoColors.white,
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
              ),

              if (_error != null)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

              // Group Name Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'GROUP NAME',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: CupertinoTextField(
                  controller: _groupNameController,
                  focusNode: _groupNameFocusNode,
                  placeholder: 'Enter Group Name',
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  placeholderStyle: const TextStyle(
                    color: CupertinoColors.systemGrey,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Members Can Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'Members can',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -.43,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              CupertinoListSection.insetGrouped(
                backgroundColor: Colors.transparent,
                dividerMargin: 0,
                hasLeading: false,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                children: [
                  CupertinoListTile(
                    padding: const EdgeInsets.only(left: 16, right: 10),
                    title: Text(
                      'Add other members',
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                    trailing: CupertinoSwitch(
                      activeTrackColor: CupertinoColors.activeGreen,
                      value: _membersCanAdd,
                      onChanged: (value) {
                        setState(() {
                          _membersCanAdd = value;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),
              const Divider(
                height: .33,
                thickness: .3,
                indent: 32,
                endIndent: 16,
              ),
              const SizedBox(height: 16),

              // Admins Can Section
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 32),
              //   child: Text(
              //     'Admins can',
              //     style: TextStyle(
              //       fontSize: 24,
              //       fontWeight: FontWeight.w600,
              //       letterSpacing: -.43,
              //     ),
              //   ),
              // ),
              // const SizedBox(height: 16),
              // CupertinoListSection.insetGrouped(
              //   backgroundColor: Colors.transparent,
              //   dividerMargin: 0,
              //   hasLeading: false,
              //   margin: const EdgeInsets.symmetric(horizontal: 16),
              //   decoration: BoxDecoration(
              //     color: Colors.transparent,
              //     borderRadius: BorderRadius.circular(10),
              //   ),
              //   children: [
              //     CupertinoListTile(
              //       padding: const EdgeInsets.only(left: 16, right: 10),
              //       title: Text(
              //         'Approve join requests',
              //         style: TextStyle(
              //           fontSize: 16,
              //           letterSpacing: -.43,
              //           color: Theme.of(context)
              //               .colorScheme
              //               .onSurface
              //               .withValues(alpha: 0.6),
              //         ),
              //       ),
              //       subtitle: Text(
              //         'When turned on, admins must approve anyone who wants to join the group',
              //         maxLines: 3,
              //         style: TextStyle(
              //           fontSize: 14,
              //           color: Theme.of(context)
              //               .colorScheme
              //               .onSurface
              //               .withValues(alpha: 0.6),
              //         ),
              //       ),
              //       trailing: CupertinoSwitch(
              //         activeTrackColor: CupertinoColors.activeGreen,
              //         value: _requireJoinApproval,
              //         onChanged: (value) {
              //           setState(() {
              //             _requireJoinApproval = value;
              //           });
              //         },
              //       ),
              //     ),
              //   ],
              // ),

              // const SizedBox(height: 16),
              // const Divider(
              //   height: .33,
              //   thickness: .3,
              //   indent: 32,
              //   endIndent: 16,
              // ),
              // const SizedBox(height: 16),

              // Selected Members Section Matches
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'MEMBERS (${widget.selectedUsers.length})',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: widget.selectedUsers.length,
                itemBuilder: (context, index) {
                  final user = widget.selectedUsers[index];
                  return _MemberListTile(user: user);
                },
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _MemberListTile extends StatelessWidget {
  const _MemberListTile({required this.user});
  final User user;

  @override
  Widget build(BuildContext context) {
    return CupertinoListTile(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      leading: CircleAvatar(
        radius: 22,
        backgroundColor: CupertinoColors.systemGrey4,
        backgroundImage: user.image != null
            ? CachedNetworkImageProvider(user.image!)
            : null,
        child: user.image == null
            ? Text(
                (user.name.isNotEmpty ? user.name[0] : user.id[0])
                    .toUpperCase(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              )
            : null,
      ),
      title: Text(
        user.name.isNotEmpty ? user.name : user.id,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: user.name.isNotEmpty
          ? Text(
              '@${user.extraData['username'] as String? ?? ''}',
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
                fontSize: 13,
              ),
            )
          : null,
    );
  }
}
