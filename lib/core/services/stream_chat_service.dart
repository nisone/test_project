import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:crypto/crypto.dart';
import 'package:injectable/injectable.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide User;

/// Unified service for Steam Chat authentication and token management
///
/// This service handles:
/// - Login/logout with dynamic server-side token generation
/// - Automatic token refresh via SDK callbacks
/// - Security best practices (server-side token generation, JWT validation)
@lazySingleton
class StreamChatService {
  final StreamChatClient _chatClient;
  final SupabaseClient _supabase;

  // Stream controller for unread message count updates
  final _unreadCountController = StreamController<int>.broadcast();
  int _cachedUnreadCount = 0;

  StreamChatService(this._chatClient, this._supabase);

  /// Stream of unread message count updates
  Stream<int> get unreadCountStream => _unreadCountController.stream;

  /// Get current cached unread count
  int get unreadCount => _cachedUnreadCount;

  /// Generates a short, deterministic, and unique channel ID
  /// from two UUIDs by hashing their combined, sorted string representation.
  String generateShortChannelId(List<String> userIds) {
    // 1. Sort the IDs to ensure determinism (A, B) is the same as (B, A)
    userIds.sort();
    final combinedId = userIds.join('|'); // Join with a delimiter

    // 2. Hash the combined string using SHA-256 (a fixed-length, 256-bit hash)
    final bytes = utf8.encode(combinedId);
    final digest = sha256.convert(bytes);

    // 3. Convert the resulting digest (which is 64 hex characters) to Base64
    // Base64 is more efficient, using 6 bits per character instead of 4 (hex),
    // which shortens the string significantly.
    // The full SHA-256 Base64 digest is 44 characters long.
    final base64Hash = base64Url.encode(digest.bytes);

    // Truncate to the maximum safe length (e.g., 40 characters) to be safe,
    // though the full 44 is under Stream's 64-char limit.
    // A 40-character Base64 hash provides massive collision resistance.
    return 'dm_${base64Hash.substring(0, 40)}';
  }

  // Add this private helper method inside ChatRepositoryImpl
  Future<String> _getStreamToken() async {
    try {
      // 1. Invoke the Edge Function 'create-stream-token'.
      // The Supabase client automatically handles attaching the user's JWT
      // to the request headers, which is what your Edge Function needs.
      final response = await _supabase.functions.invoke(
        'create-stream-token', // The name of your deployed Edge Function
        body: {},
      );

      // 2. Check the response data and extract the token.
      if (response.status == 200 && response.data != null) {
        // The function returns {"token": "secure_jwt_string"}
        final String secureToken = response.data['token'] as String;
        return secureToken;
      }

      // Handle non-200 responses (e.g., if the function returned a 401 status)
      final errorMessage =
          response.data?['error'] as String? ??
          'Unknown error from Edge Function';
      throw Exception('Edge Function Error: $errorMessage');
    } on FunctionException catch (e) {
      // Catch specific Supabase function errors
      log(e.toString(), error: e);
      throw Exception('Supabase Function Call Failed: ${e.reasonPhrase}');
    } catch (e) {
      // Catch network/serialization errors
      throw Exception('Failed to communicate with token generator: $e');
    }
  }

  /// Connect to Stream Chat with dynamic token generation
  Future<void> loginWithDynamicToken({required String userId}) async {
    // Parallelize token fetch and user data fetch for faster initialization
    final tokenFuture = _getStreamToken();
    final userDataFuture = _supabase
        .from('users')
        .select()
        .eq('id', userId)
        .maybeSingle();

    final results = await (tokenFuture, userDataFuture).wait;

    final secureToken = results.$1;
    final userData = results.$2;

    final name = userData != null ? userData['fullname'] as String? : '';
    final image = userData?['profile_image_url'] as String?;

    // Connect the user using the secure token
    await _chatClient.connectUser(
      User(
        id: userId,
        name: name,
        image: image,
      ),
      secureToken,
    );
  }

  /// Sync the authenticated user's profile to Stream (nickname, avatar, ext)
  Future<void> syncSelfUserInfo({
    required String userId,
    required String nickname,
    String? avatarUrl,
    Map<String, Object?> extJson = const {},
  }) async {
    try {
      await _chatClient.updateUser(
        User(
          id: userId,
          name: nickname,
          image: avatarUrl,
          extraData: extJson,
        ),
      );
      log('StreamChatService: ✅ Synced user info to Stream');
    } catch (e) {
      log('StreamChatService: ❌ Failed to sync user info: $e');
    }
  }

