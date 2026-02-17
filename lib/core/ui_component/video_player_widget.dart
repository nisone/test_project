import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Global video settings service to manage mute state across all video players
class GlobalVideoSettings {
  factory GlobalVideoSettings() => _instance;
  GlobalVideoSettings._internal();
  static final GlobalVideoSettings _instance = GlobalVideoSettings._internal();

  final _muteController = StreamController<bool>.broadcast();
  bool _isMuted = true; // Default to muted

  // Track the currently playing video
  VideoPlayerWidgetState? _currentlyPlayingVideo;

  Stream<bool> get muteStream => _muteController.stream;
  bool get isMuted => _isMuted;

  void toggleMute() {
    _isMuted = !_isMuted;
    _muteController.add(_isMuted);
  }

  void setMute(bool mute) {
    _isMuted = mute;
    _muteController.add(_isMuted);
  }

  /// Register a video as the currently playing one
  /// This will pause any other currently playing video
  void registerPlayingVideo(VideoPlayerWidgetState videoState) {
    if (_currentlyPlayingVideo != null &&
        _currentlyPlayingVideo != videoState) {
      _currentlyPlayingVideo!.pause();
    }
    _currentlyPlayingVideo = videoState;
  }

  /// Unregister a video when it stops playing
  void unregisterPlayingVideo(VideoPlayerWidgetState videoState) {
    if (_currentlyPlayingVideo == videoState) {
      _currentlyPlayingVideo = null;
    }
  }

  void dispose() {
    _muteController.close();
  }
}

/// Aspect Ratio Cache Manager
/// Caches calculated aspect ratios for media to prevent layout shifts
class AspectRatioCache {
  static final AspectRatioCache _instance = AspectRatioCache._internal();
  factory AspectRatioCache() => _instance;
  AspectRatioCache._internal();

  // Cache aspect ratios by URL
  final Map<String, double> _ratioCache = {};
  final Map<String, Future<double>> _pendingCalculations = {};

  /// Get cached ratio synchronously if available
  double? getCachedRatio(String? thumbnailUrl) {
    if (thumbnailUrl == null || thumbnailUrl.isEmpty) return null;
    return _ratioCache[thumbnailUrl];
  }

  /// Get cached aspect ratio or calculate if not cached
  Future<double> getAspectRatio(
    String? thumbnailUrl, {
    double defaultRatio = 16 / 9,
  }) async {
    if (thumbnailUrl == null || thumbnailUrl.isEmpty) {
      return defaultRatio;
    }

    // Return cached ratio if available
    if (_ratioCache.containsKey(thumbnailUrl)) {
      return _ratioCache[thumbnailUrl]!;
    }

    // If already calculating, wait for that
    if (_pendingCalculations.containsKey(thumbnailUrl)) {
      return _pendingCalculations[thumbnailUrl]!;
    }

    // Start new calculation
    _pendingCalculations[thumbnailUrl] = _calculateAspectRatio(
      thumbnailUrl,
      defaultRatio,
    );

    try {
      final ratio = await _pendingCalculations[thumbnailUrl]!;
      _ratioCache[thumbnailUrl] = ratio;
      return ratio;
    } finally {
      _pendingCalculations.remove(thumbnailUrl);
    }
  }

  Future<double> _calculateAspectRatio(String url, double defaultRatio) async {
    try {
      final completer = Completer<double>();
      final imageProvider = CachedNetworkImageProvider(url);
      final stream = imageProvider.resolve(const ImageConfiguration());

      late ImageStreamListener listener;
      listener = ImageStreamListener(
        (ImageInfo image, bool synchronousCall) {
          final ratio =
              image.image.width.toDouble() / image.image.height.toDouble();
          if (!completer.isCompleted) {
            completer.complete(ratio);
          }
          stream.removeListener(listener);
        },
        onError: (dynamic error, StackTrace? stackTrace) {
          if (!completer.isCompleted) {
            completer.complete(defaultRatio);
          }
          stream.removeListener(listener);
        },
      );

      stream.addListener(listener);

      // Add timeout to prevent hanging
      return completer.future.timeout(
        const Duration(seconds: 3),
        onTimeout: () {
          stream.removeListener(listener);
          return defaultRatio;
        },
      );
    } catch (e) {
      return defaultRatio;
    }
  }

