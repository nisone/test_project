import 'package:flutter/material.dart';

class AppPlaceholder extends StatelessWidget {
  const AppPlaceholder({
    required this.child,
    super.key,
    this.backgroundColor,
    this.padding,
    this.borderRadius,
    this.shape,
    this.borderColor,
    this.onTap,
  });
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final Widget child;
  final double? borderRadius;
  final BoxShape? shape;
  final Color? borderColor;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(borderRadius ?? 10),
      child: Container(
        height: padding == null ? 40 : null,
        width: padding == null ? 40 : null,
        padding: padding,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor ?? const Color(0x00000000)),
          shape: shape ?? BoxShape.rectangle,
          color: backgroundColor,
          borderRadius: shape != null
              ? null
              : BorderRadius.circular(borderRadius ?? 10),
        ),
        child: child,
      ),
    );
  }
}
