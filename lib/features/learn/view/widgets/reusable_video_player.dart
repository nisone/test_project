import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:video_player/video_player.dart';

class ReusableVideoPlayer extends StatefulWidget {
  final String videoUrl;
  final String? placeholderUrl;
  final bool autoPlay;
  final bool looping;

  const ReusableVideoPlayer({
    Key? key,
    required this.videoUrl,
    this.placeholderUrl,
    this.autoPlay = false,
    this.looping = false,
  }) : super(key: key);

  @override
  State<ReusableVideoPlayer> createState() => _ReusableVideoPlayerState();
}

class _ReusableVideoPlayerState extends State<ReusableVideoPlayer> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    initializePlayer();
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  Future<void> initializePlayer() async {
    setState(() {
      _isLoading = true;
    });

    _videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoUrl),
    );

    try {
      await _videoPlayerController.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController,
        aspectRatio: 16 / 9,
        autoPlay: widget.autoPlay,
        looping: widget.looping,
        // Setting allowFullScreen to true enables double-tap to enter fullscreen
        allowFullScreen: true,
        // Setting allowPlaybackSpeedChanging to false to match image simplicity
        allowPlaybackSpeedChanging: false,

        // We use custom controls to match the exact layout in your image.
        customControls: const _CustomVideoControls(),

        placeholder: widget.placeholderUrl != null
            ? CachedNetworkImage(
                imageUrl: widget.placeholderUrl!,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              )
            : null,
      );
    } catch (e) {
      debugPrint("Error initializing video player: $e");
      // Handle errors here (e.g., show an error icon)
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // 16:9 Aspect Ratio container
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: ColoredBox(
        color: Colors.black,
        child: _isLoading || _chewieController == null
            ? (widget.placeholderUrl != null
                  // Show placeholder while loading if available
                  ? CachedNetworkImage(
                      imageUrl: widget.placeholderUrl!,
                      fit: BoxFit.cover,
                      // Show spinner on top of placeholder
                    )
                  // Otherwise just show spinner
                  : const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ))
            // Show the actual video player
            : Chewie(controller: _chewieController!),
      ),
    );
  }
}

// ==========================================
// CUSTOM CONTROLS to match the image exactly
// ==========================================

class _CustomVideoControls extends StatefulWidget {
  const _CustomVideoControls({Key? key}) : super(key: key);

  @override
  State<_CustomVideoControls> createState() => _CustomVideoControlsState();
}

class _CustomVideoControlsState extends State<_CustomVideoControls> {
  ChewieController? _chewieController;
  VideoPlayerController? _videoController;
  bool _isVisible = true;
  Timer? _hideTimer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Access controllers provided by Chewie
    _chewieController = ChewieController.of(context);
    _videoController = _chewieController!.videoPlayerController;
    _videoController!.addListener(_listener);
    _startHideTimer();
  }

  @override
  void dispose() {
    _videoController?.removeListener(_listener);
    _hideTimer?.cancel();
    super.dispose();
  }

  void _listener() {
    if (mounted) setState(() {});
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _videoController!.value.isPlaying) {
        setState(() {
          _isVisible = false;
        });
      }
    });
  }

  void _toggleControlsVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
    if (_isVisible) _startHideTimer();
  }

  String _formatDuration(Duration position) {
    final ms = position.inMilliseconds;
    int seconds = ms ~/ 1000;
    final int hours = seconds ~/ 3600;
    seconds = seconds % 3600;
    final int minutes = seconds ~/ 60;
    seconds = seconds % 60;

    final hoursString = hours >= 1
        ? '${NumberFormat('00').format(hours)}:'
        : '';
    final minutesString = '${NumberFormat('00').format(minutes)}:';
    final secondsString = NumberFormat('00').format(seconds);

    final formattedTime = '$hoursString$minutesString$secondsString';

    // Ensure at least M:SS format like the image (0:02)
    if (formattedTime.length == 4 && formattedTime.startsWith('0')) {
      return formattedTime.substring(1);
    }
    return formattedTime;
  }

  @override
  Widget build(BuildContext context) {
    if (_videoController == null || !_videoController!.value.isInitialized) {
      return const SizedBox.shrink();
    }

    final currentPosition = _videoController!.value.position;
    final totalDuration = _videoController!.value.duration;
    final isPlaying = _videoController!.value.isPlaying;
    final isMuted = _videoController!.value.volume == 0;

    return GestureDetector(
      onTap: _toggleControlsVisibility,
      // Double tap to toggle fullscreen (Chewie feature)
      onDoubleTap: () {
        _chewieController!.toggleFullScreen();
      },
      behavior: HitTestBehavior.opaque,
      child: Stack(
        children: [
          // Dark overlay when controls are visible
          if (_isVisible) Container(color: Colors.black26),

          // Center Play/Pause Button (Optional, but common)
          if (_isVisible)
            Center(
              child: IconButton(
                iconSize: 50,
                color: Colors.white,
                icon: Icon(
                  isPlaying
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_filled,
                ),
                onPressed: () {
                  _chewieController!.togglePause();
                  _startHideTimer();
                },
              ),
            ),

          // Bottom Controls Bar
          Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedOpacity(
              opacity: _isVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: Container(
                height: 50,
                // Gradient background for better visibility
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black54],
                  ),
                ),
                child: Row(
                  children: [
                    // 1. Play/Pause Button
                    IconButton(
                      color: Colors.white,
                      icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                      onPressed: () {
                        _chewieController!.togglePause();
                        _startHideTimer();
                      },
                    ),

                    // 2. Progress Bar (Slider)
                    Expanded(
                      child: VideoProgressIndicator(
                        _videoController!,
                        allowScrubbing: true,
                        colors: VideoProgressColors(
                          playedColor: Colors.white,
                          bufferedColor: Colors.white24,
                          backgroundColor: Colors.grey.shade700,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 20.0,
                        ),
                      ),
                    ),

                    // 3. Time Text (e.g., 0:02 / 0:16)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        "${_formatDuration(currentPosition)} / ${_formatDuration(totalDuration)}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),

                    // 4. Mute/Unmute Button
                    IconButton(
                      color: Colors.white,
                      icon: Icon(isMuted ? Icons.volume_off : Icons.volume_up),
                      onPressed: () {
                        unawaited(
                          _chewieController!.setVolume(isMuted ? 0.0 : 1.0),
                        );
                        _startHideTimer();
                      },
                    ),
                    // The image in the prompt does NOT have a fullscreen button here.
                    // Fullscreen is accessed via double-tap on the video area.
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
