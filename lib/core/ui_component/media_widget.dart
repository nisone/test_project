import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';

import 'package:flutter/material.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/video_player_widget.dart';
import 'package:naija_impact/features/post/model/post_media_model.dart';

class MediaViewWidget extends StatelessWidget {
  MediaViewWidget({
    super.key,
    required this.postMedias,
  });

  final List<PostMediaModel> postMedias;
  final CarouselController carouselController = CarouselController();

  @override
  Widget build(BuildContext context) {
    return postMedias.length > 1
        ? Column(
            children: [
              5.toSizedBoxVertical,
              SizedBox(
                height: 300.0, // Fixed height matching landscape videos
                child: CarouselView(
                  controller: carouselController,
                  itemExtent: 307 * .9,
                  // flexWeights: [9, 1],
                  itemSnapping: true,
                  shape: const RoundedRectangleBorder(
                    // borderRadius: BorderRadius.circular(12),
                  ),
                  onTap: (index) {
                    final images = MultiImageProvider(
                      postMedias
                          .map((e) => CachedNetworkImageProvider(e.mediaUrl))
                          .toList(),
                      initialIndex: index,
                    );
                    showImageViewerPager(
                      context,
                      images,
                      useSafeArea: true,
                      doubleTapZoomable: true,
                      swipeDismissible: true,
                      onPageChanged: (page) {},
                      onViewerDismissed: (page) {},
                    );
                  },
                  children: postMedias
                      .map(
                        (postMedia) => Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            // color: Theme.of(
                            //   context,
                            // ).colorScheme.surfaceContainer,
                            // borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: CachedNetworkImageProvider(
                                postMedia.mediaUrl,
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          )
        : postMedias.first.mediaType == 'video'
        ? Column(
            children: [
              5.toSizedBoxVertical,
              _DynamicAspectRatioVideo(
                videoUrl: postMedias.first.mediaUrl,
                thumbnailUrl: postMedias.first.thumbnailUrl,
              ),
            ],
          )
        : Column(
            children: [
              5.toSizedBoxVertical,
              _DynamicAspectRatioImage(
                imageUrl: postMedias.first.mediaUrl,
                onTap: () {
                  final images = MultiImageProvider(
                    postMedias
                        .map((e) => CachedNetworkImageProvider(e.mediaUrl))
                        .toList(),
                  );
                  showImageViewerPager(
                    context,
                    images,
                    useSafeArea: true,
                    doubleTapZoomable: true,
                    swipeDismissible: true,
                    onPageChanged: (page) {},
                    onViewerDismissed: (page) {},
                  );
                },
              ),
            ],
          );
  }
}

// Widget that displays image with fixed height (matching video heights)
class _DynamicAspectRatioImage extends StatefulWidget {
  const _DynamicAspectRatioImage({
    required this.imageUrl,
    required this.onTap,
  });

  final String imageUrl;
  final VoidCallback onTap;

  @override
  State<_DynamicAspectRatioImage> createState() =>
      _DynamicAspectRatioImageState();
}

class _DynamicAspectRatioImageState extends State<_DynamicAspectRatioImage> {
  double? _height;

  @override
  void initState() {
    super.initState();
    _loadOrientationInBackground();
  }

  bool _isGif() {
    final url = widget.imageUrl.toLowerCase();
    // Check if URL contains .gif before query parameters
    return url.contains('.gif') || url.contains('gif_');
  }

  double _determineHeight(BuildContext context) {
    // GIFs are always square
    if (_isGif()) {
      return MediaQuery.of(context).size.width;
    }

    // Try to get cached ratio synchronously
    final cachedRatio = AspectRatioCache().getCachedRatio(widget.imageUrl);
    if (cachedRatio != null) {
      // Portrait: 425px, Landscape: 300px (matching video heights)
      return cachedRatio < 1.0 ? 425.0 : 300.0;
    }
    // Default to landscape height
    return 300.0;
  }

  Future<void> _loadOrientationInBackground() async {
    // Skip aspect ratio loading for GIFs since they're always square
    if (_isGif()) return;

    try {
      final ratio = await AspectRatioCache().getAspectRatio(widget.imageUrl);
      if (mounted) {
        final newHeight = ratio < 1.0 ? 425.0 : 300.0;
        if (_height != newHeight) {
          setState(() {
            _height = newHeight;
          });
        }
      }
    } catch (e) {
      // Keep default height
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = _height ?? _determineHeight(context);

    return GestureDetector(
      onTap: widget.onTap,
      child: SizedBox(
        width: double.infinity,
        height: _isGif() ? 250 : height,
        child: CachedNetworkImage(
          imageUrl: widget.imageUrl,
          maxHeightDiskCache: 1500,
          maxWidthDiskCache: 1500,
          fit: BoxFit.cover,
          errorWidget: (context, url, error) => const Center(
            child: Icon(
              Icons.broken_image,
              size: 48,
              color: Colors.white38,
            ),
          ),
        ),
      ),
    );
  }
}

// Widget that dynamically determines video aspect ratio from thumbnail with caching
class _DynamicAspectRatioVideo extends StatefulWidget {
  const _DynamicAspectRatioVideo({
    required this.videoUrl,
    required this.thumbnailUrl,
  });

  final String videoUrl;
  final String? thumbnailUrl;

  @override
  State<_DynamicAspectRatioVideo> createState() =>
      _DynamicAspectRatioVideoState();
}

class _DynamicAspectRatioVideoState extends State<_DynamicAspectRatioVideo> {
  late double _height;

  @override
  void initState() {
    super.initState();
    _height = _determineHeight();
    // Load in background without setState to avoid jumps
    _loadOrientationInBackground();
  }

  @override
  void didUpdateWidget(_DynamicAspectRatioVideo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.thumbnailUrl != widget.thumbnailUrl) {
      setState(() {
        _height = _determineHeight();
      });
      _loadOrientationInBackground();
    }
  }

  double _determineHeight() {
    // Try to get cached ratio synchronously to avoid layout jumps
    final cachedRatio = AspectRatioCache().getCachedRatio(widget.thumbnailUrl);
    if (cachedRatio != null) {
      // Portrait: 425px (reduced by 15% from 500px)
      // Landscape: 300px
      return cachedRatio < 1.0 ? 425.0 : 300.0;
    }
    // Default to landscape height to minimize initial layout
    return 300.0;
  }

  Future<void> _loadOrientationInBackground() async {
    if (widget.thumbnailUrl == null || widget.thumbnailUrl!.isEmpty) {
      return;
    }

    try {
      final ratio = await AspectRatioCache().getAspectRatio(
        widget.thumbnailUrl,
      );
      if (mounted) {
        final newHeight = ratio < 1.0 ? 425.0 : 300.0;
        // Only update if height actually changed to avoid unnecessary rebuilds
        if (_height != newHeight) {
          setState(() {
            _height = newHeight;
          });
        }
      }
    } catch (e) {
      // Keep default height on error
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use fixed heights: Portrait 425px, Landscape 300px
    return Container(
      width: double.infinity,
      height: _height,
      // clipBehavior: Clip.hardEdge,
      // decoration: BoxDecoration(
      //   color: Theme.of(context).colorScheme.surfaceContainer,
      //   borderRadius: BorderRadius.circular(12),
      // ),
      child: VideoPlayerWidget(
        key: Key('post_video_${widget.videoUrl}'),
        videoUrl: widget.videoUrl,
        thumbnailUrl: widget.thumbnailUrl,
        autoPlay: true,
        onTap: (position) {
          // Navigator will automatically continue from current position
          // since we're using the same shared controller
          Navigator.of(context, rootNavigator: true).push(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  VideoPreviewWidget(
                    videoUrl: widget.videoUrl,
                    thumbnailUrl: widget.thumbnailUrl,
                    initialPosition: position,
                  ),
              transitionDuration: const Duration(milliseconds: 300),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                    return FadeTransition(
                      opacity: animation,
                      child: child,
                    );
                  },
              fullscreenDialog: true,
            ),
          );
        },
      ),
    );
  }
}
