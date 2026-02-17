import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  const AppText({
    required this.text,
    super.key,
    this.fontWeight,
    this.fontSize,
    this.color,
    this.textAlign,
    this.overflow,
    this.letterSpacing,
  });
  final String text;
  final FontWeight? fontWeight;
  final double? fontSize;
  final Color? color;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final double? letterSpacing;

  @override
  Widget build(BuildContext context) {
    return Text(
      overflow: overflow ?? TextOverflow.ellipsis,
      textAlign: textAlign,
      text,
      style: TextStyle(
        // fontFamily: 'Satoshi',
        color: color ?? Theme.of(context).colorScheme.onSurface,
        letterSpacing: letterSpacing ?? 0,
        fontSize: fontSize ?? 14,
        fontWeight: fontWeight,
      ),
    );
  }
}
