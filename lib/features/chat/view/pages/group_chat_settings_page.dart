import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/services/media_service.dart';
import 'package:naija_impact/core/services/stream_chat_service.dart';
import 'package:naija_impact/core/utils/picker.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

@RoutePage()
class GroupChatSettingsPage extends StatefulWidget {
  const GroupChatSettingsPage({
    required this.channel,
    super.key,
  });

  final Channel channel;

  @override
  State<GroupChatSettingsPage> createState() => _GroupChatSettingsPageState();
}

class _GroupChatSettingsPageState extends State<GroupChatSettingsPage> {
  final StreamChatService _streamChatService = getIt<StreamChatService>();
  final TextEditingController _groupNameController = TextEditingController();

  FilePickerResult? _selectedImage;
  bool _membersCanAdd = true;
  bool _requireJoinApproval = false;
  bool _isSaving = false;

  String? _currentImageUrl;

  @override
  void initState() {
    super.initState();
    _initializeValues();
  }

  void _initializeValues() {
    final channel = widget.channel;
    _groupNameController.text = channel.extraData['name'] as String? ?? '';
    _currentImageUrl = channel.extraData['image'] as String?;
    _membersCanAdd = _streamChatService.getMembersCanAdd(channel);
    _requireJoinApproval = _streamChatService.getRequireJoinApproval(channel);
  }

  Future<void> _pickImage() async {
    final result = await pickFiles(FileType.image, allowMultiple: false);
    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _selectedImage = result;
      });
    }
  }

  Future<void> _saveChanges() async {
    if (_isSaving) return;

    setState(() {
      _isSaving = true;
    });

    try {
      String? newImageUrl;

      // Upload new image if selected
      if (_selectedImage != null && _selectedImage!.files.isNotEmpty) {
        final file = File(_selectedImage!.files.first.path!);
        newImageUrl = await MediaService().uploadFile(
          file,
          folder: StorageConstants.media,
        );
      }

      // Update group info (name and image)
      final groupName = _groupNameController.text.trim();
      if (groupName.isNotEmpty || newImageUrl != null) {
        final infoResult = await _streamChatService.updateGroupInfo(
          channel: widget.channel,
          name: groupName.isNotEmpty ? groupName : null,
          imageUrl: newImageUrl,
        );

        if (!infoResult.isSuccess && mounted) {
          _showError(infoResult.errorMessage ?? 'Failed to update group info');
          setState(() {
            _isSaving = false;
          });
          return;
        }
      }

      // Update permissions
      final permResult = await _streamChatService.updateGroupPermissions(
        channel: widget.channel,
        membersCanAdd: _membersCanAdd,
        requireJoinApproval: _requireJoinApproval,
      );

      if (mounted) {
        if (permResult.isSuccess) {
          Navigator.pop(context);
        } else {
          _showError(permResult.errorMessage ?? 'Failed to update permissions');
        }
      }
    } catch (e) {
      if (mounted) {
        _showError('Error saving changes: $e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Future<void> _deleteGroup() async {
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Delete Group'),
        content: const Text(
          'Are you sure you want to delete this group? This action cannot be undone.',
        ),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            child: const Text('Delete'),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final result = await _streamChatService.deleteGroup(widget.channel);
      if (mounted) {
        if (result.isSuccess) {
          // Pop back to chats list
          Navigator.of(context).popUntil((route) => route.isFirst);
        } else {
          _showError(result.errorMessage ?? 'Failed to delete group');
        }
      }
    }
  }

  void _showError(String message) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _groupNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isOwner = _streamChatService.isChannelOwner(widget.channel);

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
            onPressed: _isSaving ? null : _saveChanges,
            child: _isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    'Save',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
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
                              : (_currentImageUrl != null
                                        ? CachedNetworkImageProvider(
                                            _currentImageUrl!,
                                          )
                                        : null)
                                    as ImageProvider?,
                          child:
                              (_selectedImage == null &&
                                  _currentImageUrl == null)
                              ? const Icon(
                                  CupertinoIcons.group_solid,
                                  size: 40,
                                  color: CupertinoColors.white,
                                )
                              : null,
                        ),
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

              const SizedBox(height: 50),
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
              const SizedBox(
                height: 16,
              ),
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
                    padding: const EdgeInsets.only(
                      left: 16,
                      right: 10,
                    ),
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
              // const SizedBox(
              //   height: 16,
              // ),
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
              //       padding: const EdgeInsets.only(
              //         left: 16,
              //         right: 10,
              //       ),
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

              // // Members Section
              // const SizedBox(height: 16),
              // const Divider(
              //   height: .33,
              //   thickness: .3,
              //   indent: 32,
              //   endIndent: 16,
              // ),
              // const SizedBox(height: 16),
              // Members count row with Add button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  spacing: 8,
                  children: [
                    StreamBuilder<int>(
                      stream: widget.channel.state?.membersStream.map(
                        (members) => members.length,
                      ),
                      initialData: widget.channel.state?.members.length ?? 0,
                      builder: (context, snapshot) {
                        final count = snapshot.data ?? 0;
                        return CupertinoButton.tinted(
                          onPressed: () {
                            context.pushRoute(
                              ManageGroupMembersRoute(channel: widget.channel),
                            );
                          },
                          sizeStyle: CupertinoButtonSize.medium,
                          child: Text(
                            '$count ${count == 1 ? 'member' : 'members'}',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -.23,
                            ),
                          ),
                        );
                      },
                    ),
                    if (_streamChatService.canManageMembers(widget.channel))
                      CupertinoButton.tinted(
                        onPressed: () {
                          // Navigate to add members page with channel
                          context.pushRoute(
                            SelectGroupMembersRoute(channel: widget.channel),
                          );
                        },
                        sizeStyle: CupertinoButtonSize.medium,
                        child: Text(
                          '+ Add',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            letterSpacing: -.23,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Delete Group Section (Owner only)
              if (isOwner) ...[
                const SizedBox(height: 40),
                Center(
                  child: CupertinoButton.tinted(
                    onPressed: _deleteGroup,
                    sizeStyle: CupertinoButtonSize.medium,
                    color: CupertinoColors.systemRed,
                    child: Text(
                      'Delete Group',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
