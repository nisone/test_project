import 'package:flutter/material.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';

class AppButton {
  // Outline button
  static OutlinedButton outlinedButton({
    bool? isLoading,
    bool? isDisable,
    required BuildContext context,
    String? text,
    Size? size,
    Widget? widget,
    VoidCallback? onPressed,
    Color? side,
    EdgeInsetsGeometry? padding,
    Color? backgroundColor,
    Color? foregroundColor,
    double? borderRadius,
    OutlinedBorder? shape,
    Color? overlayColor,
  }) {
    return OutlinedButton(
      onPressed:
          (isLoading != null && isLoading) || (isDisable != null && isDisable)
          ? () {}
          : onPressed,
      style: OutlinedButton.styleFrom(
        // overlayColor: overlayColor,
        // alignment: Alignment.center,
        // visualDensity: VisualDensity.compact,
        // disabledBackgroundColor: const Color(0xFFe2e2e3),
        // disabledForegroundColor: const Color(0x3C3C434D),
        fixedSize: padding == null
            ? (size ?? const Size(double.maxFinite, 50))
            : null,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: Size.zero,
        backgroundColor:
            backgroundColor ??
            Theme.of(context).colorScheme.surfaceContainerHigh,
        // foregroundColor:
        //     foregroundColor ??
        //     Theme.of(context).colorScheme.surfaceContainerHighest,
        padding: padding ?? EdgeInsets.zero,
        side: BorderSide(color: side ?? Colors.transparent),
        shape:
            shape ??
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 12),
            ),
        elevation: 0,
      ),
      child: Center(
        child: isLoading ?? false
            ? const SizedBox(
                width: 25,
                height: 25,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                ),
              )
            : (widget ??
                  Text(
                    text ?? '',
                    style: TextStyle(
                      color:
                          foregroundColor ??
                          Theme.of(context).colorScheme.onSurface,
                    ),
                  )),
      ),
    );
  }

  static FilledButton primaryButton({
    bool? isLoading,
    bool? isDisable,
    required BuildContext context,
    String? text,
    Size? size,
    Widget? widget,
    VoidCallback? onPressed,
    Color? side,
    EdgeInsetsGeometry? padding,
    Color? backgroundColor,
    Color? foregroundColor,
    double? borderRadius,
    OutlinedBorder? shape,
    Color? overlayColor,
  }) {
    return FilledButton(
      onPressed:
          (isLoading != null && isLoading) || (isDisable != null && isDisable)
          ? null
          : onPressed,
      style: FilledButton.styleFrom(
        fixedSize: padding == null
            ? (size ?? const Size(double.maxFinite, 50))
            : null,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: Size.zero,
        disabledBackgroundColor: Theme.of(
          context,
        ).colorScheme.surfaceContainerHigh,
        disabledForegroundColor: Theme.of(context).colorScheme.onSurfaceVariant,
        backgroundColor:
            backgroundColor ?? Theme.of(context).colorScheme.primary,
        foregroundColor:
            foregroundColor ?? Theme.of(context).colorScheme.onPrimary,
        padding: padding ?? EdgeInsets.zero,
        shape:
            shape ??
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 12),
            ),
        elevation: 0,
      ),
      child: isLoading ?? false
          ? const SizedBox(
              width: 25,
              height: 25,
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            )
          : (widget ??
                Text(
                  text ?? '',
                  // style: TextStyle(
                  //   color: Theme.of(context).colorScheme.onSurface,
                  // ),
                )),
    );
  }

  // Back button
  static Widget back({required BuildContext context, bool disable = false}) =>
      Navigator.canPop(context)
      ? Center(
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              elevation: 0,
              padding: EdgeInsets.zero,
              backgroundColor: const Color(0xfff3f4f6),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              alignment: Alignment.center,
              visualDensity: VisualDensity.comfortable,
              minimumSize: Size.zero,
              side: const BorderSide(color: Color(0x00000000)),
              fixedSize: const Size.square(40),
              shape: const CircleBorder(),
            ),
            onPressed: disable ? null : () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back,
              color: Color(0xFF374151),
              size: 20,
            ),
          ),
        )
      : const SizedBox.shrink();
}
