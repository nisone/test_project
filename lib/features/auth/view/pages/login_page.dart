import 'dart:async';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_svg.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/ui_component/status_bar_icons.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/core/validator/value_failure.dart';
import 'package:naija_impact/features/auth/view_model/auth_bloc/auth_bloc.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';
import 'package:naija_impact/r.dart';

@Preview(group: 'Auth', name: 'Login page', size: Size(402, 874))
Widget loginPagePreview() {
  return const LoginPage();
}

@RoutePage()
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final AuthBloc _authBloc;
  bool _obscurePasswordText = true;

  @override
  void initState() {
    super.initState();
    _authBloc = getIt<AuthBloc>();
  }

  @override
  void dispose() {
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    StatusBarIcons.setIconsColor(context);
    return BlocConsumer<AuthBloc, AuthState>(
      bloc: _authBloc,
      listener: (context, state) {
        if (state.status == CommonStateStatus.failure) {
          AppSnackBar.showFailureSnackBar(context, state.failureMessage);
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    40.toSizedBoxVertical,
                    // Login text
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: AppText(
                          text: context.l10n.authLogIn,
                          fontWeight: FontWeight.bold,
                          fontSize: 34,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),

                    // Textfields
                    Form(
                      autovalidateMode: state.showErrorMessage
                          ? AutovalidateMode.always
                          : AutovalidateMode.disabled,
                      child: Column(
                        children: [
                          _textfieldHelperMethod(
                            context,
                            text: context.l10n.authEmail,
                            hintText: context.l10n.authEmailHint,
                            validator: (_) {
                              return state.email?.value.fold(
                                (l) => l.maybeMap(
                                  orElse: () => '',
                                  invalidEmail: (_) => 'invalid email address',
                                ),
                                (r) => null,
                              );
                            },
                            onChanged: (email) {
                              _authBloc.add(
                                AuthEvent.setEmail(email),
                              );
                            },
                          ),
                          20.toSizedBoxVertical,
                          // Password && forget password
                          _textfieldHelperMethod(
                            context,
                            text: context.l10n.authPassword,
                            hintText: context.l10n.authPasswordHint,
                            obscureText: _obscurePasswordText,
                            suffixWidget: InkWell(
                              onTap: () {
                                setState(() {
                                  _obscurePasswordText = !_obscurePasswordText;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Icon(
                                  _obscurePasswordText
                                      ? CupertinoIcons.eye_slash
                                      : NaijaImpactIcons.eye,
                                  size: 24,
                                  color: Theme.of(context).colorScheme.onSurface
                                      .withValues(alpha: 0.6),
                                ),
                              ),
                            ),
                            onChanged: (password) {
                              _authBloc.add(
                                AuthEvent.setPassword(password),
                              );
                            },
                            validator: (_) {
                              return state.password?.value.fold(
                                (l) => l.maybeMap(
                                  orElse: () => '',
                                  shortPassword: (_) => 'invalid password',
                                ),
                                (r) => null,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        unawaited(
                          context.pushRoute(
                            const ForgetPasswordRoute(),
                          ),
                        );
                      },
                      child: AppText(
                        text: context.l10n.authForgotPassword,
                        fontSize: 13,
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    40.toSizedBoxVertical,

                    // Login Button
                    AppButton.primaryButton(
                      context: context,
                      isLoading: state.status == CommonStateStatus.loading,
                      isDisable: state.status == CommonStateStatus.loading,
                      onPressed: () {
                        _authBloc.add(
                          AuthEvent.signInWithEmail(
                            onSuccess: (id) {
                              context.read<ProfileBloc>().add(
                                ProfileEvent.getProfile(
                                  id,
                                  onSuccess: (p) {
                                    unawaited(
                                      context.router.replaceAll([
                                        HomeRoute(),
                                      ]),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        );
                      },
                      text: context.l10n.authLogIn,
                    ),

                    // Bottom Social Logins
                    BlocBuilder<AuthBloc, AuthState>(
                      builder: (context, socialState) {
                        final isGoogleLoading = socialState.isGoogleSigningIn;
                        final isAppleLoading = socialState.isAppleSigningIn;
                        final isAnyLoading = isGoogleLoading || isAppleLoading;
                        return Column(
                          children: [
                            const SizedBox(height: 16),
                            Center(
                              child: AppText(
                                text: context.l10n.authOr,
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 16),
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
                                          context.read<ProfileBloc>().add(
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
                                    text: context.l10n.authGoogle,
                                    fontSize: 16,
                                    color: theme.colorScheme.onSurface,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            if (Platform.isIOS)
                            // Apple
                            ...[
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
                                            context.read<ProfileBloc>().add(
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
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                    AppText(
                                      text: context.l10n.authApple,
                                      fontSize: 16,
                                      color: theme.colorScheme.onSurface,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                            // Create Account Link
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  text: context.l10n.authNoAccount,
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                                InkWell(
                                  onTap: () => context.replaceRoute(
                                    const SignupRoute(),
                                  ),
                                  child: AppText(
                                    text: context.l10n.authSignUp,
                                    fontSize: 16,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            16.toSizedBoxVertical,
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Textfield helper method
  Widget _textfieldHelperMethod(
    BuildContext context, {
    required String text,
    required String hintText,
    Widget? suffixWidget,
    bool obscureText = false,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return Column(
      spacing: 7,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: AppText(
            text: text,
            fontSize: 13,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        AppTextField(
          hint: hintText,
          obscureText: obscureText,
          validator: validator,
          onChanged: onChanged,
          suffixIcon: suffixWidget,
        ),
      ],
    );
  }
}
