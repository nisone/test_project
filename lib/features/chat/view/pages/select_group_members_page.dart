import 'dart:async';
import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/services/stream_chat_service.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

@RoutePage()
class SelectGroupMembersPage extends StatefulWidget {
  const SelectGroupMembersPage({
    super.key,
    this.channel,
  });

  /// If provided, the page will add members to this existing channel
  /// If null, the page will navigate to CreateGroupRoute to create a new group
  final Channel? channel;

  @override
  State<SelectGroupMembersPage> createState() => _SelectGroupMembersPageState();
}

class _SelectGroupMembersPageState extends State<SelectGroupMembersPage> {
  final StreamChatService _streamChatService = getIt<StreamChatService>();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  List<User> _filteredUsers = [];
  final Set<User> _selectedUsers = {};
  Set<String> _existingMemberIds = {};
  bool _isLoading = true;
  bool _isAddingMembers = false;
  String? _error;
  Timer? _debounceTimer;

  /// Whether this page is being used to add members to an existing group
  bool get _isAddToExistingGroup => widget.channel != null;

  @override
  void initState() {
    super.initState();
    _loadExistingMembers();
    _fetchUsers();
  }

  void _loadExistingMembers() {
    if (_isAddToExistingGroup) {
      final members = widget.channel!.state?.members ?? [];
      _existingMemberIds = members.map((m) => m.userId ?? '').toSet();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  Future<void> _fetchUsers({String? query}) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final currentUserId = _streamChatService.currentUserId;
      final client = _streamChatService.client;

      // Validate required data
      if (currentUserId == null || currentUserId.isEmpty) {
        throw Exception('Current user ID is not available. Please try again.');
      }

      // Build filter based on query
      Filter filter;
      if (query != null && query.isNotEmpty) {
        filter = Filter.and([
          Filter.notEqual('id', currentUserId),
          Filter.or([
            Filter.autoComplete('name', query),
            Filter.autoComplete('id', query),
          ]),
        ]);
      } else {
        filter = Filter.notEqual('id', currentUserId);
      }

      final response = await client
          .queryUsers(
            filter: filter,
            sort: [SortOption.asc('name')],
            pagination: const PaginationParams(limit: 50),
          )
          .timeout(
            const Duration(seconds: 60),
            onTimeout: () =>
                throw TimeoutException('Request timed out. Please try again.'),
          );

      if (mounted) {
        // Filter out existing members when adding to an existing group
        var users = response.users;
        if (_isAddToExistingGroup && _existingMemberIds.isNotEmpty) {
          users = users
              .where((user) => !_existingMemberIds.contains(user.id))
              .toList();
        }

        setState(() {
          _filteredUsers = users;
          _isLoading = false;
        });
      }
    } on TimeoutException catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Request timed out. Please try again.';
          _isLoading = false;
        });
      }
      log(e.message ?? 'Request timed out. Please try again.');
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString().replaceFirst('Exception: ', '');
          _isLoading = false;
        });
      }
      log('Error fetching users: $e');
    }
  }

  void _onSearchChanged(String query) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      _fetchUsers(query: query);
    });
  }

  void _toggleUserSelection(User user) {
    setState(() {
      if (_selectedUsers.contains(user)) {
        _selectedUsers.remove(user);
      } else {
        _selectedUsers.add(user);
      }
    });
  }

  void _removeSelectedUser(User user) {
    setState(() {
      _selectedUsers.remove(user);
    });
  }

  Future<void> _onDonePressed() async {
    if (_selectedUsers.isEmpty) return;

    if (_isAddToExistingGroup) {
      // Add members to existing group
      await _addMembersToGroup();
    } else {
      // Navigate to create group page
      context.router.push(
        CreateGroupRoute(selectedUsers: _selectedUsers.toList()),
      );
    }
  }

  Future<void> _addMembersToGroup() async {
    if (_isAddingMembers) return;

    setState(() {
      _isAddingMembers = true;
    });

    try {
      final memberIds = _selectedUsers.map((user) => user.id).toList();
      final result = await _streamChatService.addGroupMembers(
        channel: widget.channel!,
        userIds: memberIds,
      );

      if (mounted) {
        if (result.isSuccess) {
          // Show success and pop back
          Navigator.of(context).pop();
        } else {
          _showError(result.errorMessage ?? 'Failed to add members');
        }
      }
    } catch (e) {
      if (mounted) {
        _showError('Error adding members: $e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isAddingMembers = false;
        });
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
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        onPressed: _selectedUsers.isNotEmpty && !_isAddingMembers
            ? _onDonePressed
            : null,
        child: _isAddingMembers
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: CupertinoColors.white,
                ),
              )
            : const Icon(Icons.arrow_forward_rounded),
      ),
      appBar: CupertinoNavigationBar(
        backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
        previousPageTitle: 'Back',
        middle: const Text('Add Group Members'),
        transitionBetweenRoutes: false,
        border: const Border(),
        // trailing: _selectedUsers.isNotEmpty
        //     ? CupertinoButton(
        //         padding: EdgeInsets.zero,
        //         onPressed: _onDonePressed,
        //         child: const Text('Next'),
        //       )
        //     : null,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: // Search field
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              spacing: 16,
              children: [
                Expanded(
                  child: CupertinoSearchTextField(
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    placeholder: 'Search users',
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
                    _selectedUsers.clear();
                    setState(() {});
                  },
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          // Selected users horizontal list
          if (_selectedUsers.isNotEmpty) ...[
            SizedBox(
              height: 95,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _selectedUsers.length,
                itemBuilder: (context, index) {
                  final user = _selectedUsers.elementAt(index);
                  return _SelectedUserChip(
                    user: user,
                    onRemove: () => _removeSelectedUser(user),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
          // Users list
          Expanded(
            child: _buildUsersList(),
          ),
        ],
      ),
    );
  }

  Widget _buildUsersList() {
    // Show empty state message if search field is empty
    if (_searchController.text.isEmpty) {
      return Center(
        child: Text(
          'Type to search users',
          style: TextStyle(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      );
    }

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'An error occurred while loading users',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
            const SizedBox(height: 16),
            CupertinoButton(
              onPressed: _fetchUsers,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_filteredUsers.isEmpty) {
      return Center(
        child: Text(
          'No users found',
          style: TextStyle(
            color: Theme.of(
              context,
            ).colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: _filteredUsers.length,
      itemBuilder: (context, index) {
        final user = _filteredUsers[index];
        final isSelected = _selectedUsers.contains(user);

        return Column(
          children: [
            _UserListTile(
              user: user,
              isSelected: isSelected,
              onTap: () => _toggleUserSelection(user),
            ),
            const SizedBox(
              height: 16,
            ),
          ],
        );
      },
    );
  }
}

class _SelectedUserChip extends StatelessWidget {
  const _SelectedUserChip({
    required this.user,
    required this.onRemove,
  });
  final User user;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: CupertinoColors.systemGrey4,
                backgroundImage: user.image != null
                    ? CachedNetworkImageProvider(user.image!)
                    : null,
                child: user.image == null
                    ? Text(
                        (user.name.isNotEmpty ? user.name[0] : user.id[0])
                            .toUpperCase(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemGrey,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      CupertinoIcons.xmark,
                      size: 12,
                      color: CupertinoColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // const SizedBox(height: 4),
          // SizedBox(
          //   width: 60,
          //   child: Text(
          //     user.name.isNotEmpty ? user.name : user.id,
          //     style: TextStyle(
          //       fontSize: 12,
          //       color: Theme.of(context).colorScheme.onSurface,
          //     ),
          //     maxLines: 1,
          //     overflow: TextOverflow.ellipsis,
          //     textAlign: TextAlign.center,
          //   ),
          // ),
        ],
      ),
    );
  }
}

class _UserListTile extends StatelessWidget {
  const _UserListTile({
    required this.user,
    required this.isSelected,
    required this.onTap,
  });
  final User user;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CupertinoListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 19,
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
      title: Row(
        spacing: 4,
        children: [
          Text(
            user.extraData['fullname'] as String? ?? user.name,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w600,
              fontSize: 16,
              letterSpacing: -.3,
            ),
          ),
          if (user.extraData['isVerified'] as bool? ?? false)
            Icon(
              CupertinoIcons.checkmark_circle_fill,
              size: 16,
              color: Theme.of(context).colorScheme.primary,
            ),
        ],
      ),
      subtitle: Text(
        '@${user.extraData['username'] as String? ?? ''}',
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: -.3,
        ),
      ),
      trailing: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : CupertinoColors.systemGrey3,
            width: 2,
          ),
        ),
        child: isSelected
            ? const Icon(
                CupertinoIcons.checkmark,
                size: 14,
                color: CupertinoColors.white,
              )
            : null,
      ),
    );
  }
}
