import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:naija_impact/core/core.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/services/deep_linking_service.dart';
import 'package:naija_impact/core/services/notification_navigation_service.dart';
import 'package:naija_impact/core/services/stream_chat_service.dart';
import 'package:naija_impact/features/auth/view_model/auth_bloc/auth_bloc.dart';
import 'package:naija_impact/features/auth/view_model/auth_check_bloc/auth_check_bloc.dart';
import 'package:naija_impact/features/foreground_task/bloc/foreground_task_banner_bloc.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  /// Processes any pending notification that was received during cold start
  void _processPendingNotification() {
    final navigationService = getIt<NotificationNavigationService>();
    if (navigationService.hasPendingNotification) {
      final router = getIt<AppRouter>();
      navigationService.processPendingNotification(router);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    log('AppWidget: App lifecycle changed to: $state');

    // Cleanup services when app is detached (terminated)
    if (state == AppLifecycleState.detached) {
      _disposeServices();
    }
  }

  void _disposeServices() {}

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ThemeCubit(),
        ),
        BlocProvider(create: (_) => getIt<AuthBloc>()),
        BlocProvider(
          create: (context) => getIt<AuthCheckBloc>(),
        ),
        BlocProvider(
          create: (context) => getIt<ProfileBloc>(),
        ),
        BlocProvider(
          create: (context) => getIt<ForegroundTaskBannerBloc>(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return MultiBlocListener(
            listeners: [
              BlocListener<AuthCheckBloc, AuthCheckState>(
                listener: (context, state) {
                  state.when(
                    initial: () {},
                    authenticated: (session) async {
                      context.read<ProfileBloc>().add(
                        ProfileEvent.getProfile(
                          session.user.id,
                          onSuccess: (profile) {
                            final router = getIt<AppRouter>();

                            if (profile == null) {
                              unawaited(
                                router.replaceAll([UserDetailRoute()]),
                              );
                              return;
                            }

                            // Set the authProfileNotifier for global access
                            authProfileNotifier.value = profile;

                            // Check if essential profile details are missing
                            final isMissingDetails =
                                profile.email.isEmpty ||
                                profile.fullname.isEmpty ||
                                profile.username.isEmpty ||
                                profile.profession == null ||
                                profile.profession!.isEmpty;

                            if (isMissingDetails) {
                              unawaited(
                                router.replaceAll([UserDetailRoute()]),
                              );
                              return;
                            }

                            // Check if profile image is missing
                            final isMissingProfileImage =
                                profile.profileImageUrl == null ||
                                profile.profileImageUrl!.isEmpty;

                            if (isMissingProfileImage) {
                              unawaited(
                                router.replaceAll([
                                  const ProfilePictureRoute(),
                                ]),
                              );
                              return;
                            }
                            // All profile info is complete, go to home
                            final ext = {
                              'id': profile.id,
                              'username': profile.username,
                              'fullname': profile.fullname,
                              'isVerified': profile.isVerified,
                            };
                            unawaited(
                              getIt<StreamChatService>().syncSelfUserInfo(
                                userId: profile.id,
                                nickname: profile.username,
                                avatarUrl: profile.profileImageUrl,
                                extJson: ext,
                              ),
                            );

                            unawaited(
                              router.replaceAll([
                                HomeRoute(
                                  sessionId: DateTime.now()
                                      .millisecondsSinceEpoch
                                      .toString(),
                                ),
                              ]),
                            );

                            // Process any pending notification/deep link after navigating to home
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              _processPendingNotification();
                              DeepLinkService.processPendingDeepLink();
                            });
                          },
                        ),
                      );
                    },
                    unauthenticated: () {
                      unawaited(
                        getIt<AppRouter>().replaceAll([
                          const OnboardingRoute(),
                        ]),
                      );
                    },
                  );
                },
              ),
            ],
            child: ScreenUtilInit(
              minTextAdapt: true,
              splitScreenMode: true,
              child: MaterialApp.router(
                debugShowCheckedModeBanner: false,
                onGenerateTitle: (context) => context.l10n.appName,
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: themeState.isDarkMode
                    ? ThemeMode.dark
                    : ThemeMode.light,

                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                routerConfig: getIt<AppRouter>().config(),
                builder: EasyLoading.init(
                  builder: (context, child) {
                    final currentTheme = themeState.isDarkMode
                        ? AppTheme.dark
                        : AppTheme.light;

                    final defaultTheme = StreamChatThemeData.fromTheme(
                      currentTheme,
                    );
                    const fontFamily = 'Satoshi';
                    // final colorTheme = defaultTheme.colorTheme;
                    final customTheme = defaultTheme.copyWith(
                      textTheme: defaultTheme.textTheme.copyWith(
                        body: const TextStyle(
                          fontFamily: fontFamily,
                        ),
                        title: const TextStyle(
                          fontFamily: fontFamily,
                        ),
                        headlineBold: const TextStyle(
                          fontFamily: fontFamily,
                        ),
                        headline: const TextStyle(
                          fontFamily: fontFamily,
                        ),
                        bodyBold: const TextStyle(
                          fontFamily: fontFamily,
                        ),
                        footnoteBold: const TextStyle(
                          fontFamily: fontFamily,
                        ),
                        footnote: const TextStyle(
                          fontFamily: fontFamily,
                        ),
                        captionBold: const TextStyle(
                          fontFamily: fontFamily,
                        ),
                      ),
                      messageListViewTheme: defaultTheme.messageListViewTheme
                          .copyWith(
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.surface,
                          ),
                      messageInputTheme: defaultTheme.messageInputTheme
                          .copyWith(
                            shadow: null,
                            inputBackgroundColor: Theme.of(
                              context,
                            ).colorScheme.surfaceContainer,
                            elevation: 0,
                            actionButtonIdleColor: Theme.of(
                              context,
                            ).colorScheme.outline,
                            sendButtonColor: Theme.of(
                              context,
                            ).colorScheme.primary,
                            inputTextStyle: const TextStyle(fontSize: 16),
                            activeBorderGradient: const LinearGradient(
                              colors: [Colors.transparent, Colors.transparent],
                            ),
                            idleBorderGradient: const LinearGradient(
                              colors: [Colors.transparent, Colors.transparent],
                            ),
                            inputDecoration: InputDecoration.collapsed(
                              filled: true,
                              fillColor: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHigh,
                              hintText: 'Write your message here',
                            ),
                          ),
                      channelHeaderTheme: defaultTheme.channelHeaderTheme
                          .copyWith(
                            color: CupertinoTheme.of(
                              context,
                            ).barBackgroundColor,
                          ),
                      ownMessageTheme: defaultTheme.ownMessageTheme.copyWith(
                        messageTextStyle: defaultTheme
                            .ownMessageTheme
                            .messageTextStyle
                            ?.copyWith(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                        messageBackgroundColor: Theme.of(
                          context,
                        ).colorScheme.primary,
                      ),
                      otherMessageTheme: defaultTheme.otherMessageTheme
                          .copyWith(
                            messageTextStyle: defaultTheme
                                .otherMessageTheme
                                .messageTextStyle
                                ?.copyWith(
                                  fontSize: 16,
                                  color: themeState.isDarkMode
                                      ? const Color(0xffF2F2F2)
                                      : const Color(0xff333333),
                                ),
                            messageBackgroundColor: Theme.of(
                              context,
                            ).colorScheme.surfaceContainer,
                            // themeState.isDarkMode
                            //     ? const Color(0xff333333)
                            //     : const Color(0x1F788078),
                          ),
                    );
                    return Theme(
                      data: currentTheme,
                      child: StreamChat(
                        client: getIt<StreamChatClient>(),
                        streamChatThemeData: customTheme,
                        child: child!,
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
