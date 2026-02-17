import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/router/router.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/post/model/post_model.dart';
import 'package:naija_impact/features/profile/model/profile_model.dart';

/// Service responsible for handling deep linking functionality using Branch.io
class DeepLinkService {
  // Branch.io SDK keys
  static const String _keyIsFirstSession = '+is_first_session';
  static const String _keyClickedBranchLink = '+clicked_branch_link';

  // App-specific data keys
  static const String _keyRoute = 'route';
  static const String _keyPostId = 'post_id';
  static const String _keyPostTitle = 'title';
  static const String _keyProfileId = 'profile_id';
  static const String _keyImageUrl = 'image_url';
  static const String _keyDescription = 'description';
  static const String _defaultImageUrl = 'public url of the app logo';

  // Stream controller for deep link events
  static final _deepLinkDataController =
      StreamController<Map<dynamic, dynamic>>.broadcast();

  static StreamSubscription<Map<dynamic, dynamic>>? _subscription;
  static Map<dynamic, dynamic>? _pendingDeepLink;

  // Track the last processed deep link to avoid re-navigation on hot restart
  static String? _lastProcessedLinkId;

  /// Stream of deep link data events
  static Stream<Map<dynamic, dynamic>> get deepLinkDataStream =>
      _deepLinkDataController.stream;

  /// Initialize Branch SDK and setup deep link listeners
  static Future<void> init() async {
    try {
      await FlutterBranchSdk.init(enableLogging: true);

      // if (kDebugMode) {
      //   FlutterBranchSdk.validateSDKIntegration();
      // }

      _setupDeepLinkListener();
      await _handleInitialLink();
    } catch (e) {
      _logError('Branch.io initialization error', e);
    }
  }

  /// Setup listener for deep link sessions
  static void _setupDeepLinkListener() {
    _subscription = FlutterBranchSdk.listSession().listen(
      (data) {
        _logDebug('Branch.io session data: ${json.encode(data)}');
        _logDebug('Current _lastProcessedLinkId: $_lastProcessedLinkId');
        _handleDeepLinkData(data);
        _deepLinkDataController.add(data);
      },
      onError: (error) {
        _logError('Branch.io listSession error', error);
      },
    );
  }

  /// Handle the initial deep link if present
  /// Uses getLatestReferringParams() instead of getFirstReferringParams()
  /// because getFirstReferringParams() persists forever and causes
  /// re-navigation on every app restart.
  static Future<void> _handleInitialLink() async {
    try {
      // Use getLatestReferringParams() - returns the most recent deep link
      // getFirstReferringParams() returns the FIRST ever deep link and persists forever
      final data = await FlutterBranchSdk.getLatestReferringParams();
      if (_isValidDeepLink(data)) {
        // Generate a unique ID for this deep link to avoid re-processing
        final linkId = _generateLinkId(data);
        if (linkId != null && linkId == _lastProcessedLinkId) {
          _logDebug('Deep link already processed, skipping: $linkId');
          return;
        }
        _lastProcessedLinkId = linkId;
        _handleDeepLinkData(data, skipDuplicateCheck: true);
      }
    } catch (e) {
      _logError('Error handling initial link', e);
    }
  }

  /// Generate a unique ID for a deep link based on its content
  static String? _generateLinkId(Map<dynamic, dynamic> data) {
    final route = data[_keyRoute] as String?;
    final postId = data[_keyPostId] as String?;
    final profileId = data[_keyProfileId] as String?;
    if (route == null) return null;
    return '$route:${postId ?? profileId ?? 'unknown'}';
  }

  /// Check if data contains a valid deep link
  static bool _isValidDeepLink(Map<dynamic, dynamic> data) {
    return data.containsKey(_keyClickedBranchLink) &&
        data[_keyClickedBranchLink] == true;
  }

  /// Release resources
  static void dispose() {
    _subscription?.cancel();
    _deepLinkDataController.close();
  }