  /// Clear the cache
  void clear() {
    _ratioCache.clear();
    _pendingCalculations.clear();
  }
}

/// Shared Video Controller Manager
/// This manages shared video controllers across different views to enable seamless playback
class SharedVideoControllerManager {
  static final SharedVideoControllerManager _instance =
      SharedVideoControllerManager._internal();
  factory SharedVideoControllerManager() => _instance;
  SharedVideoControllerManager._internal();

  // Store controllers by video URL
  final Map<String, VideoPlayerController> _controllers = {};
  final Map<String, List<VoidCallback>> _listeners = {};
  final Map<String, bool> _initializing = {};

  /// Get or create a controller for the given video URL
  Future<VideoPlayerController> getController(String videoUrl) async {
    // If we already have a controller for this URL, return it
    if (_controllers.containsKey(videoUrl)) {
      return _controllers[videoUrl]!;
    }

    // If we're already initializing this controller, wait
    if (_initializing[videoUrl] == true) {
      // Wait for initialization to complete
      while (_initializing[videoUrl] == true) {
        await Future.delayed(const Duration(milliseconds: 100));
      }
      if (_controllers.containsKey(videoUrl)) {
        return _controllers[videoUrl]!;
      }
    }

    // Mark as initializing
    _initializing[videoUrl] = true;

    try {
      // Create and initialize new controller
      final controller = VideoPlayerController.networkUrl(
        Uri.parse(videoUrl),
      );

      await controller.initialize();

      // Store the controller
      _controllers[videoUrl] = controller;
      _listeners[videoUrl] = [];

      // Apply global mute setting
      controller.setVolume(GlobalVideoSettings().isMuted ? 0.0 : 1.0);

      return controller;
    } catch (e) {
      throw e;
    } finally {
      _initializing[videoUrl] = false;
    }
  }

  /// Register a listener for controller updates
  void addListener(String videoUrl, VoidCallback listener) {
    _listeners[videoUrl]?.add(listener);
    _controllers[videoUrl]?.addListener(listener);
  }

  /// Unregister a listener
  void removeListener(String videoUrl, VoidCallback listener) {
    _listeners[videoUrl]?.remove(listener);
    _controllers[videoUrl]?.removeListener(listener);
  }

  /// Dispose a specific controller (when no longer needed anywhere)
  void disposeController(String videoUrl) {
    // Only dispose if there are no more listeners
    if (_listeners[videoUrl]?.isEmpty ?? true) {
      _controllers[videoUrl]?.pause(); // Ensure video is paused before disposal
      _controllers[videoUrl]?.dispose();
      _controllers.remove(videoUrl);
      _listeners.remove(videoUrl);
    }
  }

  /// Dispose all controllers
  void disposeAll() {
    for (final controller in _controllers.values) {
      controller.pause(); // Ensure all videos are paused
      controller.dispose();
    }
    _controllers.clear();
    _listeners.clear();
    _initializing.clear();
  }

  /// Pause all playing videos - useful for app lifecycle management
  void pauseAll() {
    for (final controller in _controllers.values) {
      if (controller.value.isPlaying) {
        controller.pause();
      }
    }
  }
}

/// Video Player Widget with thumbnail and smooth transition
///
/// Features:
/// - Auto-play when visible (with configurable threshold)
/// - Debounced visibility detection to prevent excessive updates
/// - Hysteresis for play/pause decisions to prevent rapid toggling
/// - Smooth thumbnail-to-video transition
/// - Global video settings for mute state
/// - Single video playback enforcement (only one video plays at a time)
/// - Proper memory management and disposal
/// - Loading and error states
class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;
  final String? thumbnailUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool autoPlay;
  final bool looping;
  final bool showControls;
  final void Function(Duration position)? onTap;
  final BorderRadius? borderRadius;
  final Duration? startAt;

  const VideoPlayerWidget({
    Key? key,
    required this.videoUrl,
    this.thumbnailUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.autoPlay = false,
    this.looping = true,
    this.showControls = true,
    this.onTap,
    this.borderRadius,
    this.startAt,
  }) : super(key: key);

  @override
  State<VideoPlayerWidget> createState() => VideoPlayerWidgetState();
}

