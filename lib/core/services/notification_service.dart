import 'dart:convert';
import 'dart:developer';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/router/router.dart';
import 'package:naija_impact/core/services/notification_navigation_service.dart';
import 'package:naija_impact/features/notification/model/notification_model.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotificationService {
  static NotificationService? _instance;
  static NotificationService get instance =>
      _instance ??= NotificationService._internal();

  NotificationService._internal();

  /// Initialize OneSignal with app configuration
  Future<void> initialize() async {
    try {
      OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
      OneSignal.initialize(dotenv.get('ONESIGNAL_APP_ID'));

      // Set up subscription observer
      _setupSubscriptionObserver();

      _setupNotificationClickListener();

      log('NotificationService: OneSignal initialized successfully');
    } catch (e) {
      log('NotificationService: Failed to initialize OneSignal: $e');
      rethrow;
    }
  }

  /// Setup notification click listener for debugging and monitoring
  void _setupNotificationClickListener() {
    final NotificationNavigationService navigationService =
        getIt<NotificationNavigationService>();
    final AppRouter router = getIt<AppRouter>();
    OneSignal.Notifications.addClickListener(
      (event) {
        log("🔥🔥 OneSignal Notifications.addClickListener FIRED!");
        final rawData = event.notification.additionalData;

        if (rawData == null) return;

        // Deep convert to Map<String, dynamic>
        final data = jsonDecode(jsonEncode(rawData)) as Map<String, dynamic>;

        final deepLink = data['deep_link'] as String?;
        if (deepLink != null) {
          // handleDeepLink(deepLink);
        }

        try {
          final notification = NotificationModel.fromJson(data);

          navigationService.queueAndNavigate(
            router, // Pass the router instance
            notification,
          );
        } catch (e, stack) {
          log('🔥🔥 NAVIGATION_EXCEPTION: ', error: e, stackTrace: stack);
        }
      },
    );
  }

  /// Request notification permission from user
  Future<bool> requestPermission() async {
    try {
      return await OneSignal.Notifications.requestPermission(true);
    } catch (e) {
      log('NotificationService: Failed to request permission: $e');
      return false;
    }
  }

  /// Login user with Supabase ID as external ID
  Future<void> loginUser() async {
    try {
      final String? supabaseUserId =
          Supabase.instance.client.auth.currentUser?.id;

      if (supabaseUserId != null) {
        OneSignal.login(supabaseUserId);
        log(
          'NotificationService: User logged in with External ID: $supabaseUserId',
        );
      } else {
        log('NotificationService: No user to login');
      }
    } catch (e) {
      log('NotificationService: Failed to login user: $e');
    }
  }

  /// Logout current user
  Future<void> logoutUser() async {
    try {
      OneSignal.logout();
      log('NotificationService: User logged out from OneSignal');
    } catch (e) {
      log('NotificationService: Failed to logout user: $e');
    }
  }

  /// Setup subscription observer for debugging and monitoring
  void _setupSubscriptionObserver() {
    OneSignal.User.pushSubscription.addObserver((state) {
      log('NotificationService: Push Subscription Changed:');
      log('  ID: ${state.current.id}');
      log('  Token: ${state.current.token}');
      log('  Opted In: ${state.current.optedIn}');
    });
  }

  /// Handle user authentication state changes
  Future<void> handleAuthStateChange(AuthChangeEvent event) async {
    switch (event) {
      case AuthChangeEvent.signedIn:
        await loginUser();
        break;
      case AuthChangeEvent.signedOut:
        await logoutUser();
        break;
      default:
        break;
    }
  }
}
