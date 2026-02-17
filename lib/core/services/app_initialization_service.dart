import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:intl/intl.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/router/router.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/services/deep_linking_service.dart';
import 'package:naija_impact/core/services/foreground_task/forground_task_service.dart';
import 'package:naija_impact/core/services/notification_service.dart';
import 'package:naija_impact/core/services/stream_chat_service.dart';
import 'package:naija_impact/core/services/supabase_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Service responsible for coordinating all app initialization
class AppInitializationService {
  AppInitializationService._internal();
  static AppInitializationService? _instance;
  static AppInitializationService get instance =>
      _instance ??= AppInitializationService._internal();
  StreamSubscription<AuthState>? _authSubscription;

  /// Initialize all app services and configurations
  Future<void> initialize() async {
    try {
      log('AppInitializationService: Starting app initialization...');

      // Core Flutter setup
      await _setupFlutterBindings();
      await _setupEasyLoading();

      // Environment and configuration
      await _setupEnvironment();
      _setupAppConfiguration();

      // External services (must be before DI so clients are available)
      await _setupSupabase();

      // Dependency injection (after external services are initialized)
      await _setupDependencyInjection();

      // Foreground task service (after DI so service is available)
      _setupForegroundTaskService();

      // Localization
      await _setupLocalization();

      await _setUpDeepLink();

      await _setupNotifications();

      // Setup auth state change listener, which is UI-specific
      _authSubscription = Supabase.instance.client.auth.onAuthStateChange
          .listen((event) async {
            await _handleAuthStateChange(event);
          });

      // Check if user is already signed in and login to Stream Chat
      await _checkExistingSession();

      log(
        'AppInitializationService: App initialization completed successfully',
      );
    } catch (e, _) {
      log('AppInitializationService: Failed to initialize app: $e');
      rethrow;
    }
  }

  Future<void> _setUpDeepLink() async {
    await DeepLinkService.init();
  }