class VideoPlayerWidgetState extends State<VideoPlayerWidget>
    with WidgetsBindingObserver {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _isPlaying = false;
  bool _showThumbnail = true;
  bool _hasError = false;
  bool _hasFirstFrame = false;
  StreamSubscription? _muteSubscription;
  bool _isVisible = false;
  Timer? _visibilityDebounceTimer;
  bool _isDisposed = false;
  int _retryCount = 0;
  static const int _maxRetries = 5; // Increased retries
  Timer? _retryTimer;
  bool _ignoreVisibilityChanges =
      false; // Flag to disable visibility detection when in fullscreen
  bool _rebuildScheduled = false;

  bool get _hasThumbnail =>
      (widget.thumbnailUrl?.trim().isNotEmpty ?? false) &&
      widget.thumbnailUrl!.trim().toLowerCase() != 'null';

  /// Safe setState: apply state changes immediately, and coalesce a rebuild safely
  void _safeSetState(VoidCallback fn) {
    if (_isDisposed || !mounted) return;

    // If the scheduler is idle, perform the mutation inside setState immediately
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      setState(fn);
      return;
    }

    // Otherwise we're in a pipeline phase (build/layout/paint/etc.).
    // Apply mutation now and schedule a single post-frame rebuild.
    fn();
    if (_rebuildScheduled) return;
    _rebuildScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _rebuildScheduled = false;
      if (!_isDisposed && mounted) {
        setState(() {});
      }
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Defer initialization to the next frame to avoid setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _isDisposed) return;
      _initializeVideo();
    });
    _listenToMuteChanges();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Check disposal first
    if (_isDisposed || !mounted) return;

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      // Pause video when app goes to background
      if (_controller != null && _isPlaying && !_isDisposed) {
        _controller!.pause();
        _safeSetState(() => _isPlaying = false);
      }
      // Pause all videos when app is backgrounded
      SharedVideoControllerManager().pauseAll();
    } else if (state == AppLifecycleState.resumed) {
      // Don't auto-resume, let the visibility detector handle it
      _isVisible = false;
    }
  }

  void _listenToMuteChanges() {
    _muteSubscription = GlobalVideoSettings().muteStream.listen((isMuted) {
      if (!mounted || _isDisposed) return;
      if (_controller != null && _isInitialized) {
        _controller!.setVolume(isMuted ? 0.0 : 1.0);
      }
    });
  }

  void _onControllerUpdate() {
    // Exit immediately if widget is being disposed
    if (_isDisposed || !mounted || _controller == null) return;

    try {
      final value = _controller!.value;

      // Only update playing state if it changed
      if (value.isPlaying != _isPlaying) {
        _safeSetState(() => _isPlaying = value.isPlaying);
      }

      // Only update thumbnail once when first frame appears
      if (!_hasFirstFrame &&
          value.isInitialized &&
          !value.isBuffering &&
          (value.isPlaying || value.position > Duration.zero)) {
        _hasFirstFrame = true;
        _safeSetState(() {
          _showThumbnail = false;
        });
      }
    } catch (e) {
      // Silently ignore ALL errors - controller may be disposed
    }
  }

  Future<void> _initializeVideo() async {
    if (_isDisposed) return;

    try {
      // Use the shared controller manager to get/reuse controller
      _controller = await SharedVideoControllerManager().getController(
        widget.videoUrl,
      );

      if (!mounted || _isDisposed) {
        return;
      }

      _safeSetState(() {
        _isInitialized = true;
        _hasError = false;
        _retryCount = 0; // Reset retry count on success
      });

      // Listen for the first rendered frame before fading out the thumbnail
      SharedVideoControllerManager().addListener(
        widget.videoUrl,
        _onControllerUpdate,
      );

      // Set initial volume based on global mute state
      _controller!.setVolume(GlobalVideoSettings().isMuted ? 0.0 : 1.0);

      // Set looping
      _controller!.setLooping(widget.looping);

      // Seek to start position if provided (only if not already playing)
      if (widget.startAt != null && !_controller!.value.isPlaying) {
        await _controller!.seekTo(widget.startAt!);
      }

      // Check if already has first frame (when reusing controller)
      if (_controller!.value.isInitialized &&
          (_controller!.value.isPlaying ||
              _controller!.value.position > Duration.zero)) {
        _hasFirstFrame = true;
        _showThumbnail = false;
      }

      // If video is already visible and autoPlay is enabled, play it
      // (VisibilityDetector might have already fired before initialization completed)
      if (widget.autoPlay && _isVisible && mounted && !_isDisposed) {
        if (!_controller!.value.isPlaying) {
          GlobalVideoSettings().registerPlayingVideo(this);
          await _controller!.play();
        }
        if (mounted && !_isDisposed) {
          _safeSetState(() {
            _isPlaying = _controller!.value.isPlaying;
          });
        }
      }
    } catch (e) {
      if (mounted && !_isDisposed) {
        _safeSetState(() {
          _hasError = true;
          _isInitialized = false;
        });
        _scheduleRetry(); // Schedule automatic retry
      }
    }
  }

  void _scheduleRetry() {
    if (_retryCount >= _maxRetries || _isDisposed) {
      // After max retries, just keep showing thumbnail silently
      return;
    }

    _retryTimer?.cancel();
    // Retry silently with exponential backoff: 2s, 4s, 6s, 8s, 10s
    _retryTimer = Timer(Duration(seconds: 2 + _retryCount * 2), () {
      // Check disposal first
      if (_isDisposed || !mounted || !_hasError) return;

      _retryCount++;
      // Reset error state to hide any error UI
      _safeSetState(() {
        _hasError = false;
      });
      _initializeVideo(); // Retry loading the video silently
    });
  }

  Future<void> _togglePlayPause() async {
    if (_controller == null || !_isInitialized || !mounted || _isDisposed)
      return;

    if (_controller!.value.isPlaying) {
      await _controller!.pause();
      if (mounted && !_isDisposed) {
        _safeSetState(() => _isPlaying = false);
        GlobalVideoSettings().unregisterPlayingVideo(this);
      }
    } else {
      // Register this video as the currently playing one (pauses others)
      GlobalVideoSettings().registerPlayingVideo(this);
      await _controller!.play();
      if (mounted && !_isDisposed) {
        _safeSetState(() {
          _isPlaying = true;
        });
      }
    }
  }

  Future<void> playFromPosition(Duration position) async {
    if (_controller != null && _isInitialized && mounted && !_isDisposed) {
      // Register this video as the currently playing one (pauses others)
      GlobalVideoSettings().registerPlayingVideo(this);
      await _controller!.seekTo(position);
      await _controller!.play();
      if (mounted && !_isDisposed) {
        _safeSetState(() {
          _isPlaying = true;
        });
      }
    }
  }

  Future<void> pause() async {
    if (_controller != null &&
        _isInitialized &&
        _controller!.value.isPlaying &&
        mounted &&
        !_isDisposed) {
      await _controller!.pause();
      if (mounted && !_isDisposed) {
        _safeSetState(() => _isPlaying = false);
        GlobalVideoSettings().unregisterPlayingVideo(this);
      }
    }
  }

  Duration getCurrentPosition() {
    return _controller?.value.position ?? Duration.zero;
  }

  Duration getDuration() {
    return _controller?.value.duration ?? Duration.zero;
  }

  /// Handle visibility changes with debouncing to prevent excessive updates
  /// Twitter-style behavior: play when mostly visible, pause when scrolled away
  void _handleVisibilityChange(double visibleFraction) {
    // Skip visibility handling if disabled (e.g., when in fullscreen)
    if (_ignoreVisibilityChanges) return;

    // Cancel any pending visibility update
    _visibilityDebounceTimer?.cancel();

    // Twitter-style thresholds for smooth feed scrolling experience
    const double playThreshold = 0.7; // 70% visible to start playing
    const double pauseThreshold = 0.5; // Below 50% visible to pause
    const double hysteresis = 0.05; // 5% buffer zone

    // Debounce the visibility change by 150ms for better performance
    _visibilityDebounceTimer = Timer(const Duration(milliseconds: 150), () {
      // Check disposal first
      if (_isDisposed || !mounted) return;

      // Update visibility state with hysteresis
      bool wasVisible = _isVisible;

      if (!_isVisible && visibleFraction >= playThreshold) {
        _isVisible = true;
      } else if (_isVisible &&
          visibleFraction < (pauseThreshold - hysteresis)) {
        _isVisible = false;
      }

      // Handle autoplay when video becomes visible
      // Twitter-style: replay video when scrolling back into view
      if (widget.autoPlay &&
          _isVisible &&
          !wasVisible &&
          _isInitialized &&
          !_isPlaying &&
          _controller != null &&
          !_isDisposed) {
        GlobalVideoSettings().registerPlayingVideo(this);
        _controller!.play();
        _safeSetState(() => _isPlaying = true);
      }

      // Pause video if it's playing but not sufficiently visible
      if (_isPlaying && visibleFraction < pauseThreshold && !_isDisposed) {
        _controller?.pause();
        _safeSetState(() => _isPlaying = false);
        GlobalVideoSettings().unregisterPlayingVideo(this);
      }
    });
  }

  @override
  void dispose() {
    // CRITICAL: Set disposed flag FIRST before anything else
    // This immediately stops all callbacks from executing
    _isDisposed = true;

    // CRITICAL: Remove controller listener IMMEDIATELY
    // This must happen synchronously to prevent any more notifications
    try {
      if (_controller != null) {
        SharedVideoControllerManager().removeListener(
          widget.videoUrl,
          _onControllerUpdate,
        );
      }
    } catch (_) {
      // Silently ignore - we're disposing anyway
    }

    // Cancel all timers and subscriptions immediately
    try {
      _visibilityDebounceTimer?.cancel();
      _retryTimer?.cancel();
      _muteSubscription?.cancel();
    } catch (_) {
      // Silently ignore
    }

    // Remove lifecycle observer
    try {
      WidgetsBinding.instance.removeObserver(this);
    } catch (_) {
      // Silently ignore
    }

    // Pause video if playing (best effort, ignore errors)
    try {
      if (_controller != null && _controller!.value.isPlaying) {
        _controller!.pause();
      }
    } catch (_) {
      // Silently ignore
    }

    // Unregister from global settings (best effort)
    try {
      GlobalVideoSettings().unregisterPlayingVideo(this);
    } catch (_) {
      // Silently ignore
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('video_${widget.videoUrl}'),
      onVisibilityChanged: (info) {
        if (!mounted || _isDisposed) return;
        _handleVisibilityChange(info.visibleFraction);
      },
      child: GestureDetector(
        onTap: () {
          if (widget.onTap != null) {
            final pos = _controller?.value.position ?? Duration.zero;
            // Disable visibility detection immediately (no setState needed)
            _ignoreVisibilityChanges = true;

            widget.onTap!(pos);

            // Re-enable visibility detection when returning from fullscreen
            // Check if we're back to this widget after a delay
            Future.delayed(const Duration(milliseconds: 500), () {
              // Check disposal first
              if (_isDisposed || !mounted) return;

              // Check if navigation has completed (modal route dismissed)
              final route = ModalRoute.of(context);
              if (route?.isCurrent ?? false) {
                _ignoreVisibilityChanges = false;
              }
            });
          } else {
            _togglePlayPause();
          }
        },
        child: ClipRRect(
          borderRadius: widget.borderRadius ?? BorderRadius.zero,
          child: Container(
            width: widget.width,
            height: widget.height,
            color: Colors.black,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background - show grey when no thumbnail
                if (!_hasThumbnail && (_showThumbnail || !_isInitialized))
                  Container(
                    color: Colors.grey[900],
                    child: const Center(
                      child: Icon(
                        Icons.videocam,
                        color: Colors.white30,
                        size: 64,
                      ),
                    ),
                  ),

                // Thumbnail image - show when available and should be visible
                if (_hasThumbnail)
                  AnimatedOpacity(
                    opacity: (_showThumbnail || !_isInitialized) ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 450),
                    curve: Curves.easeOutCubic,
                    child: CachedNetworkImage(
                      imageUrl: widget.thumbnailUrl!,
                      fit: widget.fit,
                      width: widget.width,
                      height: widget.height,
                      memCacheWidth: 800, // Optimize memory usage
                      memCacheHeight: 800,
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[900],
                        child: const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.broken_image,
                                color: Colors.white30,
                                size: 48,
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Thumbnail failed',
                                style: TextStyle(
                                  color: Colors.white30,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                // Video Player - with fade transition
                if (_isInitialized && _controller != null)
                  AnimatedOpacity(
                    opacity: !_showThumbnail ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 650),
                    curve: Curves.easeOutCubic,
                    child: FittedBox(
                      fit: widget.fit,
                      child: SizedBox(
                        width: _controller!.value.size.width,
                        height: _controller!.value.size.height,
                        child: VideoPlayer(_controller!),
                      ),
                    ),
                  ),

                // Silent retry - no UI shown, just show thumbnail while retrying
                // Error is handled silently in the background

                // Play/Pause button overlay
                if (widget.showControls &&
                    _isInitialized &&
                    !_hasError &&
                    _controller != null &&
                    !_isDisposed)
                  Center(
                    child: AnimatedOpacity(
                      opacity: !_isPlaying ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 200),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ),

                // Mute indicator (top right) - show always, make tappable
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      GlobalVideoSettings().toggleMute();
                    },
                    child: StreamBuilder<bool>(
                      stream: GlobalVideoSettings().muteStream,
                      initialData: GlobalVideoSettings().isMuted,
                      builder: (context, snapshot) {
                        final isMuted = snapshot.data ?? true;
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            isMuted ? Icons.volume_off : Icons.volume_up,
                            color: Colors.white,
                            size: 14,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Video Preview Widget for full-screen or expanded video playback
class VideoPreviewWidget extends StatefulWidget {
  final String videoUrl;
  final String? thumbnailUrl;
  final Duration? initialPosition;
  final VoidCallback? onClose;
  final bool showCloseButton;

  const VideoPreviewWidget({
    Key? key,
    required this.videoUrl,
    this.thumbnailUrl,
    this.initialPosition,
    this.onClose,
    this.showCloseButton = true,
  }) : super(key: key);

  @override
  State<VideoPreviewWidget> createState() => _VideoPreviewWidgetState();
}

class _VideoPreviewWidgetState extends State<VideoPreviewWidget> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _isPlaying = false;
  bool _hasError = false;
  bool _showControls = true;
  Timer? _controlsTimer;
  StreamSubscription? _muteSubscription;
  StreamSubscription? _positionSubscription;
  bool _isDisposed = false;
  bool _rebuildScheduled = false;

  /// Safe setState: apply state changes immediately, and coalesce a rebuild safely
  void _safeSetState(VoidCallback fn) {
    if (_isDisposed || !mounted) return;

    // If the scheduler is idle, perform the mutation inside setState immediately
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      setState(fn);
      return;
    }

    // Otherwise we're in a pipeline phase (build/layout/paint/etc.).
    // Apply mutation now and schedule a single post-frame rebuild.
    fn();
    if (_rebuildScheduled) return;
    _rebuildScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _rebuildScheduled = false;
      if (!_isDisposed && mounted) {
        setState(() {});
      }
    });
  }

  @override
  void initState() {
    super.initState();
    // Set video preview to unmuted by default
    GlobalVideoSettings().setMute(false);
    // Defer initialization to avoid setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_isDisposed) {
        _initializeVideo();
      }
    });
    _listenToMuteChanges();
  }

  void _listenToMuteChanges() {
    _muteSubscription = GlobalVideoSettings().muteStream.listen((isMuted) {
      if (!mounted || _isDisposed) return;
      if (_controller != null && _isInitialized) {
        _controller!.setVolume(isMuted ? 0.0 : 1.0);
      }
    });
  }

  Future<void> _initializeVideo() async {
    try {
      // Use the shared controller manager to get/reuse controller
      _controller = await SharedVideoControllerManager().getController(
        widget.videoUrl,
      );

      if (!mounted || _isDisposed) return;

      _safeSetState(() {
        _isInitialized = true;
        _hasError = false;
      });

      // Set volume to unmuted for video preview
      _controller!.setVolume(1.0);

      // Only seek if we have an initial position and the video isn't already playing from a different position
      if (widget.initialPosition != null) {
        final currentPosition = _controller!.value.position;
        // Only seek if the difference is significant (more than 1 second)
        if ((currentPosition - widget.initialPosition!).abs() >
            const Duration(seconds: 1)) {
          await _controller!.seekTo(widget.initialPosition!);
        }
      }

      // Check if already playing (when reusing controller)
      _isPlaying = _controller!.value.isPlaying;

      // Auto play if not already playing
      if (!_isPlaying) {
        await _controller!.play();
        if (mounted && !_isDisposed) {
          _safeSetState(() => _isPlaying = true);
        }
      } else if (mounted && !_isDisposed) {
        _safeSetState(() {});
      }

      _startControlsTimer();
    } catch (e) {
      if (mounted && !_isDisposed) {
        _safeSetState(() {
          _hasError = true;
          _isInitialized = false;
        });
      }
    }
  }

  void _startControlsTimer() {
    _controlsTimer?.cancel();
    if (_isPlaying) {
      _controlsTimer = Timer(const Duration(seconds: 3), () {
        if (mounted && !_isDisposed && _isPlaying) {
          _safeSetState(() => _showControls = false);
        }
      });
    }
  }

  void _togglePlayPause() {
    if (_controller == null || !_isInitialized || !mounted || _isDisposed)
      return;

    if (_controller!.value.isPlaying) {
      _controller!.pause();
      if (mounted && !_isDisposed) {
        _safeSetState(() {
          _isPlaying = false;
          _showControls = true;
        });
      }
      _controlsTimer?.cancel();
    } else {
      _controller!.play();
      if (mounted && !_isDisposed) {
        _safeSetState(() => _isPlaying = true);
      }
      _startControlsTimer();
    }
  }

  void _toggleMute() {
    GlobalVideoSettings().toggleMute();
  }

  void _onTapScreen() {
    if (!mounted || _isDisposed) return;
    _safeSetState(() => _showControls = !_showControls);
    if (_showControls) {
      _startControlsTimer();
    } else {
      _controlsTimer?.cancel();
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '$hours:${twoDigits(minutes)}:${twoDigits(seconds)}';
    }
    return '${twoDigits(minutes)}:${twoDigits(seconds)}';
  }

  @override
  void dispose() {
    // CRITICAL: Set disposed flag FIRST before anything else
    _isDisposed = true;

    // Cancel all timers and subscriptions immediately
    try {
      _controlsTimer?.cancel();
      _muteSubscription?.cancel();
      _positionSubscription?.cancel();
    } catch (_) {
      // Silently ignore
    }

    // Pause video if playing (best effort, ignore errors)
    try {
      if (_controller != null && _controller!.value.isPlaying) {
        _controller!.pause();
      }
    } catch (_) {
      // Silently ignore
    }

    // Don't dispose the controller here as it might be reused
    // SharedVideoControllerManager will handle disposal when needed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onTap: _onTapScreen,
            child: Container(
              color: Colors.black,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Video Player
                  if (_isInitialized && _controller != null)
                    Center(
                      child: AspectRatio(
                        aspectRatio: _controller!.value.aspectRatio,
                        child: VideoPlayer(_controller!),
                      ),
                    ),

                  // Loading indicator when initializing or buffering
                  if (!_isInitialized && !_hasError)
                    Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                      ),
                    ),

                  // Show loading indicator when buffering
                  if (_isInitialized && _controller != null)
                    ValueListenableBuilder<VideoPlayerValue>(
                      valueListenable: _controller!,
                      builder: (context, value, child) {
                        if (_isDisposed || !mounted) {
                          return const SizedBox.shrink();
                        }
                        // Show loading when buffering
                        if (value.isBuffering) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),

                  // Error indicator
                  if (_hasError)
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Colors.white54,
                            size: 64,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Failed to load video',
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              if (widget.onClose != null) {
                                widget.onClose!();
                              } else {
                                Navigator.of(context).pop();
                              }
                            },
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    ),

                  // Controls overlay
                  if (_isInitialized && !_hasError)
                    IgnorePointer(
                      ignoring: !_showControls,
                      child: AnimatedOpacity(
                        opacity: _showControls ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 300),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black54,
                                Colors.transparent,
                                Colors.transparent,
                                Colors.black54,
                              ],
                              stops: const [0.0, 0.2, 0.8, 1.0],
                            ),
                          ),
                          child: Column(
                            children: [
                              // Top controls
                              SafeArea(
                                bottom: false,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const SizedBox(width: 48),
                                    const Spacer(),
                                    StreamBuilder<bool>(
                                      stream: GlobalVideoSettings().muteStream,
                                      initialData:
                                          GlobalVideoSettings().isMuted,
                                      builder: (context, snapshot) {
                                        final isMuted = snapshot.data ?? false;
                                        return IconButton(
                                          icon: Icon(
                                            isMuted
                                                ? Icons.volume_off
                                                : Icons.volume_up,
                                            color: Colors.white,
                                            size: 28,
                                          ),
                                          onPressed: _toggleMute,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),

                              const Spacer(),

                              // Center play/pause button
                              Center(
                                child: GestureDetector(
                                  onTap: _togglePlayPause,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black54,
                                      shape: BoxShape.circle,
                                    ),
                                    padding: const EdgeInsets.all(16),
                                    child: Icon(
                                      _isPlaying
                                          ? Icons.pause
                                          : Icons.play_arrow,
                                      color: Colors.white,
                                      size: 48,
                                    ),
                                  ),
                                ),
                              ),

                              const Spacer(),

                              // Bottom controls
                              SafeArea(
                                top: false,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  child: Column(
                                    children: [
                                      // Progress bar
                                      ValueListenableBuilder<VideoPlayerValue>(
                                        valueListenable: _controller!,
                                        builder: (context, value, child) {
                                          // Exit immediately if disposed to prevent rebuilds during disposal
                                          if (_isDisposed || !mounted) {
                                            return const SizedBox.shrink();
                                          }

                                          final position = value.position;
                                          final duration = value.duration;
                                          return Column(
                                            children: [
                                              SliderTheme(
                                                data: SliderTheme.of(context).copyWith(
                                                  trackHeight: 3,
                                                  thumbShape:
                                                      const RoundSliderThumbShape(
                                                        enabledThumbRadius: 6,
                                                      ),
                                                  overlayShape:
                                                      const RoundSliderOverlayShape(
                                                        overlayRadius: 14,
                                                      ),
                                                ),
                                                child: Slider(
                                                  value:
                                                      duration.inMilliseconds >
                                                          0
                                                      ? position.inMilliseconds
                                                            .toDouble()
                                                            .clamp(
                                                              0.0,
                                                              duration
                                                                  .inMilliseconds
                                                                  .toDouble(),
                                                            )
                                                      : 0.0,
                                                  min: 0.0,
                                                  max:
                                                      duration.inMilliseconds >
                                                          0
                                                      ? duration.inMilliseconds
                                                            .toDouble()
                                                      : 1.0,
                                                  activeColor: Colors.white,
                                                  inactiveColor: Colors.white24,
                                                  onChanged: (sliderValue) {
                                                    _controller?.seekTo(
                                                      Duration(
                                                        milliseconds:
                                                            sliderValue.toInt(),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                    ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      _formatDuration(position),
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                    Text(
                                                      _formatDuration(duration),
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          // Always visible close button (above everything)
          if (widget.showCloseButton)
            Positioned(
              top: 0,
              left: 0,
              child: SafeArea(
                child: GestureDetector(
                  onTap: () {
                    if (widget.onClose != null) {
                      widget.onClose!();
                    } else {
                      Navigator.of(context).pop(_controller?.value.position);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    color: Colors.transparent,
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
