import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:url_launcher/url_launcher.dart';

/// Utility class for formatting text with clickable mentions, hashtags, and URLs
class TextFormatter {
  TextFormatter._();

  /// Builds formatted text with clickable mentions (@username), hashtags (#tag), and URLs
  ///
  /// [text] - The text to format
  /// [onMentionTap] - Callback when a mention is tapped, receives username without @
  /// [onHashtagTap] - Callback when a hashtag is tapped, receives tag without #
  /// [textStyle] - Base text style, defaults to theme's body text style
  /// [mentionColor] - Color for mentions, defaults to primary color
  /// [hashtagColor] - Color for hashtags, defaults to blue
  /// [urlColor] - Color for URLs, defaults to blue
  /// [maxLines] - Maximum number of lines to display
  /// [overflow] - How to handle text overflow
  static Widget buildFormattedText(
    BuildContext context,
    String text, {
    void Function(String username)? onMentionTap,
    void Function(String hashtag)? onHashtagTap,
    TextStyle? textStyle,
    Color? mentionColor,
    Color? hashtagColor,
    Color? urlColor,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    final theme = Theme.of(context);
    final defaultTextStyle =
        textStyle ??
        TextStyle(
          fontSize: 16,
          fontFamily: 'Satoshi',
          // fontWeight: FontWeight.w400,
          color: theme.colorScheme.onSurface,
        );

    final spans = _parseText(
      context,
      text,
      defaultTextStyle: defaultTextStyle,
      mentionColor: mentionColor ?? theme.primaryColor,
      hashtagColor: hashtagColor ?? CupertinoColors.activeBlue,
      urlColor: urlColor ?? CupertinoColors.activeBlue,
      onMentionTap: onMentionTap,
      onHashtagTap: onHashtagTap,
    );

    return RichText(
      text: TextSpan(children: spans),
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.clip,
    );
  }

  /// Parses text and returns a list of TextSpans with formatted mentions, hashtags, and URLs
  static List<TextSpan> _parseText(
    BuildContext context,
    String text, {
    required TextStyle defaultTextStyle,
    required Color mentionColor,
    required Color hashtagColor,
    required Color urlColor,
    void Function(String)? onMentionTap,
    void Function(String)? onHashtagTap,
  }) {
    final spans = <TextSpan>[];
    final regex = RegExp(
      r'(@\w+)|'
      r'(#\w+)|'
      r'((https?:\/\/)?(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*))',
      caseSensitive: false,
    );

    int lastMatchEnd = 0;

    for (final match in regex.allMatches(text)) {
      // Add normal text before the match
      if (match.start > lastMatchEnd) {
        spans.add(
          TextSpan(
            text: text.substring(lastMatchEnd, match.start),
            style: defaultTextStyle,
          ),
        );
      }

      final matchText = match.group(0)!;

      if (matchText.startsWith('@')) {
        spans.add(
          _buildMentionSpan(
            matchText,
            mentionColor,
            defaultTextStyle,
            onMentionTap,
          ),
        );
      } else if (matchText.startsWith('#')) {
        spans.add(
          _buildHashtagSpan(
            matchText,
            hashtagColor,
            defaultTextStyle,
            onHashtagTap,
          ),
        );
      } else {
        spans.add(
          _buildUrlSpan(
            context,
            matchText,
            urlColor,
            defaultTextStyle,
          ),
        );
      }

      lastMatchEnd = match.end;
    }

    // Add remaining text
    if (lastMatchEnd < text.length) {
      spans.add(
        TextSpan(
          text: text.substring(lastMatchEnd),
          style: defaultTextStyle,
        ),
      );
    }

    return spans;
  }

  /// Builds a TextSpan for a mention (@username)
  static TextSpan _buildMentionSpan(
    String matchText,
    Color color,
    TextStyle baseStyle,
    void Function(String)? onTap,
  ) {
    return TextSpan(
      text: matchText,
      style: baseStyle.copyWith(
        color: color,
        fontWeight: FontWeight.w600,
      ),
      recognizer: TapGestureRecognizer()
        ..onTap = () {
          final username = matchText.substring(1);
          onTap?.call(username);
        },
    );
  }

  /// Builds a TextSpan for a hashtag (#tag)
  static TextSpan _buildHashtagSpan(
    String matchText,
    Color color,
    TextStyle baseStyle,
    void Function(String)? onTap,
  ) {
    return TextSpan(
      text: matchText,
      style: baseStyle.copyWith(
        color: color,
        fontWeight: FontWeight.w600,
      ),
      recognizer: TapGestureRecognizer()
        ..onTap = () {
          final tag = matchText.substring(1);
          onTap?.call(tag);
        },
    );
  }

  /// Builds a TextSpan for a URL
  static TextSpan _buildUrlSpan(
    BuildContext context,
    String matchText,
    Color color,
    TextStyle baseStyle,
  ) {
    return TextSpan(
      text: matchText,
      style: baseStyle.copyWith(
        color: color,
        decoration: TextDecoration.underline,
      ),
      recognizer: TapGestureRecognizer()
        ..onTap = () async {
          await _handleUrlTap(context, matchText);
        },
    );
  }

  /// Handles URL tap with validation and confirmation
  static Future<void> _handleUrlTap(
    BuildContext context,
    String matchText,
  ) async {
    var url = matchText.trim();

    // Add scheme if missing
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'https://$url';
    }

    try {
      // Parse and validate URL
      final uri = Uri.parse(url);

      // Validate URL structure
      if (uri.scheme != 'http' && uri.scheme != 'https') {
        _showInvalidUrlMessage(context, 'Invalid URL scheme');
        return;
      }

      if (uri.host.isEmpty) {
        _showInvalidUrlMessage(context, 'Invalid URL format');
        return;
      }

      // Validate domain has valid TLD
      if (!_isValidDomain(uri.host)) {
        _showInvalidUrlMessage(context, 'Invalid domain');
        return;
      }

      // Check if URL can be launched
      if (await canLaunchUrl(uri)) {
        // Show confirmation dialog before opening link
        final shouldOpen = await _showLinkConfirmationDialog(context, url);
        if (shouldOpen == true) {
          await launchUrl(
            uri,
            mode: LaunchMode.externalApplication,
          );
        }
      } else {
        _showInvalidUrlMessage(context, 'Cannot open this URL');
      }
    } catch (e) {
      _showInvalidUrlMessage(context, 'Invalid URL');
    }
  }