  /// Fetch Stream user info for a list of userIds (returns cached where possible)
  Future<List<User>> fetchUserInfoByIds(
    List<String> userIds, {
    int expireSeconds = 3600,
  }) async {
    try {
      if (userIds.isEmpty) return [];
      final map = await _chatClient.queryUsers(
        filter: Filter.in_('members', userIds),
      );
      return map.users;
    } catch (e) {
      log('StreamChatService: ❌ Failed to fetch user infos: $e');
      return [];
    }
  }

  /// Logout from Stream Chat
  Future<void> logout() async {
    try {
      log('StreamChatService: Logging out');
      await _chatClient.disconnectUser(flushChatPersistence: true);
    } catch (e) {
      log('StreamChatService: Logout error: $e');
      rethrow;
    }
  }

  /// Check if user is currently logged in
  bool get isLoggedIn {
    try {
      return _chatClient.state.currentUser != null;
    } catch (e) {
      return false;
    }
  }

  /// Get current user ID
  String? get currentUserId {
    try {
      return _chatClient.state.currentUser?.id;
    } catch (e) {
      return null;
    }
  }

  /// Check if a user exists in Stream Chat
  /// Takes a userId, sanitizes it, and checks if the user exists
  /// Returns true if user exists, false otherwise
  Future<bool> checkUserExists(String userId) async {
    try {
      // Fetch user info to check if user exists
      final userInfoMap = await _chatClient.queryUsers(
        filter: Filter.and([
          Filter.equal('id', userId),
          Filter.equal('banned', false),
        ]),
      );
      final user = userInfoMap.users.firstWhere((user) => user.id == userId);

      final exists = user.name.isNotEmpty && user.image != null;
      log('StreamChatService: User $userId exists: $exists');
      return exists;
    } on StateError catch (e) {
      log('StateError: Error checking user existence: $e');
      return false;
    } catch (e) {
      log('StreamChatService: Error checking user existence: $e');
      return false;
    }
  }

  Future<Channel?> createDirectMessageChannel({
    required String otherUserId,
  }) async {
    try {
      final currentUserId = _chatClient.state.currentUser?.id;
      if (currentUserId == null) {
        throw Exception('Current user not connected to Stream Chat');
      }

      // Create a deterministic channel ID by sorting user IDs
      // This ensures the same channel is used regardless of who initiates
      final channelId = generateShortChannelId([currentUserId, otherUserId]);

      final userIds = [currentUserId, otherUserId]..sort();

      final channel = _chatClient.channel(
        'messaging', // Standard type for 1-on-1 chats
        id: channelId,
        extraData: {
          'members': userIds,
        },
      );

      // Watch the channel to create it and make it active
      await channel.watch();

      return channel;
    } catch (e) {
      log('StreamChatService: Error creating DM channel: $e');
      return null;
    }
  }

  /// Creates or retrieves a page channel (group chat)
  /// The creating user automatically becomes the owner
  Future<Channel?> createGroupChannel({
    required String groupId,
    required String groupName,
    String? groupImage,
    List<String>? initialMemberIds,
    bool membersCanAdd = true,
    bool requireJoinApproval = false,
  }) async {
    try {
      final currentUserId = _chatClient.state.currentUser?.id;
      if (currentUserId == null) {
        throw Exception('Current user not connected to Stream Chat');
      }

      // Ensure current user is in the members list
      final members = initialMemberIds ?? [];
      if (!members.contains(currentUserId)) {
        members.add(currentUserId);
      }

      final channel = _chatClient.channel(
        'team', // Use 'team' type for group channels
        id: 'group-$groupId', // Prefix with 'group-' to distinguish
        extraData: {
          'name': groupName,
          if (groupImage != null) 'image': groupImage,
          'group_id': groupId,
          'members': members,
          // Set the creator as the owner
          _ownerIdKey: currentUserId,
          // Initialize empty admin list
          _adminIdsKey: <String>[],
          // Default permission settings
          _membersCanAddKey: membersCanAdd,
          _requireJoinApprovalKey: requireJoinApproval,
        },
      );

      // Watch the channel to create it and make it active
      await channel.watch();

      return channel;
    } catch (e) {
      log('StreamChatService: Error creating group channel: $e');
      return null;
    }
  }

