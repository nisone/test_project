import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/services/stream_chat_service.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

@RoutePage()
class ManageGroupMembersPage extends StatefulWidget {
  const ManageGroupMembersPage({
    required this.channel,
    super.key,
  });
  final Channel channel;

  @override
  State<ManageGroupMembersPage> createState() => _ManageGroupMembersPageState();
}

class _ManageGroupMembersPageState extends State<ManageGroupMembersPage> {
  final StreamChatService _streamChatService = getIt<StreamChatService>();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  List<GroupMember> _allMembers = [];
  List<GroupMember> _filteredMembers = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchMembers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _fetchMembers() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final members = await _streamChatService.getGroupMembers(widget.channel);

      if (mounted) {
        setState(() {
          _allMembers = members;
          _filterMembers(_searchController.text);
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Failed to load members';
          _isLoading = false;
        });
      }
    }
  }

  void _filterMembers(String query) {
    if (query.isEmpty) {
      _filteredMembers = List.from(_allMembers);
    } else {
      final lowercaseQuery = query.toLowerCase();
      _filteredMembers = _allMembers.where((member) {
        final name = member.user.name.toLowerCase();
        final id = member.user.id.toLowerCase();
        return name.contains(lowercaseQuery) || id.contains(lowercaseQuery);
      }).toList();
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      _filterMembers(query);
    });
  }

  Future<void> _showMemberOptions(GroupMember member) async {
    final currentUserId = _streamChatService.currentUserId;
    if (currentUserId == null) return;

    // Determine available actions based on permissions
    final canManage = _streamChatService.canManageMembers(widget.channel);
    final isOwner = _streamChatService.isChannelOwner(widget.channel);

    // Cannot manage self or manage owner (unless self, but self cannot affect own role here easily)
    if (member.user.id == currentUserId || member.isOwner) {
      // Ideally we might show "Leave Group" for self, but requirements specifically focused on managing others.
      // If user clicks on self, maybe just show info or nothing.
      // Let's assume this is for managing OTHER members as implied by "make admin", "remove" etc.
      return;
    }

    if (!canManage) return; // Regular members can't manage others

    await showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        actions: [
          // Make/Remove Admin - Only Owner can do this
          if (isOwner)
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                _toggleAdminRole(member);
              },
              child: Text(
                member.isAdmin ? 'Remove as Admin' : 'Make Admin',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -.43,
                ),
              ),
            ),

          // Remove from Group - Owner and Admins (but admins can't remove other admins)
          if (isOwner || (canManage && !member.isAdmin))
            CupertinoActionSheetAction(
              isDestructiveAction: true,
              onPressed: () {
                Navigator.pop(context);
                _removeMember(member);
              },
              child: const Text(
                'Remove from Group',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -.43,
                ),
              ),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            'Cancel',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w400,
              letterSpacing: -.43,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _toggleAdminRole(GroupMember member) async {
    final result = member.isAdmin
        ? await _streamChatService.demoteToMember(
            channel: widget.channel,
            userId: member.user.id,
          )
        : await _streamChatService.promoteToAdmin(
            channel: widget.channel,
            userId: member.user.id,
          );

    if (mounted) {
      if (result.isSuccess) {
        AppSnackBar.showSuccessSnackBar(
          context,
          'Role updated successfully',
        );
        // Refresh list
        _fetchMembers();
      } else {
        _showError(result.errorMessage ?? 'Failed to update role');
      }
    }
  }

  Future<void> _removeMember(GroupMember member) async {
    final result = await _streamChatService.removeGroupMember(
      channel: widget.channel,
      userId: member.user.id,
    );

    if (mounted) {
      if (result.isSuccess) {
        AppSnackBar.showSuccessSnackBar(
          context,
          'Member removed successfully',
        );
        _fetchMembers();
      } else {
        _showError(result.errorMessage ?? 'Failed to remove member');
      }
    }
  }

  void _showError(String message) {
    AppSnackBar.showFailureSnackBar(
      context,
      message,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
        previousPageTitle: 'Back',
        middle: Text(
          widget.channel.extraData['name'] as String? ?? 'Group Members',
        ),
        transitionBetweenRoutes: false,
        border: const Border(),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              spacing: 16,
              children: [
                Expanded(
                  child: CupertinoSearchTextField(
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    placeholder: 'Search',
                    onChanged: _onSearchChanged,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    _searchController.clear();
                    _onSearchChanged('');
                    FocusScope.of(context).unfocus();
                  },
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  const SizedBox(height: 16),
                  CupertinoButton(
                    onPressed: _fetchMembers,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(top: 8),
              itemCount: _filteredMembers.length,
              itemBuilder: (context, index) {
                final member = _filteredMembers[index];
                // Show header or separator if needed? Not requested.
                // Just list items.
                return Column(
                  children: [
                    _MemberManagementListTile(
                      member: member,
                      onTap: () => _showMemberOptions(member),
                      isCurrentUser:
                          member.user.id == _streamChatService.currentUserId,
                    ),
                    const SizedBox(height: 16),
                  ],
                );
              },
            ),
    );
  }
}

class _MemberManagementListTile extends StatelessWidget {
  const _MemberManagementListTile({
    required this.member,
    required this.onTap,
    required this.isCurrentUser,
  });
  final GroupMember member;
  final VoidCallback onTap;
  final bool isCurrentUser;

  @override
  Widget build(BuildContext context) {
    return CupertinoListTile(
      // Ensure we don't trigger the tap if it's the current user (assuming we only want to manage others)
      // Although user might want to see their own role.
      // The _showMemberOptions logic handles permission checks, so onTap can always be passed.
      // But visually we might want to disable it if no actions are available?
      // For now, let's keep it clickable but handle logic in handler.
      // The requirement says "when click show the menu...", implying interactivity.
      onTap: onTap,
      backgroundColor: Colors.transparent,
      leading: CircleAvatar(
        radius: 19,
        backgroundColor: CupertinoColors.systemGrey4,
        backgroundImage: member.user.image != null
            ? CachedNetworkImageProvider(member.user.image!)
            : null,
        child: member.user.image == null
            ? Text(
                (member.user.name.isNotEmpty
                        ? member.user.name[0]
                        : member.user.id[0])
                    .toUpperCase(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              )
            : null,
      ),
      title: Row(
        spacing: 4,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            member.user.extraData['fullname'] as String? ?? member.user.name,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w600,
              fontSize: 16,
              letterSpacing: -.3,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (member.user.extraData['isVerified'] as bool? ?? false)
            Icon(
              CupertinoIcons.checkmark_circle_fill,
              size: 16,
              color: Theme.of(context).colorScheme.primary,
            ),
        ],
      ),
      subtitle: Text(
        '@${member.user.extraData['username'] as String? ?? ''}',
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: -.3,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Show Admin/Owner badge if applicable? Not explicitly updated in design, but helpful.
          // Design just shows ellipsis.
          // We will just show ellipsis for everyone except maybe current user if we want.
          // But the request says "user list item should have elipses button".
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: onTap,
            child: const Icon(
              CupertinoIcons.ellipsis,
              color: CupertinoColors.black, // Or system grey
            ),
          ),
        ],
      ),
    );
  }
}
