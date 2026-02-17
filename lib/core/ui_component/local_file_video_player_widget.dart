import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/ui_component/local_file_video_preview.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

// =============================================================================
// GLOBAL MUTE STATE MANAGER
// =============================================================================

class VideoMuteManager {
  VideoMuteManager._internal();
  factory VideoMuteManager() => _instance;
  static final VideoMuteManager _instance = VideoMuteManager._internal();

  bool _isMuted = true;
  final _listeners = <Function(bool)>[];

  bool get isMuted => _isMuted;

  void toggleMute() {
    _isMuted = !_isMuted;
    _notifyListeners();
  }

  void setMuted(bool muted) {
    if (_isMuted != muted) {
      _isMuted = muted;
      _notifyListeners();
    }
  }

  void addListener(Function(bool) listener) {
    _listeners.add(listener);
  }

  void removeListener(Function(bool) listener) {
    _listeners.remove(listener);
  }

  void _notifyListeners() {
    for (var listener in _listeners) {
      listener(_isMuted);
    }
  }
}

// =============================================================================
// PLAYER MANAGER
// =============================================================================

class PlayerManager with WidgetsBindingObserver {
  factory PlayerManager() => _instance;

  PlayerManager._internal() {
    // Start periodic cleanup timer
    _cleanupTimer = Timer.periodic(_cleanupInterval, (_) {
      cleanupUnusedControllers();
    });
    // Register as an observer
    WidgetsBinding.instance.addObserver(this);
  }
  static final PlayerManager _instance = PlayerManager._internal();

  // A map to keep track of visible videos
  final Map<String, bool> _visibleVideos = {};
  // Registry to keep track of active controllers
  final Map<String, VideoPlayerController> _controllerRegistry = {};
  // Track controller references and their users
  final Map<String, int> _controllerRefCounts = {};
  final DefaultCacheManager _cacheManager = DefaultCacheManager();
  final VideoMuteManager _muteManager = VideoMuteManager();

  // Preload queue to handle upcoming videos
  final List<String> _preloadQueue = [];
  static const int _maxPreloadVideos = 3;
  bool _isPreloading = false;
  Timer? _cleanupTimer; // Timer for periodic cleanup
  static const Duration _cleanupInterval = Duration(seconds: 10);

  // Store last position before navigating away
  final Map<String, Duration> _lastNavPausePositions = {};

  // Store the position when navigating away
  void setNavPausePosition(String videoUrl, Duration position) {
    _lastNavPausePositions[videoUrl] = position;
  }