  /// Adds members to an existing channel
  Future<void> addMembersToChannel({
    required String channelId,
    required String channelType,
    required List<String> memberIds,
  }) async {
    try {
      final channel = _chatClient.channel(channelType, id: channelId);
      await channel.addMembers(memberIds);
    } catch (e) {
      log('StreamChatService: Error adding members to channel: $e');
    }
  }

  /// Removes members from an existing channel
  Future<void> removeMembersFromChannel({
    required String channelId,
    required String channelType,
    required List<String> memberIds,
  }) async {
    try {
      final channel = _chatClient.channel(channelType, id: channelId);
      await channel.removeMembers(memberIds);
    } catch (e) {
      log('StreamChatService: Error removing members from channel: $e');
    }
  }

  StreamChatClient get client => _chatClient;

  // ============================================================================
  // GROUP MANAGEMENT - Roles & Permissions
  // ============================================================================
  //
  // Roles are stored in channel.extraData:
  // - 'owner_id': String - the user ID of the group owner
  // - 'admin_ids': List<String> - user IDs of group admins
  //
  // This approach is more reliable than using Stream's built-in channel_role
  // as it gives us full control over the role system.
  // ============================================================================

  /// Role constants for group channels
  static const String roleOwner = 'owner';
  static const String roleAdmin = 'admin';
  static const String roleMember = 'member';

  /// Extra data keys for storing roles
  static const String _ownerIdKey = 'owner_id';
  static const String _adminIdsKey = 'admin_ids';

  /// Extra data keys for permission settings
  static const String _membersCanAddKey = 'members_can_add';
  static const String _requireJoinApprovalKey = 'require_join_approval';

  /// Get the owner ID from channel extra data
  String? _getOwnerId(Channel channel) {
    return channel.extraData[_ownerIdKey] as String?;
  }

  /// Get the admin IDs from channel extra data
  List<String> _getAdminIds(Channel channel) {
    final adminIds = channel.extraData[_adminIdsKey];
    if (adminIds == null) return [];
    if (adminIds is List) {
      return adminIds.cast<String>();
    }
    return [];
  }

  /// Get whether members can add other members
  bool getMembersCanAdd(Channel channel) {
    return channel.extraData[_membersCanAddKey] as bool? ?? true;
  }

  /// Get whether join approval is required
  bool getRequireJoinApproval(Channel channel) {
    return channel.extraData[_requireJoinApprovalKey] as bool? ?? false;
  }

  /// Get the role of a specific member in a channel
  String getMemberRole({
    required Channel channel,
    required String userId,
  }) {
    final ownerId = _getOwnerId(channel);
    if (ownerId == userId) return roleOwner;

    final adminIds = _getAdminIds(channel);
    if (adminIds.contains(userId)) return roleAdmin;

    return roleMember;
  }

  /// Check if a member exists in the channel
  Future<bool> isMemberOfChannel({
    required Channel channel,
    required String userId,
  }) async {
    try {
      final members = await channel.queryMembers();
      return members.members.any((m) => m.userId == userId);
    } catch (e) {
      log('StreamChatService: Error checking membership: $e');
      return false;
    }
  }

  /// Check if the current user is the owner of the channel
  bool isChannelOwner(Channel channel) {
    final currentUserId = _chatClient.state.currentUser?.id;
    if (currentUserId == null) return false;
    return _getOwnerId(channel) == currentUserId;
  }

  /// Check if the current user is an admin of the channel
  bool isChannelAdmin(Channel channel) {
    final currentUserId = _chatClient.state.currentUser?.id;
    if (currentUserId == null) return false;
    return _getAdminIds(channel).contains(currentUserId);
  }

  /// Check if the current user can manage members (owner or admin)
  bool canManageMembers(Channel channel) {
    return isChannelOwner(channel) || isChannelAdmin(channel);
  }

  /// Check if a specific user is the owner of the channel
  bool isUserChannelOwner({
    required Channel channel,
    required String userId,
  }) {
    return _getOwnerId(channel) == userId;
  }

  /// Check if a specific user is an admin of the channel
  bool isUserChannelAdmin({
    required Channel channel,
    required String userId,
  }) {
    return _getAdminIds(channel).contains(userId);
  }

  // ============================================================================
  // GROUP MANAGEMENT - Member Queries
  // ============================================================================

  /// Get all members of a channel with their roles
  /// Returns a list of GroupMember objects containing user info and role
  Future<List<GroupMember>> getGroupMembers(Channel channel) async {
    try {
      final response = await channel.queryMembers();

      return response.members.map((member) {
        final role = getMemberRole(channel: channel, userId: member.userId!);
        return GroupMember(
          user: member.user!,
          role: role,
          joinedAt: member.createdAt,
        );
      }).toList();
    } catch (e) {
      log('StreamChatService: Error getting group members: $e');
      return [];
    }
  }

