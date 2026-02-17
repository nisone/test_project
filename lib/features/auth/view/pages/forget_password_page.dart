import 'dart:async';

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
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';

@Preview(group: 'Auth', name: 'Forget password page', size: Size(402, 874))
Widget forgetPasswordPagePreview() {
  return const ForgetPasswordPage();
}

@RoutePage()
class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  // Variable
  late final AuthBloc _authBloc;
  final emailController = TextEditingController();

  // Methods
  @override
  void initState() {
    _authBloc = getIt<AuthBloc>();
    super.initState();
  }

  @override
  void dispose() {
    _authBloc.close();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    StatusBarIcons.setIconsColor(context);
    return BlocBuilder<AuthBloc, AuthState>(
      bloc: _authBloc,
      builder: (context, state) {
        return Scaffold(
          appBar: CupertinoNavigationBar(
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            previousPageTitle: context.l10n.backButtonLabel,
            border: Border.all(color: Colors.transparent),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Forgot password text
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: AppText(
                          text: context.l10n.authForgotPasswordTitle,
                          fontWeight: FontWeight.bold,
                          fontSize: 34,
                        ),
                      ),
                    ),
                    // Email
                    Form(
                      autovalidateMode: state.showErrorMessage
                          ? AutovalidateMode.always
                          : AutovalidateMode.disabled,
                      child: _textfieldHelperMethod(
                        context,
                        text: context.l10n.authEmail,
                        hintText: context.l10n.authEmailHint,
                        controller: emailController,
                        onChanged: (email) {
                          _authBloc.add(
                            AuthEvent.setEmail(email),
                          );
                        },
                        validator: (_) {
                          return state.email?.value.fold(
                            (l) => l.maybeMap(
                              orElse: () => '',
                              invalidEmail: (_) => 'invalid email address',
                            ),
                            (r) => null,
                          );
                        },
                      ),
                    ),
                    40.toSizedBoxVertical,
                    AppButton.primaryButton(
                      context: context,
                      isLoading: state.status == CommonStateStatus.loading,
                      onPressed: () {
                        _authBloc.add(
                          AuthEvent.passwordRecovery(
                            email: emailController.text.trim(),
                            onSuccess: () {
                              // Navigate to OTP verification page
                              unawaited(
                                context.pushRoute(
                                  InputCodeRoute(
                                    email: emailController.text.trim(),
                                    isPasswordRecovery: true,
                                  ),
                                ),
                              );
                            },
                            onFailure: (error) {
                              AppSnackBar.showFailureSnackBar(context, error);
                            },
                          ),
                        );
                      },
                      text: context.l10n.authResetPassword,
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
    required TextEditingController controller,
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
          controller: controller,
          hint: hintText,
          validator: validator,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
