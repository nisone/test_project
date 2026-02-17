import 'dart:async';
import 'dart:collection';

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
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/ui_component/status_bar_icons.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/core/validator/value_failure.dart';
import 'package:naija_impact/features/auth/view_model/auth_bloc/auth_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';

@Preview(group: 'Auth', name: 'Signup page', size: Size(402, 874))
Widget signupPagePreview() {
  return const SignupPage();
}

@RoutePage()
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Variable
  late final AuthBloc _authBloc;
  bool obscurePasswordText = true;
  ValueNotifier<String> passwordValue = ValueNotifier<String>('');
  // Methods
  @override
  void initState() {
    super.initState();
    _authBloc = getIt<AuthBloc>();
  }

  @override
  void dispose() {
    _authBloc.close();
    passwordValue.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    StatusBarIcons.setIconsColor(context);
    return BlocConsumer<AuthBloc, AuthState>(
      bloc: _authBloc,
      listener: (BuildContext context, AuthState state) {
        if (state.status == CommonStateStatus.success) {
          unawaited(
            context.router.push(
              InputCodeRoute(email: state.email!.getOrCrash()),
            ),
          );
        } else if (state.status == CommonStateStatus.failure) {
          AppSnackBar.showFailureSnackBar(
            context,
            state.failureMessage,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          // Body
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Signup text
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 50),
                      child: Center(
                        child: AppText(
                          text: context.l10n.authSignUp,
                          fontWeight: FontWeight.bold,
                          fontSize: 34,
                        ),
                      ),
                    ),

                    // Textfields
                    Form(
                      autovalidateMode: state.showErrorMessage
                          ? AutovalidateMode.always
                          : AutovalidateMode.disabled,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 32,
                        children: <Widget>[
                          // Email
                          _textfieldHelperMethod(
                            context,
                            text: context.l10n.authEmail,
                            hintText: context.l10n.authEmailHint,
                            onChanged: (email) {
                              _authBloc.add(
                                AuthEvent.setEmail(email),
                              );
                            },
                            validator: (_) {
                              return state.email?.value.fold(
                                (l) => l.maybeMap(
                                  orElse: () => '',
                                  invalidEmail: (_) => 'invalid email',
                                ),
                                (r) => null,
                              );
                            },
                          ),

                          // Password
                          _textfieldHelperMethod(
                            context,
                            obscureText: obscurePasswordText,
                            suffixWidget: InkWell(
                              onTap: () {
                                setState(() {
                                  obscurePasswordText = !obscurePasswordText;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Icon(
                                  obscurePasswordText
                                      ? CupertinoIcons.eye_slash
                                      : NaijaImpactIcons.eye,
                                  size: 24,
                                  color: Theme.of(context).colorScheme.onSurface
                                      .withValues(alpha: 0.6),
                                ),
                              ),
                            ),
                            text: context.l10n.authPassword,
                            hintText: context.l10n.authPasswordHint,
                            onChanged: (password) {
                              passwordValue.value = password;
                              _authBloc.add(
                                AuthEvent.setSignupPassword(password),
                              );
                            },
                            validator: (_) {
                              return state.signupPassword?.value.fold(
                                (l) => l.maybeMap(
                                  orElse: () => '',
                                  shortPassword: (_) => 'Password too short',
                                  passwordMissingUppercase: (_) =>
                                      'Missing uppercase letter',
                                  passwordMissingLowercase: (_) =>
                                      'Missing lowercase letter',
                                  passwordMissingNumber: (_) =>
                                      'Missing number',
                                  passwordMissingSpecialChar: (_) =>
                                      'Missing special character',
                                ),
                                (r) => null,
                              );
                            },
                          ),

                          AppButton.primaryButton(
                            context: context,
                            isLoading:
                                state.status == CommonStateStatus.loading,
                            // isDisable:
                            //     state.status == CommonStateStatus.loading ||
                            //     (state.signupPassword?.isValid() != true) ||
                            //     (state.email?.isValid() != true),
                            onPressed: () {
                              _authBloc.add(
                                const AuthEvent.signUpWithEmail(),
                              );
                            },
                            text: context.l10n.authSignUp,
                          ),
                        ],
                      ),
                    ),
                    45.toSizedBoxVertical,
                    ValueListenableBuilder(
                      valueListenable: passwordValue,
                      builder: (context, value, child) {
                        return Column(
                          spacing: 18,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _passwordRequirementHelperMethod(
                              context.l10n.authPasswordMinEightChars,
                              isCompleted: value.length >= 8,
                            ),
                            _passwordRequirementHelperMethod(
                              context.l10n.authPasswordOneNumber,
                              isCompleted: value.contains(
                                RegExp(r'\d'),
                              ),
                            ),
                            _passwordRequirementHelperMethod(
                              context.l10n.authPasswordOneUppercase,
                              isCompleted: value.contains(
                                RegExp('[A-Z]'),
                              ),
                            ),
                            _passwordRequirementHelperMethod(
                              context.l10n.authPasswordOneSpecial,
                              isCompleted: value.contains(
                                RegExp('[^a-zA-Z0-9]'),
                              ),
                            ),
                            _passwordRequirementHelperMethod(
                              context.l10n.authPasswordOneLowercase,
                              isCompleted: value.contains(
                                RegExp('[a-z]'),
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
          ),
        );
      },
    );
  }

  // Password requirement helper method
  Row _passwordRequirementHelperMethod(
    String text, {
    bool isCompleted = false,
  }) {
    return Row(
      spacing: 12,
      children: [
        Icon(
          CupertinoIcons.checkmark_alt_circle,
          size: 20,
          color: isCompleted
              ? Theme.of(context).primaryColor
              : const Color(0xffBDBDBD),
        ),
        AppText(
          text: text,
          fontSize: 16,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ],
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