  /// Get members filtered by role
  Future<List<GroupMember>> getGroupMembersByRole(
    Channel channel,
    String role,
  ) async {
    final members = await getGroupMembers(channel);
    return members.where((m) => m.role == role).toList();
  }

  /// Get the owner of the channel
  Future<GroupMember?> getGroupOwner(Channel channel) async {
    final ownerId = _getOwnerId(channel);
    if (ownerId == null) return null;

    final members = await getGroupMembers(channel);
    return members.where((m) => m.user.id == ownerId).firstOrNull;
  }

  /// Get all admins of the channel
  Future<List<GroupMember>> getGroupAdmins(Channel channel) async {
    return getGroupMembersByRole(channel, roleAdmin);
  }

  // ============================================================================
  // GROUP MANAGEMENT - Role Management (Owner only)
  // ============================================================================

  /// Promote a member to admin
  /// Only the owner can promote members to admin
  Future<GroupManagementResult> promoteToAdmin({
    required Channel channel,
    required String userId,
  }) async {
    try {
      // Verify current user is owner
      if (!isChannelOwner(channel)) {
        return GroupManagementResult.failure(
          'Only the group owner can promote members to admin',
        );
      }

      // Check if target user is a member
      final isMember = await isMemberOfChannel(
        channel: channel,
        userId: userId,
      );
      if (!isMember) {
        return GroupManagementResult.failure(
          'User is not a member of this group',
        );
      }

      // Check current role
      final targetRole = getMemberRole(channel: channel, userId: userId);

      if (targetRole == roleOwner) {
        return GroupManagementResult.failure('Cannot change the owner\'s role');
      }

      if (targetRole == roleAdmin) {
        return GroupManagementResult.failure('User is already an admin');
      }

      // Add user to admin_ids list
      final currentAdmins = List<String>.from(_getAdminIds(channel));
      currentAdmins.add(userId);

      await channel.updatePartial(set: {_adminIdsKey: currentAdmins});

      log('StreamChatService: ✅ Promoted $userId to admin');
      return GroupManagementResult.success();
    } catch (e) {
      log('StreamChatService: ❌ Error promoting to admin: $e');
      return GroupManagementResult.failure('Failed to promote member: $e');
    }
  }

  /// Demote an admin to regular member
  /// Only the owner can demote admins
  Future<GroupManagementResult> demoteToMember({
    required Channel channel,
    required String userId,
  }) async {
    try {
      // Verify current user is owner
      if (!isChannelOwner(channel)) {
        return GroupManagementResult.failure(
          'Only the group owner can demote admins',
        );
      }

      // Check current role
      final targetRole = getMemberRole(channel: channel, userId: userId);

      if (targetRole == roleOwner) {
        return GroupManagementResult.failure('Cannot demote the owner');
      }

      if (targetRole == roleMember) {
        return GroupManagementResult.failure(
          'User is already a regular member',
        );
      }

      // Remove user from admin_ids list
      final currentAdmins = List<String>.from(_getAdminIds(channel));
      currentAdmins.remove(userId);

      await channel.updatePartial(set: {_adminIdsKey: currentAdmins});

      log('StreamChatService: ✅ Demoted $userId to member');
      return GroupManagementResult.success();
    } catch (e) {
      log('StreamChatService: ❌ Error demoting to member: $e');
      return GroupManagementResult.failure('Failed to demote admin: $e');
    }
  }

  // ============================================================================
  // GROUP MANAGEMENT - Member Management (Owner & Admin)
  // ============================================================================

  /// Add members to a group channel with permission checks
  /// Owner and admins can add new members
  Future<GroupManagementResult> addGroupMembers({
    required Channel channel,
    required List<String> userIds,
  }) async {
    try {
      // Verify current user can manage members
      if (!canManageMembers(channel)) {
        return GroupManagementResult.failure(
          'You don\'t have permission to add members',
        );
      }

      if (userIds.isEmpty) {
        return GroupManagementResult.failure('No users to add');
      }

      // Add members with default member role
      await channel.addMembers(userIds);

      log('StreamChatService: ✅ Added ${userIds.length} members to group');
      return GroupManagementResult.success();
    } catch (e) {
      log('StreamChatService: ❌ Error adding group members: $e');
      return GroupManagementResult.failure('Failed to add members: $e');
    }
  }

