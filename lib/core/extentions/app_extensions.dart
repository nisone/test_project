import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;

extension SpacingExtension on num {
  SizedBox get toVert => SizedBox(
    height: toDouble(),
  );
  SizedBox get toHort => SizedBox(
    width: toDouble(),
  );
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }

  String toTitleCase() {
    return this
        .split(' ')
        .map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1).toLowerCase();
        })
        .join(' ');
  }
}

extension TextExtension on Text {
  Text toAppText() {
    return Text(data!, style: const TextStyle(fontWeight: FontWeight.w700));
  }

  Text toTitleText(
    BuildContext context, {
    Color? color,
  }) {
    return Text(
      data!,
      style: Theme.of(context).textTheme.titleLarge!.copyWith(
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }

  Text toTitleMediumText(BuildContext context, {Color? color}) {
    return Text(
      data!,
      style: Theme.of(context).textTheme.titleMedium!.copyWith(
        fontWeight: FontWeight.w500,
        color: color,
      ),
    );
  }

  Text toLabelText(BuildContext context, {Color? color, bool? isBold}) {
    return Text(
      data!,
      style: Theme.of(context).textTheme.labelLarge!.copyWith(
        fontWeight: isBold == true ? FontWeight.bold : null,
        color: color,
      ),
    );
  }

  Text toHeadText(BuildContext context) {
    return Text(
      data!,
      style: Theme.of(
        context,
      ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Text toBodyText(BuildContext context) {
    return Text(
      data!,
      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
        color: Theme.of(context).colorScheme.onBackground.withOpacity(.7),
      ),
    );
  }

  Text toBodyMediumText(BuildContext context, {Color? color}) {
    return Text(
      data!,
      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
        color:
            color ?? Theme.of(context).colorScheme.onBackground.withOpacity(.7),
      ),
    );
  }
}

extension SizedBoxExtension on SizedBox {
  SizedBox toAppSizedBox() {
    return SizedBox(
      height: height,
      width: width,
    );
  }
}

extension ListWidgetExtension on List<Widget> {
  Column toColumn({
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.start,
    MainAxisSize mainAxisSize = MainAxisSize.min,
  }) => Column(
    mainAxisSize: mainAxisSize,
    mainAxisAlignment: mainAxisAlignment,
    crossAxisAlignment: crossAxisAlignment,
    children: this,
  );

  Row toRow({
    MainAxisSize mainAxisSize = MainAxisSize.max,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
    CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.start,
  }) => Row(
    mainAxisSize: mainAxisSize,
    mainAxisAlignment: mainAxisAlignment,
    crossAxisAlignment: crossAxisAlignment,
    children: this,
  );

  Wrap toWrap() => Wrap(
    textDirection: TextDirection.rtl,
    runAlignment: WrapAlignment.end,
    crossAxisAlignment: WrapCrossAlignment.end,
    alignment: WrapAlignment.end,
    children: this,
  );
}

extension ScreenUtilExtension on num {
  num get toSp => ScreenUtil().setSp(this);

  num get toWidth => ScreenUtil().setWidth(this);

  num get toHeight => ScreenUtil().setHeight(this);

  num get toHorizontal => ScreenUtil().setWidth(this);

  num get toVertical => ScreenUtil().setHeight(this);

  SizedBox get toSizedBox => SizedBox(
    height: h,
    width: w,
  );

  SizedBox get toSizedBoxVertical => SizedBox(height: h);

  SizedBox get toSizedBoxHorizontal => SizedBox(
    width: w,
  );

  Widget toContainer({required num height, required num width, Color? color}) =>
      Container(
        color: color,
        width: width.w,
        height: height.h,
      );
}

extension DateTimeExtension on DateTime {
  String timeAgo({int maxUnit = 1}) {
    // Ensure we compare in local time context
    final localDate = toLocal();
    var difference = DateTime.now().difference(localDate);

    // Heuristic fix: If the date appears to be in the future (negative difference),
    // it might be due to timezone parsing mismatches.
    if (difference.isNegative) {
      // Case 1: The date was saved as UTC but the values were actually Local Time.
      // (e.g. User in UTC+1 creates post at 13:22 Local. Server saves 13:22+00:00.
      // Parsed as 13:22 UTC = 14:22 Local. Now is 13:38 Local. Diff = -44 mins.)
      // We try interpreting the components as Local Time.
      final asLocal = DateTime(
        year,
        month,
        day,
        hour,
        minute,
        second,
        millisecond,
        microsecond,
      );
      final asLocalDiff = DateTime.now().difference(asLocal);

      if (!asLocalDiff.isNegative) {
        difference = asLocalDiff;
      } else {
        // Case 2: The date was parsed as Local but meant to be UTC (common with simple strings without Z).
        // (e.g. 10:00 UTC meant. Parsed as 10:00 Local. User in UTC-5. 10:00 Local = 15:00 UTC. Future.)
        final utcDate = DateTime.utc(
          year,
          month,
          day,
          hour,
          minute,
          second,
          millisecond,
          microsecond,
        );
        final utcDifference = DateTime.now().difference(utcDate);
        if (!utcDifference.isNegative) {
          difference = utcDifference;
        }
      }
    }

    if (difference.isNegative) return 'now';

    final Map<String, int> thresholds = {
      'y': 31536000, // 365 days
      'mo': 2592000, // 30 days
      'w': 604800, // 7 days
      'd': 86400,
      'h': 3600,
      'm': 60,
      's': 1,
    };

    String result = '';
    int count = 0;
    int remainingSeconds = difference.inSeconds;

    for (var entry in thresholds.entries) {
      final int threshold = entry.value;
      final int value = remainingSeconds ~/ threshold;

      if (value > 0) {
        if (count == 0 && entry.key == 'y') {
          return intl.DateFormat.yMMMd().format(this);
        }

        result += '${result.isNotEmpty ? ' ' : ''}$value${entry.key}';
        count++;

        if (count >= maxUnit) break;

        remainingSeconds %= threshold;
      }
    }

    return result.isEmpty ? 'now' : result;
  }

  String timeAgoFull({int maxUnit = 1}) {
    final Duration difference = DateTime.now().difference(this);

    if (difference.isNegative) {
      return intl.DateFormat.yMMMd().format(this);
    }

    const units = [
      {'name': 'year', 'seconds': 31536000},
      {'name': 'month', 'seconds': 2592000},
      {'name': 'week', 'seconds': 604800},
      {'name': 'day', 'seconds': 86400},
      {'name': 'hour', 'seconds': 3600},
      {'name': 'minute', 'seconds': 60},
      {'name': 'second', 'seconds': 1},
    ];

    var remainingDifference = difference.inSeconds;
    final parts = <String>[];

    for (var unit in units) {
      final name = unit['name'] as String;
      final seconds = unit['seconds'] as int;
      final value = remainingDifference ~/ seconds;

      if (value > 0) {
        if (parts.isEmpty && name == 'year') {
          return intl.DateFormat.yMMMd().format(this);
        }

        parts.add('$value $name${value > 1 ? 's' : ''} ago');

        if (parts.length >= maxUnit) {
          break;
        }

        remainingDifference %= seconds;
      }
    }

    if (parts.isEmpty) {
      return 'now';
    }

    return parts.join(' ');
  }
}

// extension MessageStatusHelpers on MessageStatus {
//   bool get isSent => this == MessageStatus.sent;
//   bool get isSending => this == MessageStatus.sending;
//   bool get isFailed => this == MessageStatus.failed;
// }

extension IntExtension on int {
  String toCompactString() {
    return intl.NumberFormat.compact().format(this);
  }
}

extension NairaFormatter on num {
  String get toNaira {
    return intl.NumberFormat.currency(
      locale: 'en_NG',
      symbol: '₦',
      decimalDigits: 0, // Set to 2 if you want kobo (e.g., ₦3,000,000.00)
    ).format(this);
  }
}

extension NigeriaPhoneFormatter on String {
  /// Formats a string into the Nigerian international format: +234XXXXXXXXXX
  String get nigeriaFormattedNumber {
    if (isEmpty) return this;

    // 1. Sanitize: Remove everything except digits and the '+' sign
    final digits = replaceAll(RegExp(r'[^\d]'), '');

    // 2. Handle 11 digits (e.g., 0706...)
    if (digits.length == 11 && digits.startsWith('0')) {
      return '+234${digits.substring(1)}';
    }

    // 3. Handle 10 digits (e.g., 706...)
    // This is the fix for your specific issue!
    if (digits.length == 10) {
      return '+234$digits';
    }

    // 4. Handle 13 digits starting with 234 (e.g., 234706...)
    if (digits.length == 13 && digits.startsWith('234')) {
      return '+$digits';
    }

    if (digits.length == 13) {
      return '+234${digits.substring(3)}';
    }

    // 5. If it's already +234, just return it
    if (startsWith('+234') && digits.length == 13) {
      return this;
    }

    // If it doesn't match known patterns, return as is or handle as error
    return this;
  }
}
