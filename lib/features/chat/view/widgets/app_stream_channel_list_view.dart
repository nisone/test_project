import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/src/scroll_view/stream_scroll_view_error_widget.dart';
import 'package:stream_chat_flutter/src/scroll_view/stream_scroll_view_load_more_error.dart';
import 'package:stream_chat_flutter/src/scroll_view/stream_scroll_view_load_more_indicator.dart';
import 'package:stream_chat_flutter/src/scroll_view/stream_scroll_view_loading_widget.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

/// Default separator builder for [AppStreamChannelListView].
Widget defaultChannelListViewSeparatorBuilder(
  BuildContext context,
  List<Channel> items,
  int index,
) =>
    const StreamChannelListSeparator();

/// Signature for the item builder that creates the children of the
/// [AppStreamChannelListView].
typedef StreamChannelListViewIndexedWidgetBuilder
    = StreamScrollViewIndexedWidgetBuilder<Channel, StreamChannelListTile>;

/// A [ListView] that shows a list of [Channel]s,
/// it uses [StreamChannelListTile] as a default item.
///
/// This is an optimized version that:
/// - Memoizes callbacks to prevent unnecessary rebuilds
/// - Uses proper keys for efficient list diffing
/// - Wraps items in RepaintBoundary to isolate repaints
/// - Extracts channel tiles into separate widgets for granular updates
///
/// Example:
///
/// ```dart
/// AppStreamChannelListView(
///   controller: controller,
///   onChannelTap: (channel) {
///     // Handle channel tap event
///   },
///   onChannelLongPress: (channel) {
///     // Handle channel long press event
///   },
/// )
/// ```
class AppStreamChannelListView extends StatefulWidget {
  /// Creates a new instance of [AppStreamChannelListView].
  const AppStreamChannelListView({
    super.key,
    required this.controller,
    this.itemBuilder,
    this.separatorBuilder = defaultChannelListViewSeparatorBuilder,
    this.emptyBuilder,
    this.loadingBuilder,
    this.errorBuilder,
    this.onChannelTap,
    this.onChannelLongPress,
    this.loadMoreTriggerIndex = 3,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.scrollController,
    this.primary,
    this.physics,
    this.shrinkWrap = false,
    this.padding,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.cacheExtent,
    this.dragStartBehavior = DragStartBehavior.start,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
  });

  /// The [StreamChannelListController] used to control the list of channels.
  final StreamChannelListController controller;

  /// A builder that is called to build items in the [ListView].
  final StreamChannelListViewIndexedWidgetBuilder? itemBuilder;

  /// A builder that is called to build the list separator.
  final PagedValueScrollViewIndexedWidgetBuilder<Channel> separatorBuilder;

  /// A builder that is called to build the empty state of the list.
  final WidgetBuilder? emptyBuilder;

  /// A builder that is called to build the loading state of the list.
  final WidgetBuilder? loadingBuilder;

  /// A builder that is called to build the error state of the list.
  final Widget Function(BuildContext, StreamChatError)? errorBuilder;

  /// Called when the user taps this list tile.
  final void Function(Channel)? onChannelTap;

  /// Called when the user long-presses on this list tile.
  final void Function(Channel)? onChannelLongPress;

  /// The index to take into account when triggering [controller.loadMore].
  final int loadMoreTriggerIndex;

  /// {@template flutter.widgets.scroll_view.scrollDirection}
  /// The axis along which the scroll view scrolls.
  ///
  /// Defaults to [Axis.vertical].
  /// {@endtemplate}
  final Axis scrollDirection;

  /// The amount of space by which to inset the children.
  final EdgeInsetsGeometry? padding;

  /// Whether to wrap each child in an [AutomaticKeepAlive].
  final bool addAutomaticKeepAlives;

  /// Whether to wrap each child in a [RepaintBoundary].
  final bool addRepaintBoundaries;

  /// Whether to wrap each child in an [IndexedSemantics].
  final bool addSemanticIndexes;

  /// {@template flutter.widgets.scroll_view.reverse}
  /// Whether the scroll view scrolls in the reading direction.
  ///
  /// Defaults to false.
  /// {@endtemplate}
  final bool reverse;