  /// Process any pending deep link
  static void processPendingDeepLink() {
    if (_pendingDeepLink != null) {
      _logDebug('Processing pending deep link');
      _handleDeepLinkData(_pendingDeepLink!);
      _pendingDeepLink = null;
    }
  }

  /// Check if a string is a valid UUID
  static bool _isValidUUID(String? value) {
    if (value == null) return false;
    final uuidRegex = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
      caseSensitive: false,
    );
    return uuidRegex.hasMatch(value);
  }

  /// Process deep link data and navigate accordingly
  static void _handleDeepLinkData(
    Map<dynamic, dynamic> data, {
    bool skipDuplicateCheck = false,
  }) {
    if (!_isValidDeepLink(data)) return;

    // Check for duplicate deep link (unless already checked by caller)
    if (!skipDuplicateCheck) {
      final linkId = _generateLinkId(data);
      if (linkId != null && linkId == _lastProcessedLinkId) {
        _logDebug(
          'Deep link already processed (from stream), skipping: $linkId',
        );
        return;
      }
      _lastProcessedLinkId = linkId;
    }

    // Check if AppRouter is registered/ready
    if (!getIt.isRegistered<AppRouter>()) {
      _logDebug('AppRouter not ready, queuing deep link');
      _pendingDeepLink = data;
      return;
    }

    final router = getIt<AppRouter>();
    if (!data.containsKey(_keyRoute)) return;

    final route = data[_keyRoute] as String;
    switch (route) {
      case 'post':
        _navigateToPost(router, data);
      case 'profile':
        _navigateToProfile(router, data);
    }
  }

  /// Navigate to post details
  static void _navigateToPost(AppRouter router, Map<dynamic, dynamic> data) {
    if (data.containsKey(_keyPostId)) {
      final postId = data[_keyPostId] as String;

      if (!_isValidUUID(postId)) {
        _logError('Invalid post ID in deep link', postId);
        return;
      }

      unawaited(
        router.pushAll([
          HomeRoute(),
          PostDetailsRoute(postId: postId),
        ]),
      );
    }
  }

  /// Navigate to profile details
  static void _navigateToProfile(AppRouter router, Map<dynamic, dynamic> data) {
    if (data.containsKey(_keyProfileId)) {
      final profileId = data[_keyProfileId] as String;

      if (!_isValidUUID(profileId)) {
        _logError('Invalid profile ID in deep link', profileId);
        return;
      }

      unawaited(
        router.pushAll([
          HomeRoute(),
          ProfileRoute(userNameOrUserId: profileId),
        ]),
      );
    }
  }

  /// Create Branch deep link for a post
  static Future<String?> createPostLink(
    PostModel post, {
    BuildContext? context,
  }) async {
    try {
      final imageUrl = post.medias.isNotEmpty
          ? post.medias.firstOrNull?.mediaUrl
          : null;
      // print('imageUrl::::::::::::$imageUrl');

      final contentMetadata = _createPostMetadata(post);

      final branchUniversalObject = BranchUniversalObject(
        canonicalIdentifier: 'post/${post.id}',
        title: '@${post.username}',
        contentDescription: post.content,
        imageUrl: imageUrl ?? _defaultImageUrl,
        contentMetadata: contentMetadata,
      );

      final result = await _createAndShareLink(
        branchUniversalObject,
        messageText: post.content,
        title: '@${post.username}',
      );

      if (context != null && result != null) {
        if (context.mounted) {
          AppSnackBar.showSuccessSnackBar(context, 'Link copied to clipboard');
        }
      }

      return result ?? 'https://naijaimpact.app/post/${post.id}';
    } catch (e) {
      _logError('Error creating Branch link for post', e);
      if (context != null && context.mounted) {
        AppSnackBar.showFailureSnackBar(context, 'Failed to create link');
      }
      return 'https://naijaimpact.app/post/${post.id}';
    }
  }

  /// Create Branch deep link URL for a post without showing share sheet
  static Future<String?> createPostLinkOnly(PostModel post) async {
    try {
      final imageUrl = post.medias.isNotEmpty
          ? post.medias.firstOrNull?.mediaUrl
          : null;
      final contentMetadata = _createPostMetadata(post);

      final branchUniversalObject = BranchUniversalObject(
        canonicalIdentifier: 'post/${post.id}',
        title: '@${post.username}',
        contentDescription: post.content,
        imageUrl: imageUrl ?? _defaultImageUrl,
        contentMetadata: contentMetadata,
      );

      final result = await _createLinkOnly(
        branchUniversalObject,
        messageText: post.content,
        title: '@${post.username}',
      );

      return result ?? 'https://naijaimpact.app/post/${post.id}';
    } catch (e) {
      _logError('Error creating Branch link for post', e);
      return 'https://naijaimpact.app/post/${post.id}';
    }
  }

  /// Create metadata for post links
  static BranchContentMetaData _createPostMetadata(PostModel post) {
    final metadata = BranchContentMetaData()
      ..addCustomMetadata(_keyRoute, 'post')
      ..addCustomMetadata(_keyPostId, post.id)
      ..addCustomMetadata(_keyPostTitle, "@${post.username}' Buzz");

    final imageUrl = post.medias.isNotEmpty
        ? post.medias.firstOrNull?.mediaUrl
        : null;

    if (imageUrl != null && imageUrl.isNotEmpty) {
      metadata.addCustomMetadata(_keyImageUrl, imageUrl);
    }

    if (post.content.isNotEmpty) {
      metadata.addCustomMetadata(_keyDescription, post.content);
    }

    return metadata;
  }

  /// Create Branch deep link for a profile
  static Future<String?> createProfileLink(
    ProfileModel profile, {
    BuildContext? context,
  }) async {
    try {
      final contentMetadata = _createProfileMetadata(profile);

      final branchUniversalObject = BranchUniversalObject(
        canonicalIdentifier: 'profile/${profile.id}',
        title: "@${profile.username}'s Profile",
        contentDescription:
            profile.bio ?? 'Check out this profile on Naija Impact app',
        imageUrl: profile.profileImageUrl ?? _defaultImageUrl,
        contentMetadata: contentMetadata,
      );

      final result = await _createAndShareLink(
        branchUniversalObject,
        messageText:
            profile.bio ?? 'Check out this profile on Naija Impact app',
        title: "@${profile.username}'s Profile",
      );

      if (context != null && result != null) {
        if (context.mounted) {
          AppSnackBar.showSuccessSnackBar(context, 'Link copied to clipboard');
        }
      }

      return result ?? 'https://naijaimpact.com/profile/${profile.id}';
    } catch (e) {
      _logError('Error creating Branch link for profile', e);
      if (context != null && context.mounted) {
        AppSnackBar.showFailureSnackBar(context, 'Failed to create link');
      }
      return 'https://naijaimpact.com/profile/${profile.id}';
    }
  }

  /// Create Branch deep link URL for a profile without showing share sheet
  static Future<String?> createProfileLinkOnly(ProfileModel profile) async {
    try {
      final contentMetadata = _createProfileMetadata(profile);

      final branchUniversalObject = BranchUniversalObject(
        canonicalIdentifier: 'profile/${profile.id}',
        title: "@${profile.username}'s Profile",
        contentDescription:
            profile.bio ?? 'Check out this profile on Naija Impact app',
        imageUrl: profile.profileImageUrl ?? _defaultImageUrl,
        contentMetadata: contentMetadata,
      );

      final result = await _createLinkOnly(
        branchUniversalObject,
        messageText:
            profile.bio ?? 'Check out this profile on Naija Impact app',
        title: "@${profile.username}'s Profile",
      );

      return result ?? 'https://naijaimpact.com/profile/${profile.id}';
    } catch (e) {
      _logError('Error creating Branch link for profile', e);
      return 'https://naijaimpact.com/profile/${profile.id}';
    }
  }

  /// Create metadata for profile links
  static BranchContentMetaData _createProfileMetadata(ProfileModel profile) {
    final metadata = BranchContentMetaData()
      ..addCustomMetadata(_keyRoute, 'profile')
      ..addCustomMetadata(_keyProfileId, profile.id);

    if (profile.profileImageUrl != null &&
        profile.profileImageUrl!.isNotEmpty) {
      metadata.addCustomMetadata(_keyImageUrl, profile.profileImageUrl!);
    }

    if (profile.bio != null && profile.bio!.isNotEmpty) {
      metadata.addCustomMetadata(_keyDescription, profile.bio!);
    }

    return metadata;
  }

  /// Create Branch deep link for the app
  static Future<String?> createAppShareLink() async {
    try {
      final metadata = BranchContentMetaData()
        ..addCustomMetadata(_keyRoute, 'app')
        ..addCustomMetadata(_keyImageUrl, _defaultImageUrl)
        ..addCustomMetadata(
          _keyDescription,
          'Connect with people in your local community on Naija Impact app',
        );

      final branchUniversalObject = BranchUniversalObject(
        canonicalIdentifier: 'app',
        title: 'Naija Impact App',
        contentDescription:
            'Connect with people in your local community on Naija Impact app',
        imageUrl: _defaultImageUrl,
        contentMetadata: metadata,
      );

      final result = await _createAndShareLink(
        branchUniversalObject,
        messageText: 'Join me on Naija Impact app!',
        title: 'Naija Impact App',
      );

      return result ?? 'https://naijaimpact.com';
    } catch (e) {
      _logError('Error creating Branch link for app', e);
      return 'https://naijaimpact.com';
    }
  }

  /// Create and share a Branch link
  static Future<String?> _createAndShareLink(
    BranchUniversalObject buo, {
    required String messageText,
    required String title,
  }) async {
    _logDebug('Creating share link with image URL: ${buo.imageUrl}');

    // Set up control parameters for proper social media previews
    final Map<String, dynamic> controlParams = {
      // Open Graph parameters
      '\$og_title': title,
      '\$og_description': messageText,
      '\$og_image_url': buo.imageUrl,
      '\$og_image_width': '1200',
      '\$og_image_height': '630',

      // Twitter Card parameters
      '\$twitter_card': 'summary_large_image',
      '\$twitter_title': title,
      '\$twitter_description': messageText,
      '\$twitter_image_url': buo.imageUrl,

      // Force mobile app open when possible
      '\$desktop_url': 'https://naija-impact.app',
      '\$ios_deeplink_path': buo.canonicalIdentifier,
      '\$android_deeplink_path': buo.canonicalIdentifier,
      // Add Android URI scheme
      '\$android_uri_scheme': 'com.naijaimpact.app',
      // Add Android package name
      '\$android_package_name': 'com.naijaimpact.app',
      // Add Android app link
      '\$android_app_link': 'https://naijaimpact.app.link',
    };

    final linkProperties = BranchLinkProperties(
      channel: 'facebook',
      feature: 'sharing',
      // Add tags for better social sharing
      tags: ['naija-impact', 'social', 'community'],
      // Set up Open Graph properties for proper previews
      stage: 'production',
    );

    // Add control parameters
    controlParams.forEach((key, value) {
      linkProperties.addControlParam(key, value.toString());
    });

    // Create the Branch Universal Object with proper image handling
    final updatedBuo = BranchUniversalObject(
      canonicalIdentifier: buo.canonicalIdentifier,
      title: buo.title,
      contentDescription: buo.contentDescription,
      imageUrl: buo.imageUrl,
      contentMetadata: buo.contentMetadata,
    );

    try {
      final shortUrlResponse = await FlutterBranchSdk.getShortUrl(
        buo: updatedBuo,
        linkProperties: linkProperties,
      );

      if (!shortUrlResponse.success) {
        _logError('Failed to create short URL', shortUrlResponse.errorMessage);
        return null;
      }

      _logDebug('Created Branch link: ${shortUrlResponse.result}');
      _logDebug('Link preview parameters: ${json.encode(controlParams)}');

      // Show share sheet with proper parameters for Android
      final shareResponse = await FlutterBranchSdk.showShareSheet(
        buo: updatedBuo,
        linkProperties: linkProperties,
        messageText: messageText,
        androidMessageTitle: title,
        androidSharingTitle: title,
      );

      if (!shareResponse.success) {
        _logError('Failed to show share sheet', shareResponse.errorMessage);
      }

      // Track the share event
      if (shareResponse.success) {
        final contentType = buo.canonicalIdentifier.split('/').first;
        final contentId = buo.canonicalIdentifier.split('/').last;
        trackContentShare(contentType: contentType, contentId: contentId);
      }

      return shortUrlResponse.success
          ? shortUrlResponse.result as String?
          : null;
    } catch (e) {
      _logError('Error in createAndShareLink', e);
      return null;
    }
  }

  /// Create a Branch link without showing the share sheet
  static Future<String?> _createLinkOnly(
    BranchUniversalObject buo, {
    required String messageText,
    required String title,
  }) async {
    _logDebug('Creating link only with image URL: ${buo.imageUrl}');

    // Set up control parameters for proper social media previews
    final Map<String, dynamic> controlParams = {
      '\$og_title': title,
      '\$og_description': messageText,
      '\$og_image_url': buo.imageUrl,
      '\$og_image_width': '1200',
      '\$og_image_height': '630',
      '\$twitter_card': 'summary_large_image',
      '\$twitter_title': title,
      '\$twitter_description': messageText,
      '\$twitter_image_url': buo.imageUrl,
      '\$desktop_url': 'https://naijaimpact.com',
      '\$ios_deeplink_path': buo.canonicalIdentifier,
      '\$android_deeplink_path': buo.canonicalIdentifier,
      '\$android_uri_scheme': 'com.naijaimpact.app',
      '\$android_package_name': 'com.naijaimpact.app',
      '\$android_app_link': 'https://naijaimpact.app.link',
    };

    final linkProperties = BranchLinkProperties(
      channel: 'chat',
      feature: 'sharing',
      tags: ['naijaimpact', 'social', 'community'],
      stage: 'production',
    );

    // Add control parameters
    controlParams.forEach((key, value) {
      linkProperties.addControlParam(key, value.toString());
    });

    try {
      final shortUrlResponse = await FlutterBranchSdk.getShortUrl(
        buo: buo,
        linkProperties: linkProperties,
      );

      if (!shortUrlResponse.success) {
        _logError('Failed to create short URL', shortUrlResponse.errorMessage);
        return null;
      }

      _logDebug('Created Branch link: ${shortUrlResponse.result}');
      return shortUrlResponse.result as String?;
    } catch (e) {
      _logError('Error in createLinkOnly', e);
      return null;
    }
  }

  /// Track content share event
  static void trackContentShare({
    required String contentType,
    required String contentId,
  }) {
    try {
      final event = BranchEvent.customEvent('SHARE');
      final branchUniversalObject = BranchUniversalObject(
        canonicalIdentifier: 'content/$contentId',
      );

      FlutterBranchSdk.trackContent(
        buo: [branchUniversalObject],
        branchEvent: event,
      );
    } catch (e) {
      _logError('Error tracking Branch share event', e);
    }
  }

  /// Log debug messages in debug mode
  static void _logDebug(String message) {
    if (kDebugMode) {
      print(message);
    }
  }

  /// Log error messages in debug mode
  static void _logError(String message, dynamic error) {
    if (kDebugMode) {
      print('$message: $error');
    }
  }
}
