import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/core.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/services/stream_chat_service.dart';
import 'package:naija_impact/features/chat/view/widgets/app_stream_channel.dart';
import 'package:naija_impact/features/chat/view/widgets/app_stream_channel_header.dart';
import 'package:naija_impact/features/chat/view/widgets/app_stream_message_list_view.dart';
import 'package:naija_impact/features/chat/view/widgets/app_stream_thread_header.dart';
import 'package:naija_impact/features/chat/view/widgets/app_video_attachment_builder.dart';
import 'package:naija_impact/r.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

@RoutePage()
class MessagePage extends StatefulWidget {
  const MessagePage({
    super.key,
    this.channel,
    this.groupId,
    this.userId,
    required this.userName,
    required this.imageUrl,
  });

  final Channel? channel;
  final String? groupId;
  final String? userId;
  final String userName;
  final String imageUrl;

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  final StreamChatService _streamChatService = getIt<StreamChatService>();

  Channel? _channel;
  bool _isLoading = true;
  bool _hasError = false;

  late final messageInputController = StreamMessageInputController();
  final focusNode = FocusNode();

  // Cache SVG widgets to avoid re-parsing on every build
  static final __idleSendButton = SvgPicture.asset(
    AssetIcons.sendChat,
    colorFilter: const ColorFilter.mode(
      CupertinoColors.systemGrey,
      BlendMode.srcIn,
    ),
  );
  static final __activeSendButton = SvgPicture.asset(
    AssetIcons.sendChat,
    colorFilter: ColorFilter.mode(
      isDarkMode.value ? darkColorScheme.primary : lightColorScheme.primary,
      BlendMode.srcIn,
    ),
  );

  @override
  void initState() {
    super.initState();
    if (widget.channel != null) {
      _channel = widget.channel;
      _isLoading = false;
    } else {
      _initChannel();
    }
  }

  Future<void> _initChannel() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      Channel? channel;
      if (widget.userId != null) {
        channel = await _streamChatService.createDirectMessageChannel(
          otherUserId: widget.userId!,
        );
      }

