import 'package:flutter/material.dart';

class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    super.key,
    this.color,
    this.dimension,
    this.strokeWidth,
    this.text,
  });
  final Color? color;
  final double? strokeWidth;
  final double? dimension;
  final String? text;
  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: dimension,
      child: CircularProgressIndicator(
        // strokeWidth: strokeWidth ?? 2,
        color: color ?? Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
