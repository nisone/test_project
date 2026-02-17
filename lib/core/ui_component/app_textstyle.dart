import 'package:flutter/widgets.dart';

class AppTextstyle {
  static TextStyle regular({
    Color? color,
    FontWeight? fontWeight,
    double? fontSize,
  }) => TextStyle(
    letterSpacing: -.04,
    fontFamily: 'SF-Pro-Rounded',
    fontWeight: fontWeight,
    fontSize: fontSize,
    color: color,
  );
}
