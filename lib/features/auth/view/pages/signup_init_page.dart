import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_svg.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/status_bar_icons.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/auth/view_model/auth_bloc/auth_bloc.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';
import 'package:naija_impact/r.dart';

@Preview(group: 'Auth', name: 'Signup init page', size: Size(402, 874))
Widget signupInitPagePreview() {
  return const SignupInitPage();
}

@RoutePage()
class SignupInitPage extends StatefulWidget {
  const SignupInitPage({super.key});

  @override
  State<SignupInitPage> createState() => _SignupInitPageState();
}

class _SignupInitPageState extends State<SignupInitPage> {
  late final AuthBloc _authBloc;
  late final ProfileBloc _profileBloc;

  @override
  void initState() {
    super.initState();
    _authBloc = getIt<AuthBloc>();
    _profileBloc = getIt<ProfileBloc>();
  }

  @override
  void dispose() {
    _authBloc.close();
    _profileBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    StatusBarIcons.setIconsColor(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      48.toSizedBoxVertical,

                      // Signup header text
                      Padding(
                        padding: const EdgeInsets.only(top: 32, bottom: 100),
                        child: Center(
                          child: Text(
                            context.l10n.authSignUp,
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ),
                      // Signup buttons
                      BlocBuilder<AuthBloc, AuthState>(
                        bloc: _authBloc,
                        builder: (context, state) {
                          final isGoogleLoading = state.isGoogleSigningIn;
                          final isAppleLoading = state.isAppleSigningIn;
                          final isAnyLoading =
                              isGoogleLoading || isAppleLoading;

                          return Column(
                            spacing: 20,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Google
                              AppButton.outlinedButton(
                                context: context,
                                isDisable: isAnyLoading,
                                isLoading: isGoogleLoading,
                                onPressed: () {
                                  _authBloc.add(
                                    AuthEvent.signInWithGoogle(
                                      (s) {
                                        if (s != null) {
                                          final isNewUser =
                                              s['is_new_user'] as bool;
                                          final id = s['id'] as String;
                                          final fullName =
                                              s['fullname'] as String?;
                                          final email = s['email'] as String?;
                                          if (isNewUser) {
                                            context.router.push(
                                              UserDetailRoute(
                                                fullName: fullName,
                                                email: email,
                                              ),
                                            );
                                          } else {
                                            _profileBloc.add(
                                              ProfileEvent.getProfile(
                                                id,
                                                onSuccess: (p) {
                                                  context.router.replaceAll([
                                                    HomeRoute(),
                                                  ]);
                                                },
                                              ),
                                            );
                                          }
                                        }
                                      },
                                      (f) {
                                        AppSnackBar.showFailureSnackBar(
                                          context,
                                          f,
                                        );
                                      },
                                    ),
                                  );
                                },
                                widget: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  spacing: 7,
                                  children: [
                                    const AppSvg(assetName: AssetIcons.google),
                                    AppText(
                                      text: context.l10n.authSignUpWithGoogle,
                                      fontSize: 16,
                                      color: theme.colorScheme.onSurface,
                                    ),
                                  ],
                                ),
                              ),
                              // Apple
                              if (Platform.isIOS)
                                AppButton.outlinedButton(
                                  context: context,
                                  isDisable: isAnyLoading,
                                  isLoading: isAppleLoading,
                                  onPressed: () {
                                    _authBloc.add(
                                      AuthEvent.signInWithApple(
                                        (s) {
                                          if (s != null) {
                                            final isNewUser =
                                                s['is_new_user'] as bool;
                                            final id = s['id'] as String;
                                            final fullName =
                                                s['fullname'] as String?;
                                            final email = s['email'] as String?;
                                            if (isNewUser) {
                                              context.router.push(
                                                UserDetailRoute(
                                                  fullName: fullName,
                                                  email: email,
                                                ),
                                              );
                                            } else {
                                              _profileBloc.add(
                                                ProfileEvent.getProfile(
                                                  id,
                                                  onSuccess: (p) {
                                                    context.router.replaceAll([
                                                      HomeRoute(),
                                                    ]);
                                                  },
                                                ),
                                              );
                                            }
                                          }
                                        },
                                        (f) {
                                          AppSnackBar.showFailureSnackBar(
                                            context,
                                            f,
                                          );
                                        },
                                      ),
                                    );
                                  },
                                  widget: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    spacing: 7,
                                    children: [
                                      Icon(
                                        NaijaImpactIcons.apple,
                                        size: 24,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                      AppText(
                                        text: context.l10n.authSignUpWithApple,
                                        fontSize: 16,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                    ],
                                  ),
                                ),
                              // Email
                              AppButton.outlinedButton(
                                context: context,
                                onPressed: () =>
                                    context.pushRoute(const SignupRoute()),
                                widget: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  spacing: 7,
                                  children: [
                                    Icon(
                                      CupertinoIcons.mail,
                                      size: 24,
                                      color: theme.colorScheme.onSurface,
                                    ),
                                    AppText(
                                      text: context.l10n.authSignUpWithEmail,
                                      fontSize: 16,
                                      color: theme.colorScheme.onSurface,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              // Bottom texts
              Column(
                spacing: 16,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: context.l10n.authTermsAgreement,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                        TextSpan(
                          recognizer: TapGestureRecognizer()..onTap = () {},
                          text: context.l10n.authTerms,
                          style: TextStyle(
                            fontSize: 16,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: context.l10n.authHaveAccount,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xff828282),
                          ),
                        ),
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () =>
                                context.pushRoute(const LoginRoute()),
                          text: context.l10n.authLogIn,
                          style: TextStyle(
                            fontSize: 16,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  16.toSizedBoxVertical,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
