import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class AppSnackBar {
  static void showSuccessSnackBar(
    BuildContext context,
    String message, {
    int? showTime,
    VoidCallback? onClose,
  }) {
    Flushbar(
      flushbarPosition: FlushbarPosition.TOP,
      backgroundColor: Color(0xff322F35),
      message: message,
      messageSize: Theme.of(context).textTheme.bodyMedium!.fontSize!,
      messageColor: Colors.white,
      duration: Duration(seconds: showTime ?? 2),
    ).show(context);
    if (onClose != null) {
      Future.delayed(Duration(seconds: showTime ?? 4), onClose);
    }
  }

  static void showFailureSnackBar(
    BuildContext context,
    String message, {
    int? showTime,
    VoidCallback? onClose,
  }) {
    Flushbar(
      flushbarPosition: FlushbarPosition.TOP,
      backgroundColor: Color(0xff322F35),
      message: message,
      messageSize: Theme.of(context).textTheme.bodyMedium!.fontSize!,
      messageColor: Colors.white,
      icon: Icon(
        Icons.info_outline,
        size: 28.0,
        color: Theme.of(context).snackBarTheme.closeIconColor,
      ),
      duration: Duration(seconds: showTime ?? 4),
    ).show(context);
    if (onClose != null) {
      Future.delayed(Duration(seconds: showTime ?? 4), onClose);
    }
  }

  static void showToast(
    BuildContext context,
    String message,
  ) {
    toastification.show(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      context: context, // optional if you use ToastificationWrapper
      title: Text(
        message,
        style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
      ),
      type: ToastificationType.success,
      style: ToastificationStyle.minimal,
      borderSide: BorderSide.none,
      autoCloseDuration: const Duration(seconds: 3),
    );
  }
}