  /// {@template flutter.widgets.scroll_view.controller}
  /// An object that can be used to control the position to which this scroll
  /// view is scrolled.
  /// {@endtemplate}
  final ScrollController? scrollController;

  /// {@template flutter.widgets.scroll_view.primary}
  /// Whether this is the primary scroll view associated with the parent
  /// [PrimaryScrollController].
  /// {@endtemplate}
  final bool? primary;

  /// {@template flutter.widgets.scroll_view.shrinkWrap}
  /// Whether the extent of the scroll view in the [scrollDirection] should be
  /// determined by the contents being viewed.
  ///
  /// Defaults to false.
  /// {@endtemplate}
  final bool shrinkWrap;

  /// {@template flutter.widgets.scroll_view.physics}
  /// How the scroll view should respond to user input.
  /// {@endtemplate}
  final ScrollPhysics? physics;

  /// {@macro flutter.rendering.RenderViewportBase.cacheExtent}
  final double? cacheExtent;

  /// {@macro flutter.widgets.scrollable.dragStartBehavior}
  final DragStartBehavior dragStartBehavior;

  /// {@template flutter.widgets.scroll_view.keyboardDismissBehavior}
  /// [ScrollViewKeyboardDismissBehavior] the defines how this [ScrollView] will
  /// dismiss the keyboard automatically.
  /// {@endtemplate}
  final ScrollViewKeyboardDismissBehavior keyboardDismissBehavior;

  /// {@macro flutter.widgets.scrollable.restorationId}
  final String? restorationId;

  /// {@macro flutter.material.Material.clipBehavior}
  ///
  /// Defaults to [Clip.hardEdge].
  final Clip clipBehavior;

  @override
  State<AppStreamChannelListView> createState() =>
      _AppStreamChannelListViewState();
}

class _AppStreamChannelListViewState extends State<AppStreamChannelListView> {
  // Memoized builder functions to prevent unnecessary rebuilds
  late Widget Function(BuildContext, List<Channel>, int) _itemBuilder;
  late Widget Function(BuildContext) _emptyBuilder;
  late Widget Function(BuildContext, StreamChatError) _loadMoreErrorBuilder;
  late Widget Function(BuildContext) _loadMoreIndicatorBuilder;
  late Widget Function(BuildContext) _loadingBuilder;
  late Widget Function(BuildContext, StreamChatError) _errorBuilder;

  @override
  void initState() {
    super.initState();
    _initBuilders();
  }

  void _initBuilders() {
    _itemBuilder = (context, channels, index) {
      final channel = channels[index];

      return _OptimizedChannelTile(
        key: ValueKey(channel.cid),
        channel: channel,
        onChannelTap: widget.onChannelTap,
        onChannelLongPress: widget.onChannelLongPress,
        itemBuilder: widget.itemBuilder,
        channels: channels,
        index: index,
      );
    };

    _emptyBuilder = (context) {
      if (widget.emptyBuilder != null) {
        return widget.emptyBuilder!(context);
      }
      return const _DefaultEmptyWidget();
    };

    _loadMoreErrorBuilder = (context, error) => StreamScrollViewLoadMoreError.list(
      onTap: widget.controller.retry,
      error: Text(context.translations.loadingChannelsError),
    );

    _loadMoreIndicatorBuilder = (context) => const Center(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: StreamScrollViewLoadMoreIndicator(),
      ),
    );

    _loadingBuilder = (context) {
      if (widget.loadingBuilder != null) {
        return widget.loadingBuilder!(context);
      }
      return const Center(child: StreamScrollViewLoadingWidget());
    };