  // Retrieve and clear the stored position
  Duration? getNavPausePosition(String videoUrl) {
    return _lastNavPausePositions.remove(videoUrl);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      // Pause all active videos when app is paused or detached
      for (var controller in _controllerRegistry.values) {
        if (controller.value.isInitialized && controller.value.isPlaying) {
          controller.pause();
        }
      }
    }
    // Add logic for AppLifecycleState.resumed if needed (e.g., specific resume behavior)
  }

  // Mark a video as visible or not visible
  void setVideoVisibility(String videoUrl, bool isVisible) {
    _visibleVideos[videoUrl] = isVisible;

    // If video becomes visible, prioritize it in preload queue
    if (isVisible && !_controllerRegistry.containsKey(videoUrl)) {
      _preloadQueue.remove(videoUrl);
      _preloadQueue.insert(0, videoUrl);
      _processPreloadQueue();
    }
  }

  // Process preload queue asynchronously
  Future<void> _processPreloadQueue() async {
    if (_isPreloading || _preloadQueue.isEmpty) return;

    _isPreloading = true;

    try {
      // Only preload up to max videos
      while (_preloadQueue.isNotEmpty &&
          _controllerRegistry.length < _maxPreloadVideos) {
        final videoUrl = _preloadQueue.first;
        _preloadQueue.removeAt(0);

        // Skip if already loaded or currently visible
        if (_controllerRegistry.containsKey(videoUrl)) continue;

        // Create controller and initialize but don't play
        final controller = VideoPlayerController.networkUrl(
          Uri.parse(videoUrl),
        );
        await controller.initialize();
        if (!_controllerRegistry.containsKey(videoUrl)) {
          controller.setVolume(_muteManager.isMuted ? 0 : 1);
          _controllerRegistry[videoUrl] = controller;
          _controllerRefCounts[videoUrl] = 0; // Initialize reference count
        } else {
          // A controller was already created while we were initializing
          controller.dispose();
        }
      }
    } catch (e) {
      debugPrint('Error in preload queue: $e');
    } finally {
      _isPreloading = false;
    }
  }

  // Check if a video is visible
  bool isVideoVisible(String videoUrl) {
    return _visibleVideos[videoUrl] ?? false;
  }

  // Register a controller for reuse across screens
  void registerController(String videoUrl, VideoPlayerController controller) {
    _controllerRegistry[videoUrl] = controller;
    _controllerRefCounts[videoUrl] = 1; // Set initial reference count

    // Remove from preload queue if it was there
    _preloadQueue.remove(videoUrl);
  }

  // Get a registered controller if available and increment ref count
  VideoPlayerController? getRegisteredController(String videoUrl) {
    final controller = _controllerRegistry[videoUrl];
    if (controller != null) {
      _controllerRefCounts[videoUrl] =
          (_controllerRefCounts[videoUrl] ?? 0) + 1;
    }
    return controller;
  }

  // Release a controller reference and dispose it if no more references
  void releaseController(String videoUrl) {
    if (!_controllerRegistry.containsKey(videoUrl)) return;

    int currentCount = _controllerRefCounts[videoUrl] ?? 0;
    if (currentCount <= 1) {
      final controller = _controllerRegistry.remove(videoUrl);
      _controllerRefCounts.remove(videoUrl);
      if (controller != null) {
        controller.pause();
        controller.dispose();
      }
    } else {
      _controllerRefCounts[videoUrl] = currentCount - 1;
    }
  }

  // Check if a controller exists for a URL
  bool hasRegisteredController(String videoUrl) {
    return _controllerRegistry.containsKey(videoUrl);
  }

  // Add videos to preload queue
  void queueVideoPreload(List<String> videoUrls) {
    // Add new videos to queue, avoiding duplicates
    for (final url in videoUrls) {
      if (!_controllerRegistry.containsKey(url) &&
          !_preloadQueue.contains(url)) {
        _preloadQueue.add(url);
      }
    }

    // Start processing queue
    _processPreloadQueue();
  }

  // Pre-cache video thumbnails and videos for faster loading
  Future<void> precacheVideo(String videoUrl, {String? thumbnailUrl}) async {
    if (thumbnailUrl != null) {
      try {
        await _cacheManager.getSingleFile(thumbnailUrl);
      } catch (e) {
        debugPrint('Error precaching thumbnail: $e');
      }
    }

    // Add to preload queue instead of directly fetching
    if (!_controllerRegistry.containsKey(videoUrl) &&
        !_preloadQueue.contains(videoUrl)) {
      _preloadQueue.add(videoUrl);
      _processPreloadQueue();
    }
  }

  // Clear unused resources - implement a more aggressive cleanup strategy
  void cleanupUnusedControllers() {
    final keysToRemove = <String>[];

    // Find controllers that aren't visible and have no references
    for (final entry in _controllerRegistry.entries) {
      if (!(_visibleVideos[entry.key] ?? false) &&
          (_controllerRefCounts[entry.key] ?? 0) <= 0) {
        keysToRemove.add(entry.key);
      }
    }

    // Remove and dispose of unused controllers
    for (final key in keysToRemove) {
      final controller = _controllerRegistry.remove(key);
      _controllerRefCounts.remove(key);
      if (controller != null) {
        controller.dispose();
      }
    }
  }

  void cleanup() {
    // Remove observer
    WidgetsBinding.instance.removeObserver(this);
    _cleanupTimer?.cancel(); // Cancel the cleanup timer
    _preloadQueue.clear();
    _visibleVideos.clear();
    // Pause and dispose all controllers in registry
    for (var controller in _controllerRegistry.values) {
      if (controller.value.isPlaying) {
        controller.pause();
      }
      controller.dispose();
    }
    _controllerRegistry.clear();
    _controllerRefCounts.clear();
  }
}

// =============================================================================
// VIDEO PLAYER WIDGET
// =============================================================================

