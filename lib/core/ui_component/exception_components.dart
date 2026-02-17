import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/r.dart';

class AppErrorWidget extends StatelessWidget {
  final String errorMessage;
  final Function()? onRefresh;
  const AppErrorWidget({
    super.key,
    this.errorMessage =
        'An error occured, please check your\n internet connection',
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          AssetIcons.error,
          width: 100,
          height: 100,
        ),
        Text(
          errorMessage,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: CupertinoColors.systemGrey,
            fontWeight: FontWeight.w600,
          ),
        ),
        5.toSizedBoxVertical,
        Visibility(
          visible: onRefresh != null,
          child: CupertinoButton.tinted(
            sizeStyle: CupertinoButtonSize.small,
            onPressed: onRefresh,
            child: Text('Refresh'),
          ),
        ),
        100.toSizedBoxVertical,
      ],
    );
  }
}

class AppEmptyWidget extends StatelessWidget {
  final String message;
  final String? buttonText;
  final Function()? onButtonPressed;
  final Color? iconColor;
  final String? icon;
  const AppEmptyWidget({
    super.key,
    required this.message,
    this.iconColor,
    this.buttonText,
    this.onButtonPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          icon ?? AssetIcons.imagePlaceholder,
          width: 100,
          height: 100,
          colorFilter: ColorFilter.mode(
            iconColor ?? CupertinoColors.systemBlue,
            BlendMode.srcIn,
          ),
        ),
        Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: CupertinoColors.systemGrey,
            fontWeight: FontWeight.w600,
          ),
        ),
        5.toSizedBoxVertical,
        Visibility(
          visible: onButtonPressed != null,
          child: CupertinoButton.tinted(
            sizeStyle: CupertinoButtonSize.small,
            onPressed: onButtonPressed,
            child: Text(buttonText ?? 'Create'),
          ),
        ),
      ],
    );
  }
}
