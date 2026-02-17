import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppSvg extends StatelessWidget {
  const AppSvg({
    required this.assetName, super.key,
    this.color,
    this.dimension,
  });
  final String assetName;
  final Color? color;
  final double? dimension;
  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: dimension ?? 24,
      child: SvgPicture.asset(
        assetName,
        colorFilter: color != null
            ? ColorFilter.mode(color!, BlendMode.srcIn)
            : null,
      ),
    );
  }
}