      if (mounted) {
        if (channel != null) {
          setState(() {
            _channel = channel;
            _isLoading = false;
          });
        } else {
          setState(() {
            _hasError = true;
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  void reply(Message message) {
    messageInputController.quotedMessage = message;
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      focusNode.requestFocus();
    });
  }

  void _showGroupOptionsSheet() {
    final channel = _channel!;
    final isOwnerOrAdmin = _streamChatService.canManageMembers(channel);

    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        cancelButton: CupertinoActionSheetAction(
          child: const Text(
            'Cancel',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w400,
              letterSpacing: -.43,
            ),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (isOwnerOrAdmin)
            CupertinoActionSheetAction(
              child: const Text(
                'Settings',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  letterSpacing: -.43,
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                context.pushRoute(GroupChatSettingsRoute(channel: channel));
              },
            ),
          CupertinoActionSheetAction(
            isDestructiveAction: true,
            child: const Text(
              'Leave Group',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w400,
                letterSpacing: -.43,
              ),
            ),
            onPressed: () async {
              Navigator.pop(context);
              final confirmed = await showCupertinoDialog<bool>(
                context: context,
                builder: (context) => CupertinoAlertDialog(
                  title: const Text('Leave Group'),
                  content: const Text(
                    'Are you sure you want to leave this group?',
                  ),
                  actions: [
                    CupertinoDialogAction(
                      child: const Text('Cancel'),
                      onPressed: () => Navigator.of(context).pop(false),
                    ),
                    CupertinoDialogAction(
                      isDestructiveAction: true,
                      child: const Text('Leave'),
                      onPressed: () => Navigator.of(context).pop(true),
                    ),
                  ],
                ),
              );

              if (confirmed == true && mounted) {
                final result = await _streamChatService.leaveGroup(channel);
                if (result.isSuccess && mounted) {
                  context.router.popUntil(
                    (route) => route.settings.name == ChatsRoute.name,
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: CupertinoNavigationBar(
          // --- Appearance & Styling ---
          backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
          border: const Border(),
          transitionBetweenRoutes: false,
          previousPageTitle: 'Back',
          middle: Text(widget.userName),
        ),
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_hasError || _channel == null) {
      return Scaffold(
        appBar: CupertinoNavigationBar(
          // --- Appearance & Styling ---
          backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
          border: const Border(),
          transitionBetweenRoutes: false,
          previousPageTitle: 'Back',
          middle: Text(widget.userName),
        ),
        body: const Center(
          child: Text('Failed to load chat'),
        ),
      );
    }

    return AppStreamChannel(
      channel: _channel!,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppStreamChannelHeader(
            onTitleTap: () {
              // Navigate to profile for DM channels
              if (widget.userId != null && widget.userId!.isNotEmpty) {
                context.pushRoute(
                  ProfileRoute(userNameOrUserId: widget.userId!),
                );
              } else if (_channel != null) {
                // For channels without explicit userId, get other member
                final currentUserId = StreamChat.of(context).currentUser?.id;
                final Member? otherMember = _channel?.state?.members
                    .firstWhereOrNull(
                      (m) => m.user?.id != currentUserId,
                    );

                if (otherMember?.user?.id != null) {
                  context.pushRoute(
                    ProfileRoute(userNameOrUserId: otherMember!.user!.id),
                  );
                }
              }
            },
            actions: _channel?.type == 'team'
                ? [
                    CupertinoButton(
                      onPressed: _showGroupOptionsSheet,
                      child: const Icon(
                        CupertinoIcons.ellipsis,
                        color: CupertinoColors.systemGrey,
                      ),
                    ),
                  ]
                : null,
          ),
          body: Column(
            children: [
              const SizedBox(height: 2),
              StreamChannelInfo(
                showTypingIndicator: true,
                channel: _channel!,
                textStyle: StreamChannelHeaderTheme.of(context).subtitleStyle
                    ?.copyWith(
                      fontSize: 12,
                    ),
              ),
              Expanded(
                child: AppStreamMessageListView(
                  showUnreadIndicator: false,
                  floatingDateDividerBuilder: (date) {
                    return const SizedBox.shrink();
                  },
                  threadBuilder: (context, parent) {
                    return ThreadPage(
                      parent: parent!,
                    );
                  },
                  unreadMessagesSeparatorBuilder: (context, unreadCount) {
                    return const SizedBox.shrink();
                  },
                  messageBuilder: (context, details, messages, defaultMessage) {
                    return defaultMessage.copyWith(
                      attachmentBuilders: [
                        AppVideoAttachmentBuilder(),
                      ],
                      showFlagButton: true,
                      showEditMessage: details.isMyMessage,
                      showCopyMessage: true,
                      showDeleteMessage: details.isMyMessage,
                      showReplyMessage: true,
                      showThreadReplyMessage: _channel?.type == 'team',
                      showMarkUnreadMessage: true,
                      onReplyTap: reply,
                    );
                  },
                  loadingBuilder: (context) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                  emptyBuilder: (context) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AssetIcons.emptyChat,
                          height: 150,
                          colorFilter: ColorFilter.mode(
                            Theme.of(context).colorScheme.onSurface,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Text(
                          'No Chats',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -.04,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                ? const Color(0xffFCFCFD)
                                : const Color(0xff475467),
                          ),
                        ),
                        const Text(
                          'Start chat with people here',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            letterSpacing: -.04,
                            color: Color(0xff475467),
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                      ],
                    );
                  },
                ),
              ),
              StreamMessageInput(
                onQuotedMessageCleared:
                    messageInputController.clearQuotedMessage,
                focusNode: focusNode,
                messageInputController: messageInputController,
                sendButtonLocation: SendButtonLocation.inside,
                actionsLocation: ActionsLocation.leftInside,
                idleSendIcon: __idleSendButton,
                activeSendIcon: __activeSendButton,
                showCommandsButton: false,
                enableVoiceRecording: true,
                maxLines: 3,
                minLines: 1,
                useSystemAttachmentPicker: true,
                userMentionsTileBuilder: (context, user) {
                  return ListTile(
                    leading: user.image != null
                        ? CircleAvatar(
                            backgroundImage: CachedNetworkImageProvider(
                              user.image!,
                              maxHeight: 100,
                              maxWidth: 100,
                            ),
                          )
                        : null,
                    title: Text(
                      user.extraData['fullname'] as String? ?? user.name,
                    ),
                    subtitle: Text('@${user.name}'),
                  );
                },
                attachmentButtonBuilder: (context, attachmentButton) {
                  return InkWell(
                    onTap: attachmentButton.onPressed,
                    child: SizedBox.square(
                      dimension: 36,
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: attachmentButton.color ?? Color(0xffD0D5DD),
                            width: 1.6,
                            strokeAlign: BorderSide.strokeAlignCenter,
                            style: BorderStyle.solid,
                          ),
                          color: isDarkMode.value
                              ? const Color(0xff101828)
                              : Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.add_rounded,
                          size: 24,
                          color: attachmentButton.color ?? Color(0xffD0D5DD),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    focusNode.dispose();
    messageInputController.dispose();
    super.dispose();
  }
}

class ThreadPage extends StatefulWidget {
  const ThreadPage({
    super.key,
    required this.parent,
  });

  final Message parent;

  @override
  State<ThreadPage> createState() => _ThreadPageState();
}

class _ThreadPageState extends State<ThreadPage> {
  late final StreamMessageInputController _messageInputController;

  // Cache SVG widgets to avoid re-parsing on every build
  static final _idleSendButton = SvgPicture.asset(
    AssetIcons.sendChat,
    colorFilter: const ColorFilter.mode(
      CupertinoColors.systemGrey,
      BlendMode.srcIn,
    ),
  );
  static final _activeSendButton = SvgPicture.asset(
    AssetIcons.sendChat,
    colorFilter: ColorFilter.mode(
      isDarkMode.value ? darkColorScheme.primary : lightColorScheme.primary,
      BlendMode.srcIn,
    ),
  );

  @override
  void initState() {
    super.initState();
    _messageInputController = StreamMessageInputController(
      message: Message(parentId: widget.parent.id),
    );
  }

  @override
  void dispose() {
    _messageInputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppStreamThreadHeader(
        parent: widget.parent,
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: StreamMessageListView(
              parentMessage: widget.parent,
            ),
          ),
          StreamMessageInput(
            messageInputController: _messageInputController,
            sendButtonLocation: SendButtonLocation.inside,
            actionsLocation: ActionsLocation.leftInside,
            idleSendIcon: _idleSendButton,
            activeSendIcon: _activeSendButton,
            showCommandsButton: false,
            enableVoiceRecording: true,
            maxLines: 3,
            minLines: 1,
            userMentionsTileBuilder: (context, user) {
              return ListTile(
                leading: user.image != null
                    ? CircleAvatar(
                        backgroundImage: CachedNetworkImageProvider(
                          user.image!,
                          maxHeight: 100,
                          maxWidth: 100,
                        ),
                      )
                    : null,
                title: Text(user.extraData['fullname'] as String? ?? user.name),
                subtitle: Text('@${user.name}'),
              );
            },
            attachmentButtonBuilder: (context, attachmentButton) {
              return InkWell(
                onTap: attachmentButton.onPressed,
                child: SizedBox.square(
                  dimension: 36,
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color:
                            attachmentButton.color ?? const Color(0xffD0D5DD),
                        width: 1.6,
                        strokeAlign: BorderSide.strokeAlignCenter,
                        style: BorderStyle.solid,
                      ),
                      color: isDarkMode.value
                          ? const Color(0xff101828)
                          : Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.add_rounded,
                      size: 24,
                      color: attachmentButton.color ?? const Color(0xffD0D5DD),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