class VideoPlayerWidget extends StatefulWidget {
  const VideoPlayerWidget({
    super.key,
    required this.videoUrl,
    this.videoThumbnail,
    this.autoPlay = false,
    this.isMuted = true,
    this.preload = true,
    this.isAsset = false,
  });
  final String videoUrl;
  final String? videoThumbnail;
  final bool autoPlay;
  final bool isMuted;
  final bool preload;
  final bool isAsset;

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget>
    with AutomaticKeepAliveClientMixin, WidgetsBindingObserver {
  // Controllers and managers
  late final PlayerManager _playerManager;
  VideoPlayerController? _videoPlayerController;
  final _muteManager = VideoMuteManager();
  Timer? _bufferingTimer;
  Timer? _initTimeoutTimer;
  Timer? _visibilityTimer;

  // State variables
  bool _isPlaying = false;
  bool _isInitialized = false;
  bool _isInitializing = false;
  bool _isBuffering = false;
  bool _showBufferingIndicator = false;
  bool _hasError = false;
  bool _isDisposed = false;
  bool _isVisible = false;
  bool _placeholderEnabled = true;
  Duration _lastPosition = Duration.zero;
  bool _isThumbnailLoaded = false;
  bool _isControllerDisposed = false;
  int _retryCount = 0;
  static const int _maxRetries = 3;
  bool _isInBackground = false;

  // UI elements
  Widget? _thumbnailWidget;

  // Constants
  static const double _loaderSize = 24.0;
  static const Duration _initTimeoutDuration = Duration(seconds: 10);
  static const Duration _transitionDuration = Duration(milliseconds: 300);
  static const Duration _visibilityDebounceDuration = Duration(
    milliseconds: 500,
  );

  @override
  bool get wantKeepAlive => true;

  // =============================================================================
  // LIFECYCLE METHODS
  // =============================================================================

  @override
  void initState() {
    super.initState();
    _playerManager = PlayerManager();
    _loadThumbnail();

    // Delayed initialization to prioritize UI rendering
    if (widget.preload) {
      Future.microtask(() => _initializeController());
    }
    _muteManager.addListener(_onMuteStateChanged);

    // Add lifecycle observer
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didUpdateWidget(VideoPlayerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.videoUrl != oldWidget.videoUrl) {
      _loadThumbnail();
      if (_isInitialized) {
        _disposeController();
      }
      if (widget.preload || _isVisible) {
        Future.microtask(() => _initializeController());
      }
    }
  }

  @override
  void dispose() {
    _cleanupTimers();
    _muteManager.removeListener(_onMuteStateChanged);
    if (_videoPlayerController != null &&
        _videoPlayerController!.value.isPlaying) {
      _videoPlayerController!.pause();
    }
    _isDisposed = true;
    _disposeController();
    _thumbnailWidget = null;
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void deactivate() {
    if (_videoPlayerController != null &&
        _videoPlayerController!.value.isPlaying) {
      _videoPlayerController!.pause();
      _isPlaying = false;
      // No setState needed here as widget is being deactivated
    }
    super.deactivate();
  }

  void _cleanupTimers() {
    _bufferingTimer?.cancel();
    _initTimeoutTimer?.cancel();
    _visibilityTimer?.cancel();
    _bufferingTimer = null;
    _initTimeoutTimer = null;
    _visibilityTimer = null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _isInBackground = true;
      if (_videoPlayerController != null &&
          _videoPlayerController!.value.isPlaying) {
        _videoPlayerController!.pause();
        _isPlaying = false;
        if (mounted && !_isDisposed) setState(() {});
      }
    } else if (state == AppLifecycleState.resumed) {
      _isInBackground = false;
      if (_videoPlayerController != null &&
          !_videoPlayerController!.value.isPlaying &&
          widget.autoPlay &&
          _isVisible) {
        _videoPlayerController!.play();
        _isPlaying = true;
        if (mounted && !_isDisposed) setState(() {});
      }
    }
  }

  // =============================================================================
  // CONTROLLER MANAGEMENT
  // =============================================================================

  Future<void> _initializeController() async {
    if (_isDisposed || _isInitializing || _isControllerDisposed) return;

    _isInitializing = true;
    if (mounted && !_isDisposed) setState(() {});
    _placeholderEnabled = true;

    final navPausedPosition = _playerManager.getNavPausePosition(
      widget.videoUrl,
    );
    if (navPausedPosition != null) {
      _lastPosition = navPausedPosition;
    }

    _initTimeoutTimer?.cancel();
    _initTimeoutTimer = Timer(_initTimeoutDuration, () {
      if (_isInitializing && mounted && !_isDisposed) {
        _handleInitializationError();
      }
    });

    try {
      final existingController = _playerManager.getRegisteredController(
        widget.videoUrl,
      );

      if (existingController != null && !existingController.value.hasError) {
        _videoPlayerController = existingController;
        _setupController();
      } else {
        await _createNewController();
      }
    } catch (e) {
      debugPrint('Error initializing video: $e');
      _handleInitializationError();
    } finally {
      _initTimeoutTimer?.cancel();
    }
  }

  void _setupController() {
    if (_videoPlayerController == null || _isDisposed) return;

    try {
      if (_videoPlayerController!.value.isInitialized &&
          !_videoPlayerController!.value.hasError) {
        _videoPlayerController!.addListener(_videoListener);
        _isInitialized = true;
        _isInitializing = false;
        _isPlaying = _videoPlayerController!.value.isPlaying;
        _lastPosition = _videoPlayerController!.value.position;

        if (mounted && !_isDisposed) {
          setState(() {});

          Future.delayed(_transitionDuration, () {
            if (mounted && !_isDisposed) {
              _placeholderEnabled = false;
              setState(() {});
            }
          });

          if (widget.autoPlay && _isVisible && !_isPlaying) {
            Future.delayed(const Duration(milliseconds: 100), () {
              if (!_isDisposed &&
                  _videoPlayerController != null &&
                  !_videoPlayerController!.value.hasError) {
                _videoPlayerController!.play();
                _isPlaying = true;
                if (mounted && !_isDisposed) setState(() {});
              }
            });
          }
        }
      } else {
        _handleInitializationError();
      }
    } catch (e) {
      debugPrint('Error setting up controller: $e');
      _handleInitializationError();
    }
  }

  Future<void> _createNewController() async {
    if (_isDisposed) return;

    try {
      final controller = widget.isAsset
          ? VideoPlayerController.file(File(widget.videoUrl))
          : VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));

      controller.setVolume(_muteManager.isMuted ? 0 : 1);
      await controller.initialize();

      if (_isDisposed) {
        controller.dispose();
        return;
      }

      _videoPlayerController = controller;
      _playerManager.registerController(
        widget.videoUrl,
        _videoPlayerController!,
      );
      _setupController();
    } catch (e) {
      debugPrint('Error creating new controller: $e');
      _handleInitializationError();
    }
  }

  void _handleInitializationError() {
    if (_retryCount < _maxRetries) {
      _retryCount++;
      debugPrint(
        'Retrying video initialization (attempt $_retryCount of $_maxRetries)',
      );
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted && !_isDisposed) {
          _initializeController();
        }
      });
    } else {
      if (mounted && !_isDisposed) {
        setState(() {
          _hasError = true;
          _isInitializing = false;
          _isInitialized = false;
        });
      }
    }
  }

  void _disposeController() {
    if (_videoPlayerController != null) {
      try {
        _lastPosition = _videoPlayerController!.value.position;
        _videoPlayerController!.removeListener(_videoListener);
        _playerManager.releaseController(widget.videoUrl);
        _videoPlayerController = null;
        _isInitialized = false;
        _isPlaying = false;
        _isBuffering = false;
        _isControllerDisposed = true;
      } catch (e) {
        debugPrint('Error disposing controller: $e');
      }
    }
  }

  void _videoListener() {
    if (!mounted || _isDisposed || _videoPlayerController == null) return;

    try {
      final controller = _videoPlayerController!;

      // Verify controller is still valid
      if (!controller.value.isInitialized) return;

      final isPlaying = controller.value.isPlaying;
      final isBuffering = controller.value.isBuffering;
      final hasError = controller.value.hasError;
      bool shouldUpdate = false;

      // Check if video reached the end
      if (controller.value.position >= controller.value.duration) {
        controller.seekTo(Duration.zero);
        controller.pause();
        _isPlaying = false;
        _lastPosition = Duration.zero;
        shouldUpdate = true;
      } else if (_isBuffering != isBuffering ||
          _isPlaying != isPlaying ||
          hasError != _hasError) {
        // Only update if there's an actual state change
        final oldIsPlaying = _isPlaying;
        final oldIsBuffering = _isBuffering;

        _isPlaying = isPlaying;
        _isBuffering = isBuffering;
        if (hasError) {
          _hasError = true;
        }
        shouldUpdate = true;

        // Only handle buffering change if state actually changed
        if (oldIsBuffering != isBuffering) {
          _handleBufferingChange(isBuffering);
        }
      }

      // Save current position (no need to trigger setState)
      _lastPosition = controller.value.position;

      // Throttle state updates to reduce frequency
      if (shouldUpdate) {
        // Use microtask to batch multiple rapid updates
        Future.microtask(() {
          if (mounted && !_isDisposed) setState(() {});
        });
      }
    } catch (e) {
      // Handle possible exceptions when controller is disposed
      debugPrint('Error in video listener: $e');
    }
  }

  void _handleBufferingChange(bool isBuffering) {
    if (isBuffering) {
      _bufferingTimer?.cancel();

      // Delay showing buffering indicator to hide brief buffering moments
      _bufferingTimer = Timer(const Duration(milliseconds: 800), () {
        if (mounted && !_isDisposed) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && !_isDisposed) {
              setState(() {
                _showBufferingIndicator = true;
              });
            }
          });
        }
      });
    } else {
      _bufferingTimer?.cancel();
      if (_showBufferingIndicator) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && !_isDisposed) {
            setState(() {
              _showBufferingIndicator = false;
            });
          }
        });
      }
    }
  }

  // =============================================================================
  // EVENT HANDLERS
  // =============================================================================

  void _onMuteStateChanged(bool isMuted) {
    if (_isInitialized && _videoPlayerController != null) {
      _videoPlayerController!.setVolume(isMuted ? 0 : 1);
    }
  }

  void _handleVisibilityChanged(double visibleFraction) {
    _visibilityTimer?.cancel();
    _visibilityTimer = Timer(_visibilityDebounceDuration, () {
      if (_isDisposed) return;

      final wasVisible = _isVisible;
      final isNowVisible = visibleFraction > 0.8;

      if (wasVisible == isNowVisible) return;

      _isVisible = isNowVisible;
      _playerManager.setVideoVisibility(widget.videoUrl, isNowVisible);

      bool needsStateUpdate = false;

      // Handle video state changes without immediate setState
      if (!isNowVisible) {
        if (_videoPlayerController != null &&
            _videoPlayerController!.value.isPlaying) {
          _videoPlayerController!.pause();
          _isPlaying = false;
          needsStateUpdate = true;
        }
      } else if (isNowVisible &&
          widget.autoPlay &&
          !_isPlaying &&
          _isInitialized) {
        _videoPlayerController?.play();
        _isPlaying = true;
        needsStateUpdate = true;
      }

      // Batch state updates
      if (needsStateUpdate) {
        Future.microtask(() {
          if (mounted && !_isDisposed) setState(() {});
        });
      }

      // Initialize controller if needed
      if (!wasVisible && isNowVisible && !_isInitialized && !_isInitializing) {
        Future.microtask(() => _initializeController());
      }
    });
  }

  void _navigateToVideoPreview() {
    final currentController = _videoPlayerController;
    if (!_isInitialized || _hasError || currentController == null) return;

    try {
      Duration positionToStore = currentController.value.position;
      if (_isPlaying) {
        currentController.pause();
        _isPlaying = false;
        if (mounted && !_isDisposed) setState(() {});
      }

      // Store position in manager regardless of play state
      _playerManager.setNavPausePosition(widget.videoUrl, positionToStore);

      // Pause video before navigation
      currentController.pause();
      _isPlaying = false;
      if (mounted && !_isDisposed) setState(() {});

      context.router.pushWidget(
        VideoPreview(
          videoUrl: widget.videoUrl,
          videoThumbnail: widget.videoThumbnail,
          controller: currentController,
        ),
      );
    } catch (e) {
      debugPrint('Error navigating to video preview: $e');
    }
  }

  // =============================================================================
  // UI BUILDERS
  // =============================================================================

  Widget _buildLoadingIndicator() {
    return const AppLoadingIndicator();
  }

  void _loadThumbnail() {
    if (widget.videoThumbnail != null) {
      _thumbnailWidget = _buildNetworkThumbnail();
    } else {
      _thumbnailWidget = _buildPlaceholderThumbnail();
    }
  }

  Widget _buildNetworkThumbnail() {
    return CachedNetworkImage(
      imageUrl: widget.videoThumbnail!,
      fit: BoxFit.cover,
      height: double.infinity,
      width: double.infinity,
      placeholder: (context, url) => _buildLoadingPlaceholder(),
      errorWidget: (context, url, error) => _buildErrorPlaceholder(),
      fadeInDuration: const Duration(milliseconds: 100),
      imageBuilder: (context, imageProvider) {
        _isThumbnailLoaded = true;
        return Image(image: imageProvider, fit: BoxFit.cover);
      },
    );
  }

  Widget _buildPlaceholderThumbnail() {
    return Container(
      color: Colors.black26,
      child: Center(
        child: _buildLoadingIndicator(),
      ),
    );
  }

  Widget _buildLoadingPlaceholder() {
    return Container(
      color: Colors.black26,
      child: Center(
        child: _buildLoadingIndicator(),
      ),
    );
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      color: Colors.black26,
      child: const Center(
        child: Icon(Icons.error),
      ),
    );
  }

  Widget _buildVideoPlayer() {
    if (!_isInitialized || _videoPlayerController == null) {
      return _buildThumbnail();
    }

    // Use RepaintBoundary to isolate video player painting
    return Stack(
      fit: StackFit.expand,
      children: [
        // Wrap video player in RepaintBoundary for better performance
        RepaintBoundary(
          child: SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _videoPlayerController!.value.size.width ?? 640,
                height: _videoPlayerController!.value.size.height ?? 360,
                child: VideoPlayer(_videoPlayerController!),
              ),
            ),
          ),
        ),

        // Video controls layer - uses GestureDetector for tap handling
        GestureDetector(
          onTap: _navigateToVideoPreview,
          behavior: HitTestBehavior.translucent,
          child: Container(
            color: Colors.transparent,
          ),
        ),

        // Placeholder for smooth transition - using AnimatedCrossFade for better transition
        AnimatedCrossFade(
          firstChild: _thumbnailWidget ?? Container(color: Colors.black26),
          secondChild: Container(color: Colors.transparent),
          crossFadeState: _placeholderEnabled
              ? CrossFadeState.showFirst
              : CrossFadeState.showSecond,
          duration: _transitionDuration,
          layoutBuilder: (topChild, topChildKey, bottomChild, bottomChildKey) {
            return Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  key: bottomChildKey,
                  child: bottomChild,
                ),
                Positioned.fill(
                  key: topChildKey,
                  child: topChild,
                ),
              ],
            );
          },
        ),

        // Delayed buffering indicator
        if (_showBufferingIndicator)
          AnimatedOpacity(
            opacity: _showBufferingIndicator ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: Center(
              child: _buildLoadingIndicator(),
            ),
          ),
      ],
    );
  }

  Widget _buildThumbnail() {
    if (_thumbnailWidget == null) {
      _loadThumbnail();
    }

    return _thumbnailWidget ??
        Container(
          color: Colors.black26,
          child: const Center(
            child: CircularProgressIndicator.adaptive(),
          ),
        );
  }

  Widget _buildVolumeButton() {
    return Positioned(
      top: 10,
      left: 10,
      child: GestureDetector(
        onTap: () {
          _muteManager.toggleMute();
          if (mounted && !_isDisposed) setState(() {});
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: .5),
            shape: BoxShape.circle,
          ),
          child: Icon(
            _muteManager.isMuted ? Icons.volume_off : Icons.volume_up,
            color: Colors.white,
            size: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      color: Colors.black.withValues(alpha: .7),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Theme.of(context).colorScheme.primary,
              size: 60,
            ),
            const SizedBox(height: 16),
            const Text(
              'Error playing video',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // Direct setState before calling initialize
                if (mounted && !_isDisposed) {
                  setState(() {
                    _hasError = false;
                    _isInitialized = false; // Reset initialized state
                    _isInitializing = true; // Set initializing before calling
                    _placeholderEnabled = true; // Reset placeholder
                    _lastPosition =
                        Duration.zero; // Reset last position on error retry
                    // _pausedForNavigation = false; // REMOVED
                  });
                }
                _initializeController();
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return VisibilityDetector(
      key: Key(widget.videoUrl),
      onVisibilityChanged: (info) =>
          _handleVisibilityChanged(info.visibleFraction),
      child: RepaintBoundary(
        child: GestureDetector(
          onTap: _navigateToVideoPreview,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (_hasError) _buildErrorWidget() else _buildVideoPlayer(),
              _buildVolumeButton(),

              // Show initialization overlay - only if needed
              if (_isInitializing && !_isThumbnailLoaded)
                Container(
                  color: Colors.black.withValues(alpha: .3),
                  child: Center(
                    child: _buildLoadingIndicator(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
