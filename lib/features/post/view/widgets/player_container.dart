import 'dart:io';

import 'package:flutter/material.dart';
import 'package:naija_impact/core/ui_component/local_file_video_player_widget.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';

class PlayerContainer extends StatelessWidget {
  const PlayerContainer({required this.file, super.key});

  final File file;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 78,
      height: 78,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: const BoxDecoration(),
      child: Stack(
        children: [
          VideoPlayerWidget(
            videoUrl: file.path,
            autoPlay: false,
            isMuted: true,
            isAsset: true,
          ),
          Positioned(
            top: 4,
            right: 4,
            child: Icon(
              NaijaImpactIcons.videoRecorder,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