  /// Setup Flutter bindings and system preferences
  Future<void> _setupFlutterBindings() async {
    WidgetsFlutterBinding.ensureInitialized();
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: kIsWeb
          ? HydratedStorageDirectory.web
          : HydratedStorageDirectory(
              (await getApplicationDocumentsDirectory()).path,
            ),
    );
  }

  /// Load environment variables
  Future<void> _setupEnvironment() async {
    try {
      // Try to load flavor-specific environment file first
      const envFile = kDebugMode ? '.env.development' : '.env';
      await dotenv.load(fileName: envFile);
      log('AppInitializationService: Loaded environment from $envFile');
    } on Exception {
      try {
        // Fallback to default .env file
        await dotenv.load();
        log(
          'AppInitializationService: Loaded environment from .env (fallback)',
        );
      } on Exception {
        log(
          'AppInitializationService: No environment file found, '
          'using default configuration',
        );
      }
    }
  }

  /// Setup app configuration
  void _setupAppConfiguration() {}

  /// Configure dependency injection
  Future<void> _setupDependencyInjection() async {
    configureDependencies();
    await getIt.allReady();
  }

  /// Initialize Supabase client and auth listeners
  Future<void> _setupSupabase({
    bool enableAuthListeners = true,
  }) async {
    await SupabaseService.instance.initialize();

    // Setup auth state change listener
    if (enableAuthListeners) {
      SupabaseService.instance.client.auth.onAuthStateChange.listen((
        event,
      ) async {
        await _handleAuthStateChange(event);
      });
    }
  }

  /// Setup foreground task service for background operations
  void _setupForegroundTaskService() {
    getIt<ForegroundTaskService>().init();
    log('AppInitializationService: Foreground task service initialized');
  }

  /// Setup app localization
  Future<void> _setupLocalization() async {
    Intl.withLocale('en_US', () => Intl.defaultLocale = 'en_US');
  }

  /// Setup notification service
  Future<void> _setupNotifications() async {
    await NotificationService.instance.initialize();

    // Request permission for notifications
    await NotificationService.instance.requestPermission();
  }

  /// Initialize deep linking service
  // Future<void> _setupDeepLinking() async {
  //   await DeepLinkService.init();
  // }

  /// Check for existing session and login to Stream Chat if needed
  Future<void> _checkExistingSession() async {
    try {
      log('AppInitializationService: Checking for existing session');

      final session = Supabase.instance.client.auth.currentSession;
      if (session != null) {
        log(
          'AppInitializationService: Found existing session for user: ${session.user.id}',
        );

        final userId = session.user.id;

        // Login to OneSignal with existing session
        try {
          await NotificationService.instance.loginUser();
          log(
            'AppInitializationService: ✅ OneSignal logged in with existing session',
          );
        } catch (e) {
          log('AppInitializationService: ❌ Error logging in to OneSignal: $e');
          if (!kDebugMode) {
            // await SentryService.instance.captureException(e);
          }
        }

        // Login to Stream Chat with existing session
        try {
          await getIt<StreamChatService>().loginWithDynamicToken(
            userId: userId,
          );
          log(
            'AppInitializationService: ✅ Stream Chat logged in with existing session',
          );
        } catch (e) {
          log(
            'AppInitializationService: ❌ Error logging in to Stream Chat: $e',
          );
          if (!kDebugMode) {
            // await SentryService.instance.captureException(e);
          }
        }
      } else {
        log(
          'AppInitializationService: No existing session - user not signed in',
        );
      }
    } catch (e, stackTrace) {
      log('AppInitializationService: ❌ Error checking existing session: $e');
      // await SentryService.instance.captureException(e, stackTrace: stackTrace);
    }
  }

  Future<void> _handleAuthStateChange(AuthState event) async {
    try {
      if (event.event == AuthChangeEvent.signedIn) {
        sessionNotifier.value = event.session;

        // Login to Stream Chat with dynamic token
        final userId = event.session?.user.id;
        if (userId != null) {
          try {
            await getIt<StreamChatService>().loginWithDynamicToken(
              userId: userId,
            );

            log('AppInitializationService: ✅ Logged in to Stream Chat');

            // Sync self user info to Stream for better conversation listing
            final profile = authProfileNotifier.value;
            if (profile != null) {
              final ext = {
                'id': profile.id,
                'userName': profile.username,
                'fullName': profile.fullname,
                'isVerified': profile.isVerified,
              };
              await getIt<StreamChatService>().syncSelfUserInfo(
                userId: userId,
                nickname: profile.username ?? profile.fullname ?? 'user',
                avatarUrl: profile.profileImageUrl,
                extJson: ext,
              );
            }
          } catch (e) {
            log(
              'AppInitializationService: ❌ Error logging in to Stream Chat: $e',
            );
            if (!kDebugMode) {
              // await SentryService.instance.captureException(e);
            }
          }
        }
      } else if (event.event == AuthChangeEvent.signedOut) {
        sessionNotifier.value = null;

        // Logout from Stream Chat
        try {
          await getIt<StreamChatService>().logout();
        } catch (e) {
          log(
            'AppInitializationService: Error logging out from Stream Chat: $e',
          );
        }

        // Navigate to sign in
        getIt<AppRouter>().replaceAll([
          const SignupInitRoute(),
        ], updateExistingRoutes: false);

        debugPrint('User signed out: ${sessionNotifier.value}');
      }

      // Handle notification service auth changes
      await NotificationService.instance.handleAuthStateChange(event.event);
    } on Exception catch (e, _) {
      log('AppInitializationService: Error handling auth state change: $e');
    }
  }

  Future<void> _setupEasyLoading() async {
    EasyLoading.instance
      ..displayDuration = const Duration(milliseconds: 2000)
      ..indicatorType = EasyLoadingIndicatorType.ring
      ..loadingStyle = EasyLoadingStyle.custom
      ..radius = 12.0
      ..progressColor = Colors.white
      ..backgroundColor = Colors.black.withValues(alpha: 0.8)
      ..indicatorColor = Colors.white
      ..textColor = Colors.white
      ..maskColor = Colors.black.withValues(alpha: 0.3)
      ..userInteractions = false
      ..dismissOnTap = false;
  }
}