  /// Remove a member from a group channel with permission checks
  /// Owner can remove anyone except themselves
  /// Admins can remove members but not other admins or owner
  Future<GroupManagementResult> removeGroupMember({
    required Channel channel,
    required String userId,
  }) async {
    try {
      final currentUserId = _chatClient.state.currentUser?.id;
      if (currentUserId == null) {
        return GroupManagementResult.failure('Not connected to chat');
      }

      // Check if trying to remove self (should use leaveGroup instead)
      if (userId == currentUserId) {
        return GroupManagementResult.failure(
          'Use leaveGroup to remove yourself from the group',
        );
      }

      // Get current user's role
      final currentUserRole = getMemberRole(
        channel: channel,
        userId: currentUserId,
      );

      if (currentUserRole != roleOwner && currentUserRole != roleAdmin) {
        return GroupManagementResult.failure(
          'You don\'t have permission to remove members',
        );
      }

      // Check if target is a member
      final isMember = await isMemberOfChannel(
        channel: channel,
        userId: userId,
      );
      if (!isMember) {
        return GroupManagementResult.failure(
          'User is not a member of this group',
        );
      }

      // Get target user's role
      final targetRole = getMemberRole(channel: channel, userId: userId);

      // Permission checks based on roles
      if (targetRole == roleOwner) {
        return GroupManagementResult.failure('Cannot remove the group owner');
      }

      if (currentUserRole == roleAdmin && targetRole == roleAdmin) {
        return GroupManagementResult.failure(
          'Admins cannot remove other admins',
        );
      }

      // If target is an admin, remove from admin_ids list first
      if (targetRole == roleAdmin) {
        final currentAdmins = List<String>.from(_getAdminIds(channel));
        currentAdmins.remove(userId);
        await channel.updatePartial(set: {_adminIdsKey: currentAdmins});
      }

      // Remove the member
      await channel.removeMembers([userId]);

      log('StreamChatService: ✅ Removed $userId from group');
      return GroupManagementResult.success();
    } catch (e) {
      log('StreamChatService: ❌ Error removing group member: $e');
      return GroupManagementResult.failure('Failed to remove member: $e');
    }
  }

  // ============================================================================
  // GROUP MANAGEMENT - Leave Group
  // ============================================================================

  /// Leave a group channel
  /// If owner leaves, promotes the oldest admin to owner
  /// If no admins exist, promotes the oldest member
  Future<GroupManagementResult> leaveGroup(Channel channel) async {
    try {
      final currentUserId = _chatClient.state.currentUser?.id;
      if (currentUserId == null) {
        return GroupManagementResult.failure('Not connected to chat');
      }

      final isOwner = isChannelOwner(channel);
      final isAdmin = isChannelAdmin(channel);

      if (isOwner) {
        // Owner is leaving - need to transfer ownership
        final members = await getGroupMembers(channel);

        // Filter out the current owner
        final otherMembers = members
            .where((m) => m.user.id != currentUserId)
            .toList();

        if (otherMembers.isEmpty) {
          // No other members - delete the group
          await channel.delete();
          log('StreamChatService: ✅ Deleted group (owner was last member)');
          return GroupManagementResult.success(message: 'Group deleted');
        }

        // Sort by role priority (admins first) then by join date
        otherMembers.sort((a, b) {
          // Admins have priority
          if (a.role == roleAdmin && b.role != roleAdmin) return -1;
          if (b.role == roleAdmin && a.role != roleAdmin) return 1;
          // Then sort by join date (oldest first)
          if (a.joinedAt != null && b.joinedAt != null) {
            return a.joinedAt!.compareTo(b.joinedAt!);
          }
          return 0;
        });

        // Promote the first candidate to owner
        final newOwner = otherMembers.first;

        // If new owner was an admin, remove from admin_ids
        final currentAdmins = List<String>.from(_getAdminIds(channel));
        currentAdmins.remove(newOwner.user.id);

        // Update channel with new owner and updated admin list
        await channel.updatePartial(
          set: {
            _ownerIdKey: newOwner.user.id,
            _adminIdsKey: currentAdmins,
          },
        );

        log(
          'StreamChatService: ✅ Transferred ownership to ${newOwner.user.id}',
        );
      } else if (isAdmin) {
        // Admin is leaving - remove from admin_ids
        final currentAdmins = List<String>.from(_getAdminIds(channel));
        currentAdmins.remove(currentUserId);
        await channel.updatePartial(set: {_adminIdsKey: currentAdmins});
      }

      // Now leave the group
      await channel.removeMembers([currentUserId]);
      log('StreamChatService: ✅ Left group');

      return GroupManagementResult.success();
    } catch (e) {
      log('StreamChatService: ❌ Error leaving group: $e');
      return GroupManagementResult.failure('Failed to leave group: $e');
    }
  }

