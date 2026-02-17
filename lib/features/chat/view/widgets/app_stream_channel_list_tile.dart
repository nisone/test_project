import 'package:auto_route/auto_route.dart';
import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/features/chat/view/widgets/app_stream_channel_avatar.dart';
import 'package:rxdart/rxdart.dart';
import 'package:stream_chat_flutter/src/misc/empty_widget.dart';
import 'package:stream_chat_flutter/src/misc/timestamp.dart';
import 'package:stream_chat_flutter/src/utils/date_formatter.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class _Constants {
  static const double containerHeight = 70.0;
  static const double borderRadius = 24.0;
  static const Color containerColor = Color.fromRGBO(166, 166, 166, .07);
  static const EdgeInsets padding = EdgeInsets.symmetric(
    horizontal: 14,
    vertical: 10,
  );
  static const double iconSize = 38.0;
  static const double iconBorderRadius = 8.5;
  static const double spacing = 10.0;
  static const double titleFontSize = 15.0;
  static const double timeFontSize = 13.0;
  static const double letterSpacing = -0.23;
  static const Color readColor = Color.fromRGBO(130, 130, 130, 1);
  static const FontWeight fontWeight = FontWeight.w600;
}

/// A widget that displays a channel preview.
///
/// This widget is intended to be used as a Tile in [StreamChannelListView]
///
/// It shows the last message of the channel, the last message time, the unread
/// message count, the typing indicator, the sending indicator and the channel
/// avatar.
///
/// See also:
/// * [StreamChannelAvatar]
/// * [StreamChannelName]
class AppStreamChannelListTile extends StatelessWidget {
  /// Creates a new instance of [AppStreamChannelListTile] widget.
  AppStreamChannelListTile({
    super.key,
    required this.channel,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.onLongPress,
    this.tileColor,
    this.visualDensity = VisualDensity.compact,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 8),
    this.unreadIndicatorBuilder,
    this.sendingIndicatorBuilder,
    this.selected = false,
    this.selectedTileColor,
  }) : assert(
         channel.state != null,
         'Channel ${channel.id} is not initialized',
       );

  /// The channel to display.
  final Channel channel;

  /// A widget to display before the title.
  final Widget? leading;

  /// The primary content of the list tile.
  final Widget? title;

  /// Additional content displayed below the title.
  final Widget? subtitle;

  /// A widget to display at the end of tile.
  final Widget? trailing;

  /// Called when the user taps this list tile.
  final GestureTapCallback? onTap;

  /// Called when the user long-presses on this list tile.
  final GestureLongPressCallback? onLongPress;

  /// {@template flutter.material.ListTile.tileColor}
  /// Defines the background color of `ListTile`.
  ///
  /// When the value is null,
  /// the `tileColor` is set to [ListTileTheme.tileColor]
  /// if it's not null and to [Colors.transparent] if it's null.
  /// {@endtemplate}
  final Color? tileColor;

  /// Defines how compact the list tile's layout will be.
  ///
  /// {@macro flutter.material.themedata.visualDensity}
  ///
  /// See also:
  ///
  ///  * [ThemeData.visualDensity], which specifies the [visualDensity] for all
  ///    widgets within a [Theme].
  final VisualDensity visualDensity;

  /// The tile's internal padding.
  ///
  /// Insets a [ListTile]'s contents: its [leading], [title], [subtitle],
  /// and [trailing] widgets.
  ///
  /// If null, `EdgeInsets.symmetric(horizontal: 16.0)` is used.
  final EdgeInsetsGeometry contentPadding;

  /// The widget builder for the unread indicator.
  final WidgetBuilder? unreadIndicatorBuilder;

  /// The widget builder for the sending indicator.
  ///
  /// `Message` is the last message in the channel, Use it to determine the
  /// status using [Message.state].
  final Widget Function(BuildContext, Message)? sendingIndicatorBuilder;

  /// True if the tile is in a selected state.
  final bool selected;

  /// The color of the tile in selected state.
  final Color? selectedTileColor;

  /// Creates a copy of this tile but with the given fields replaced with
  /// the new values.
  AppStreamChannelListTile copyWith({
    Key? key,
    Channel? channel,
    Widget? leading,
    Widget? title,
    Widget? subtitle,
    VoidCallback? onTap,
    VoidCallback? onLongPress,
    VisualDensity? visualDensity,
    EdgeInsetsGeometry? contentPadding,
    bool? selected,
    Widget Function(BuildContext, Message)? sendingIndicatorBuilder,
    Color? tileColor,
    Color? selectedTileColor,
    WidgetBuilder? unreadIndicatorBuilder,
    Widget? trailing,
  }) {
    return AppStreamChannelListTile(
      key: key ?? this.key,
      channel: channel ?? this.channel,
      leading: leading ?? this.leading,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      onTap: onTap ?? this.onTap,
      onLongPress: onLongPress ?? this.onLongPress,
      visualDensity: visualDensity ?? this.visualDensity,
      contentPadding: contentPadding ?? this.contentPadding,
      sendingIndicatorBuilder:
          sendingIndicatorBuilder ?? this.sendingIndicatorBuilder,
      tileColor: tileColor ?? this.tileColor,
      trailing: trailing ?? this.trailing,
      unreadIndicatorBuilder:
          unreadIndicatorBuilder ?? this.unreadIndicatorBuilder,
      selected: selected ?? this.selected,
      selectedTileColor: selectedTileColor ?? this.selectedTileColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    final channelState = channel.state!;

    // Combine streams into a single stream to reduce nested subscriptions
    return BetterStreamBuilder<({bool isMuted, int unreadCount})>(
      stream: Rx.combineLatest2(
        channel.isMutedStream,
        channelState.unreadCountStream,
        (bool isMuted, int unreadCount) =>
            (isMuted: isMuted, unreadCount: unreadCount),
      ),
      initialData: (
        isMuted: channel.isMuted,
        unreadCount: channelState.unreadCount,
      ),
      builder: (context, data) {
        final isMuted = data.isMuted;
        final unreadCount = data.unreadCount;
        final isRead = unreadCount == 0;
        final textColor = isRead
            ? _Constants.readColor
            : Theme.of(context).colorScheme.onSurface;

        final currentUserId = StreamChat.of(context).currentUser?.id;
        final otherMember = channel.state?.members.firstWhereOrNull(
          (m) => m.userId != currentUserId,
        );
        final isVerified = channel.type == 'team'
            ? channel.extraData['isVerified'] as bool? ?? false
            : otherMember?.user?.extraData['isVerified'] as bool? ?? false;
        return AnimatedOpacity(
          opacity: isMuted ? 0.5 : 1,
          duration: const Duration(milliseconds: 300),
          child: GestureDetector(
            onTap: onTap,
            onLongPress: onLongPress,
            child: Container(
              height: _Constants.containerHeight,
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(_Constants.borderRadius),
                color: _Constants.containerColor,
              ),
              padding: _Constants.padding,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      // Navigate to profile for DM channels (not team channels)
                      if (channel.type != 'team' &&
                          otherMember?.user?.id != null) {
                        context.pushRoute(
                          ProfileRoute(userNameOrUserId: otherMember!.user!.id),
                        );
                      }
                    },
                    child: Stack(
                      children: [
                        AppStreamChannelAvatar(
                          channel: channel,
                          constraints: const BoxConstraints.tightFor(
                            height: _Constants.iconSize,
                            width: _Constants.iconSize,
                          ),
                          borderRadius: BorderRadius.circular(
                            _Constants.iconBorderRadius,
                          ),
                        ),
                        // if (isVerified)
                        //   Positioned(
                        //       right: 0,
                        //       bottom: 0,
                        //       child: SvgPicture.asset(AssetIcons.verify))
                      ],
                    ),
                  ),
                  const SizedBox(width: _Constants.spacing),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            StreamChannelName(
                              channel: channel,
                              textStyle: TextStyle(
                                fontSize: _Constants.titleFontSize,
                                letterSpacing: _Constants.letterSpacing,
                                color: textColor,
                                fontFamily: 'SF-Pro-Rounded',
                                fontWeight: _Constants.fontWeight,
                              ),
                            ),
                            if (isVerified) ...[
                              const SizedBox(
                                width: 2,
                              ),
                              Icon(
                                CupertinoIcons.checkmark_seal_fill,
                                size: 16,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ],
                            const Spacer(),
                            ChannelLastMessageDate(
                              channel: channel,
                              textStyle: const TextStyle(
                                color: _Constants.readColor,
                                fontSize: _Constants.timeFontSize,
                                fontFamily: 'SF-Pro-Rounded',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Expanded(
                              child: ChannelListTileSubtitle(
                                channel: channel,
                                textStyle: TextStyle(
                                  color: isRead
                                      ? _Constants.readColor
                                      : textColor,
                                  fontFamily: 'SF-Pro-Rounded',
                                  fontWeight: _Constants.fontWeight,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            if (unreadCount > 0)
                              Container(
                                margin: const EdgeInsets.only(left: 8),
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Colors.red, // Or theme color
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  unreadCount > 99
                                      ? '99+'
                                      : unreadCount.toString(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A widget that displays the channel last message date.
class ChannelLastMessageDate extends StatelessWidget {
  /// Creates a new instance of the [ChannelLastMessageDate] widget.
  ChannelLastMessageDate({
    super.key,
    required this.channel,
    this.textStyle,
    this.formatter,
  }) : assert(
         channel.state != null,
         'Channel ${channel.id} is not initialized',
       );

  /// The channel to display the last message date for.
  final Channel channel;

  /// The style of the text displayed
  final TextStyle? textStyle;

  /// The formatter to format the date.
  final DateFormatter? formatter;

  @override
  Widget build(BuildContext context) {
    return BetterStreamBuilder<DateTime>(
      stream: channel.lastMessageAtStream,
      initialData: channel.lastMessageAt,
      builder: (context, lastMessageAt) => StreamTimestamp(
        date: lastMessageAt.toLocal(),
        style: textStyle,
        formatter: (context, date) {
          return date.timeAgo();
        },
      ),
    );
  }
}

/// A widget that displays the subtitle for [AppStreamChannelListTile].
class ChannelListTileSubtitle extends StatelessWidget {
  /// Creates a new instance of [AppStreamChannelListTileSubtitle] widget.
  ChannelListTileSubtitle({
    super.key,
    required this.channel,
    this.textStyle,
  }) : assert(
         channel.state != null,
         'Channel ${channel.id} is not initialized',
       );

  /// The channel to create the subtitle from.
  final Channel channel;

  /// The style of the text displayed
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    if (channel.isMuted) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          const StreamSvgIcon(size: 16, icon: StreamSvgIcons.mute),
          Expanded(
            child: Text(
              '  ${context.translations.channelIsMutedText}',
              style: textStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }
    return StreamTypingIndicator(
      channel: channel,
      style: textStyle,
      alternativeWidget: ChannelLastMessageText(
        channel: channel,
        textStyle: textStyle,
      ),
    );
  }
}

/// A widget that displays the last message of a channel.
class ChannelLastMessageText extends StatefulWidget {
  /// Creates a new instance of [ChannelLastMessageText] widget.
  ChannelLastMessageText({
    super.key,
    required this.channel,
    this.textStyle,
    this.lastMessagePredicate = _defaultLastMessagePredicate,
  }) : assert(
         channel.state != null,
         'Channel ${channel.id} is not initialized',
       );

  /// The channel to display the last message of.
  final Channel channel;

  /// The style of the text displayed
  final TextStyle? textStyle;

  /// The predicate to determine if the message should be considered for the
  /// last message.
  ///
  /// This predicate is used to filter out messages that should not be
  /// considered for the last message.
  final bool Function(Message) lastMessagePredicate;

  // The default predicate to determine if the message should be
  // considered for the last message.
  static bool _defaultLastMessagePredicate(Message message) {
    if (message.isShadowed) return false;
    if (message.isDeleted) return false;
    if (message.isError) return false;
    if (message.isEphemeral) return false;

    return true;
  }

  @override
  State<ChannelLastMessageText> createState() => _ChannelLastMessageTextState();
}

class _ChannelLastMessageTextState extends State<ChannelLastMessageText> {
  Message? _currentLastMessage;

  @override
  Widget build(BuildContext context) {
    final channelState = widget.channel.state;
    if (channelState == null) return const Empty();

    return BetterStreamBuilder<(Draft?, List<Message>)>(
      stream: CombineLatestStream.combine2(
        channelState.draftStream,
        channelState.messagesStream,
        (draft, messages) => (draft, messages),
      ),
      initialData: (channelState.draft, channelState.messages),
      builder: (context, data) {
        final (draft, messages) = data;

        // Prioritize the draft message if it exists.
        if (draft?.message case final draftMessage?) {
          return StreamDraftMessagePreviewText(
            draftMessage: draftMessage,
            textStyle: widget.textStyle,
          );
        }

        // Otherwise, show the channel last message if it exists.
        final message = messages.lastWhereOrNull(widget.lastMessagePredicate);
        final latestLastMessage = [message, _currentLastMessage].latest;

        if (latestLastMessage == null) {
          return Text(
            maxLines: 1,
            context.translations.emptyMessagesText,
            style: widget.textStyle,
            overflow: TextOverflow.ellipsis,
          );
        }

        return StreamMessagePreviewText(
          message: latestLastMessage,
          textStyle: widget.textStyle,
          channel: channelState.channelState.channel,
        );
      },
    );
  }
}

extension on Iterable<Message?> {
  Message? get latest {
    return reduce((a, b) {
      if (a == null) return b;
      if (b == null) return a;

      if (a.createdAt.isAfter(b.createdAt)) return a;
      return b;
    });
  }
}
