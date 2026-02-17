import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class StatusBarIcons {
  static void setIconsColor(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarBrightness:
            MediaQuery.of(context).platformBrightness == Brightness.dark
            ? Brightness.light
            : Brightness.dark,
        statusBarIconBrightness:
            MediaQuery.of(context).platformBrightness == Brightness.dark
            ? Brightness.dark
            : Brightness.light,
      ),
    );
  }
}