  // ============================================================================
  // GROUP MANAGEMENT - Update Group Info (Owner only)
  // ============================================================================

  /// Update group name and/or image
  /// Only the owner can update group info
  Future<GroupManagementResult> updateGroupInfo({
    required Channel channel,
    String? name,
    String? imageUrl,
  }) async {
    try {
      // Verify current user is owner
      if (!isChannelOwner(channel)) {
        return GroupManagementResult.failure(
          'Only the group owner can update group info',
        );
      }

      if (name == null && imageUrl == null) {
        return GroupManagementResult.failure('No changes to make');
      }

      final Map<String, Object?> updates = {};
      if (name != null) updates['name'] = name;
      if (imageUrl != null) updates['image'] = imageUrl;

      await channel.updatePartial(set: updates);

      log('StreamChatService: ✅ Updated group info');
      return GroupManagementResult.success();
    } catch (e) {
      log('StreamChatService: ❌ Error updating group info: $e');
      return GroupManagementResult.failure('Failed to update group info: $e');
    }
  }

  /// Delete a group channel
  /// Only the owner can delete the group
  Future<GroupManagementResult> deleteGroup(Channel channel) async {
    try {
      // Verify current user is owner
      if (!isChannelOwner(channel)) {
        return GroupManagementResult.failure(
          'Only the group owner can delete the group',
        );
      }

      await channel.delete();
      log('StreamChatService: ✅ Deleted group');
      return GroupManagementResult.success();
    } catch (e) {
      log('StreamChatService: ❌ Error deleting group: $e');
      return GroupManagementResult.failure('Failed to delete group: $e');
    }
  }

  /// Update group permission settings
  /// Only the owner can update these settings
  Future<GroupManagementResult> updateGroupPermissions({
    required Channel channel,
    bool? membersCanAdd,
    bool? requireJoinApproval,
  }) async {
    try {
      // Verify current user is owner
      if (!isChannelOwner(channel)) {
        return GroupManagementResult.failure(
          'Only the group owner can update group permissions',
        );
      }

      if (membersCanAdd == null && requireJoinApproval == null) {
        return GroupManagementResult.failure('No changes to make');
      }

      final Map<String, Object?> updates = {};
      if (membersCanAdd != null) updates[_membersCanAddKey] = membersCanAdd;
      if (requireJoinApproval != null) {
        updates[_requireJoinApprovalKey] = requireJoinApproval;
      }

      await channel.updatePartial(set: updates);

      log('StreamChatService: ✅ Updated group permissions');
      return GroupManagementResult.success();
    } catch (e) {
      log('StreamChatService: ❌ Error updating group permissions: $e');
      return GroupManagementResult.failure('Failed to update permissions: $e');
    }
  }

  /// Dispose of resources
  void dispose() {
    _unreadCountController.close();
  }
}

// ============================================================================
// GROUP MANAGEMENT - Data Models
// ============================================================================

/// Represents a group member with their role and metadata
class GroupMember {
  final User user;
  final String role;
  final DateTime? joinedAt;

  const GroupMember({
    required this.user,
    required this.role,
    this.joinedAt,
  });

  bool get isOwner => role == StreamChatService.roleOwner;
  bool get isAdmin => role == StreamChatService.roleAdmin;
  bool get isMember => role == StreamChatService.roleMember;

  /// Returns a human-readable role name
  String get roleDisplayName {
    switch (role) {
      case StreamChatService.roleOwner:
        return 'Owner';
      case StreamChatService.roleAdmin:
        return 'Admin';
      default:
        return 'Member';
    }
  }
}

/// Result of a group management operation
class GroupManagementResult {
  final bool isSuccess;
  final String? errorMessage;
  final String? message;

  const GroupManagementResult._({
    required this.isSuccess,
    this.errorMessage,
    this.message,
  });

  factory GroupManagementResult.success({String? message}) {
    return GroupManagementResult._(isSuccess: true, message: message);
  }

  factory GroupManagementResult.failure(String error) {
    return GroupManagementResult._(isSuccess: false, errorMessage: error);
  }
}
