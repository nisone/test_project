import 'package:chewie/chewie.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/ui_component/local_file_video_player_widget.dart';
import 'package:video_player/video_player.dart';

class VideoPreview extends StatefulWidget {
  const VideoPreview({
    required this.videoUrl,
    super.key,
    this.videoThumbnail,
    this.controller,
  });

  final String videoUrl;
  final String? videoThumbnail;
  final VideoPlayerController? controller;

  @override
  State<VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview> {
  bool isPlaying = false;
  double progress = 0;
  Duration duration = Duration.zero;
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  final _muteManager = VideoMuteManager();
  bool _isInitializing = false;
  bool _didInitializeDependencies = false;
  late final PlayerManager _playerManager = PlayerManager();
  bool _createdNewController = false;

  bool get _hasPassedController => widget.controller != null;

  @override
  void initState() {
    super.initState();
    if (_muteManager.isMuted) {
      _muteManager.toggleMute();
    }

    // Check for passed controller first
    if (_hasPassedController) {
      _videoController = widget.controller;
      duration = _videoController!.value.duration;
      _videoController!.addListener(_videoListener);

      // Play after build
      Future.microtask(() {
        _videoController!.play();
        setState(() {
          isPlaying = true;
        });
      });
    }
    // Then check for registered controller in our registry
    else if (_playerManager.hasRegisteredController(widget.videoUrl)) {
      _videoController = _playerManager.getRegisteredController(
        widget.videoUrl,
      );
      duration = _videoController!.value.duration;
      _videoController!.addListener(_videoListener);

      // Restore playback position but don't automatically play
      Future.microtask(() {
        setState(() {
          isPlaying = false;
        });
      });
    }
    // Otherwise initialize a new controller
    else {
      _createdNewController = true;
      _initializeVideoController();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Only initialize Chewie controller after dependencies are available
    // and avoid reinitializing on every dependency change
    if (!_didInitializeDependencies && _videoController != null) {
      _initializeChewieController();
      _didInitializeDependencies = true;
    }
  }

  Future<void> _initializeVideoController() async {
    if (_isInitializing) return;

    setState(() {
      _isInitializing = true;
    });

    try {
      _videoController = VideoPlayerController.networkUrl(
        Uri.parse(widget.videoUrl),
      );
      await _videoController!.initialize();

      // Register this controller for potential reuse
      _playerManager.registerController(widget.videoUrl, _videoController!);

      _videoController!.addListener(_videoListener);
      duration = _videoController!.value.duration;

      // Don't initialize Chewie here, wait for didChangeDependencies
      if (mounted) {
        setState(() {
          isPlaying = true;
          _isInitializing = false;
        });

        // Play once initialized
        _videoController!.play();
      }
    } catch (e) {
      debugPrint('Error initializing video controller: $e');
      if (mounted) {
        setState(() {
          _isInitializing = false;
        });
      }
    }
  }

  void _videoListener() {
    if (mounted && _videoController != null) {
      setState(() {
        isPlaying = _videoController!.value.isPlaying;
        // Calculate progress safely to avoid division by zero
        final totalDuration = _videoController!.value.duration.inSeconds;
        if (totalDuration > 0) {
          progress = _videoController!.value.position.inSeconds / totalDuration;
        } else {
          progress = 0;
        }
      });
    }
  }

  void _initializeChewieController() {
    if (_videoController == null) return;

    // Create Chewie controller with Theme-dependent properties
    _chewieController = ChewieController(
      videoPlayerController: _videoController!,
      autoPlay: true,
      looping: false,
      showControls: true,
      showOptions: false,
      bufferingBuilder: (context) {
        return const Center(
          child: SizedBox(
            height: 100,
            width: 100,
            child: AppLoadingIndicator(),
          ),
        );
      },
      aspectRatio: _videoController!.value.aspectRatio,
      materialProgressColors: ChewieProgressColors(
        playedColor: Theme.of(context).colorScheme.primary,
        handleColor: Theme.of(context).colorScheme.primary,
        backgroundColor: Colors.grey.shade700,
        bufferedColor: Colors.grey.shade500,
      ),
      allowMuting: true,
      allowPlaybackSpeedChanging: true,
      errorBuilder: (context, errorMessage) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, color: Colors.white, size: 30),
              const SizedBox(height: 10),
              Text(
                errorMessage,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        );
      },
    );

    // Set volume according to global mute state
    _chewieController!.setVolume(_muteManager.isMuted ? 0 : 1);

    // Force a rebuild with the new controller
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    if (_chewieController != null) {
      _chewieController!.dispose();
    }

    // Only dispose the controller if we created a new one
    // and it's not in the registry or was passed in
    if (_videoController != null) {
      // Always remove our listener
      _videoController!.removeListener(_videoListener);

      // Only dispose if we created a new controller
      // and it's not been registered for reuse
      if (_createdNewController &&
          !_playerManager.hasRegisteredController(widget.videoUrl)) {
        _videoController!.dispose();
      }

      _videoController = null;
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CupertinoNavigationBar(
        backgroundColor: Colors.black,

        // previousPageTitle: 'Back',
        automaticallyImplyLeading: false,
        trailing: CupertinoButton(
          padding: const EdgeInsets.all(0),
          onPressed: () => Navigator.pop(context),
          child: const Icon(CupertinoIcons.clear, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: _chewieController != null
              ? Chewie(controller: _chewieController!)
              : const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}
