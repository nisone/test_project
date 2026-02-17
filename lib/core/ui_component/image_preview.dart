import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ImagePreview extends StatefulWidget {
  final String imageUrl;
  const ImagePreview({super.key, required this.imageUrl});

  @override
  State<ImagePreview> createState() => _ImagePreviewState();
}

class _ImagePreviewState extends State<ImagePreview> {
  final TransformationController _transformationController =
      TransformationController();
  TapDownDetails? _doubleTapDetails;

  // Track if we're zoomed in
  bool _isZoomedIn = false;

  @override
  void initState() {
    super.initState();
    _transformationController.addListener(_onTransformationChanged);
  }

  @override
  void dispose() {
    _transformationController.removeListener(_onTransformationChanged);
    _transformationController.dispose();
    super.dispose();
  }

  void _onTransformationChanged() {
    final scale = _transformationController.value.getMaxScaleOnAxis();
    final isZoomed = scale > 1.0;
    if (isZoomed != _isZoomedIn) {
      setState(() {
        _isZoomedIn = isZoomed;
      });
    }
  }

  void _handleDoubleTap() {
    if (_isZoomedIn) {
      // Reset to original size
      setState(() {
        _isZoomedIn = false;
        _transformationController.value = Matrix4.identity();
      });
    } else {
      // Zoom in to double size at tap position
      if (_doubleTapDetails != null) {
        final position = _doubleTapDetails!.localPosition;
        setState(() {
          _isZoomedIn = true;

          // Create a transformation that's zoomed to 2.5x
          final Matrix4 matrix = Matrix4.identity()
            ..translate(-position.dx * 1.5, -position.dy * 1.5)
            ..scale(2.5);

          _transformationController.value = matrix;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: CupertinoNavigationBar(
        backgroundColor: Colors.black,
        automaticallyImplyLeading: false,
        trailing: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.close, size: 25, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: GestureDetector(
          onDoubleTapDown: (details) {
            _doubleTapDetails = details;
          },
          onDoubleTap: _handleDoubleTap,
          child: InteractiveViewer(
            transformationController: _transformationController,
            panEnabled: _isZoomedIn,
            scaleEnabled: true,
            minScale: 0.5,
            maxScale: 4.0,
            boundaryMargin: const EdgeInsets.all(double.infinity),
            child: CachedNetworkImage(
              imageUrl: widget.imageUrl,
              fit: BoxFit.contain,
              width: double.infinity,
              height: double.infinity,
              placeholder: (context, url) => Center(
                child: CircularProgressIndicator(
                  color: Colors.white.withAlpha(204),
                ),
              ),
              errorWidget: (context, url, error) => const Center(
                child: Icon(Icons.error, color: Colors.white, size: 50),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