    _errorBuilder = (context, error) {
      if (widget.errorBuilder != null) {
        return widget.errorBuilder!(context, error);
      }
      return _DefaultErrorWidget(onRetry: widget.controller.refresh);
    };
  }

  @override
  void didUpdateWidget(covariant AppStreamChannelListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reinitialize builders if callbacks changed
    if (oldWidget.onChannelTap != widget.onChannelTap ||
        oldWidget.onChannelLongPress != widget.onChannelLongPress ||
        oldWidget.itemBuilder != widget.itemBuilder ||
        oldWidget.emptyBuilder != widget.emptyBuilder ||
        oldWidget.loadingBuilder != widget.loadingBuilder ||
        oldWidget.errorBuilder != widget.errorBuilder ||
        oldWidget.controller != widget.controller) {
      _initBuilders();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PagedValueListView<int, Channel>(
      scrollDirection: widget.scrollDirection,
      padding: widget.padding,
      physics: widget.physics,
      reverse: widget.reverse,
      controller: widget.controller,
      scrollController: widget.scrollController,
      primary: widget.primary,
      shrinkWrap: widget.shrinkWrap,
      addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
      addRepaintBoundaries: widget.addRepaintBoundaries,
      addSemanticIndexes: widget.addSemanticIndexes,
      keyboardDismissBehavior: widget.keyboardDismissBehavior,
      restorationId: widget.restorationId,
      dragStartBehavior: widget.dragStartBehavior,
      cacheExtent: widget.cacheExtent ?? 500.0, // Increased cache for smoother scrolling
      clipBehavior: widget.clipBehavior,
      loadMoreTriggerIndex: widget.loadMoreTriggerIndex,
      separatorBuilder: widget.separatorBuilder,
      itemBuilder: _itemBuilder,
      emptyBuilder: _emptyBuilder,
      loadMoreErrorBuilder: _loadMoreErrorBuilder,
      loadMoreIndicatorBuilder: _loadMoreIndicatorBuilder,
      loadingBuilder: _loadingBuilder,
      errorBuilder: _errorBuilder,
    );
  }
}

/// Optimized channel tile that only rebuilds when the channel actually changes.
/// Uses RepaintBoundary to isolate repaints and prevent visual artifacts.
class _OptimizedChannelTile extends StatelessWidget {
  const _OptimizedChannelTile({
    super.key,
    required this.channel,
    required this.onChannelTap,
    required this.onChannelLongPress,
    required this.itemBuilder,
    required this.channels,
    required this.index,
  });

  final Channel channel;
  final void Function(Channel)? onChannelTap;
  final void Function(Channel)? onChannelLongPress;
  final StreamChannelListViewIndexedWidgetBuilder? itemBuilder;
  final List<Channel> channels;
  final int index;

  @override
  Widget build(BuildContext context) {
    final streamChannelListTile = StreamChannelListTile(
      channel: channel,
      onTap: onChannelTap != null ? () => onChannelTap!(channel) : null,
      onLongPress: onChannelLongPress != null ? () => onChannelLongPress!(channel) : null,
    );

    final tile = itemBuilder?.call(
          context,
          channels,
          index,
          streamChannelListTile,
        ) ??
        streamChannelListTile;

    // Wrap in RepaintBoundary to isolate repaints for each tile
    return RepaintBoundary(child: tile);
  }
}

/// Default empty widget extracted as const for better performance.
class _DefaultEmptyWidget extends StatelessWidget {
  const _DefaultEmptyWidget();

  @override
  Widget build(BuildContext context) {
    final chatThemeData = StreamChatTheme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: StreamScrollViewEmptyWidget(
          emptyIcon: StreamSvgIcon(
            size: 148,
            icon: StreamSvgIcons.message,
            color: chatThemeData.colorTheme.disabled,
          ),
          emptyTitle: Text(
            context.translations.letsStartChattingLabel,
            style: chatThemeData.textTheme.headline,
          ),
        ),
      ),
    );
  }
}

/// Default error widget extracted for cleaner code.
class _DefaultErrorWidget extends StatelessWidget {
  const _DefaultErrorWidget({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: StreamScrollViewErrorWidget(
        errorTitle: Text(context.translations.loadingChannelsError),
        onRetryPressed: onRetry,
      ),
    );
  }
}

/// A widget that is used to display a separator between
/// [StreamChannelListTile] items.
class StreamChannelListSeparator extends StatelessWidget {
  /// Creates a new instance of [StreamChannelListSeparator].
  const StreamChannelListSeparator({super.key});

  @override
  Widget build(BuildContext context) {
    final effect = StreamChatTheme.of(context).colorTheme.borderBottom;
    return Container(
      height: 1,
      color: effect.color?.withValues(alpha: effect.alpha ?? 1.0),
    );
  }
}