  /// Validates if a domain has a valid TLD
  static bool _isValidDomain(String host) {
    // Remove www. prefix if present
    final domain = host.toLowerCase().replaceFirst(RegExp(r'^www\.'), '');

    // Must have at least one dot
    if (!domain.contains('.')) {
      return false;
    }

    // Get the TLD (everything after the last dot)
    final parts = domain.split('.');
    if (parts.length < 2) {
      return false;
    }

    final tld = parts.last;

    // TLD must be at least 2 characters
    if (tld.length < 2) {
      return false;
    }

    // Common valid TLDs
    const validTlds = {
      // Generic TLDs
      'com', 'org', 'net', 'edu', 'gov', 'mil', 'int',
      'info', 'biz', 'name', 'pro', 'museum', 'coop', 'aero',
      'xxx', 'idv', 'tel', 'asia', 'mobi', 'cat', 'jobs',
      'travel', 'post', 'app', 'dev', 'web', 'blog', 'cloud',
      'online', 'site', 'tech', 'store', 'shop', 'live',
      // Country code TLDs (common ones)
      'us', 'uk', 'ca', 'au', 'de', 'fr', 'it', 'es', 'nl',
      'be', 'ch', 'at', 'dk', 'se', 'no', 'fi', 'pl', 'cz',
      'ru', 'cn', 'jp', 'kr', 'in', 'br', 'mx', 'ar', 'za',
      'ng', 'ke', 'eg', 'il', 'sa', 'ae', 'tr', 'pk', 'bd',
      'th', 'vn', 'id', 'ph', 'my', 'sg', 'nz', 'ie', 'pt',
      // New gTLDs
      'io', 'co', 'tv', 'me', 'cc', 'ws', 'ai', 'ly', 'gl',
    };

    // Check if TLD is in the valid list or follows pattern for 2-letter country codes
    return validTlds.contains(tld) ||
        (tld.length == 2 && RegExp(r'^[a-z]{2}$').hasMatch(tld));
  }

  /// Shows an error message for invalid URLs
  static void _showInvalidUrlMessage(BuildContext context, String message) {
    AppSnackBar.showFailureSnackBar(context, message);
  }

  /// Shows a confirmation dialog before opening a link
  static Future<bool?> _showLinkConfirmationDialog(
    BuildContext context,
    String url,
  ) async {
    return showCupertinoDialog<bool>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Open Link'),
        content: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            'Do you want to open this link in your browser?\n\n$url',
            style: const TextStyle(fontSize: 13),
          ),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Open'),
          ),
        ],
      ),
    );
  }
}
