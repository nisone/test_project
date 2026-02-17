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
import 'package:naija_impact/features/auth/view_model/auth_bloc/auth_bloc.dart';
import 'package:naija_impact/features/auth/view_model/auth_check_bloc/auth_check_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';

@Preview(group: 'Auth', name: 'New password page', size: Size(402, 874))
Widget newPasswordPagePreview() {
  return const NewPasswordPage();
}

@RoutePage()
class NewPasswordPage extends StatefulWidget {
  const NewPasswordPage({super.key});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  // Variable
  late final AuthBloc _authBloc;
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  bool _hasMatch = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Methods
  @override
  void initState() {
    super.initState();
    _authBloc = getIt<AuthBloc>();
  }

  @override
  void dispose() {
    _authBloc.close();
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          // Appbar
          appBar: CupertinoNavigationBar(
            backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
            previousPageTitle: context.l10n.backButtonLabel,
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
                          text: context.l10n.authNewPassword,
                          fontWeight: FontWeight.bold,
                          fontSize: 34,
                        ),
                      ),
                    ),
                    // Password fields
                    Form(
                      autovalidateMode: state.showErrorMessage
                          ? AutovalidateMode.always
                          : AutovalidateMode.disabled,
                      child: Column(
                        spacing: 32,
                        children: [
                          _textfieldHelperMethod(
                            context,
                            controller: password,
                            obscureText: _obscurePassword,
                            suffixWidget: InkWell(
                              onTap: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Icon(
                                  _obscurePassword
                                      ? CupertinoIcons.eye_slash
                                      : NaijaImpactIcons.eye,
                                  size: 24,
                                  color: Theme.of(context).colorScheme.onSurface
                                      .withValues(alpha: 0.6),
                                ),
                              ),
                            ),
                            text: context.l10n.authNewPasswordLabel,
                            hintText: context.l10n.authPasswordHintMinChars,
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 7,
                            children: [
                              _textfieldHelperMethod(
                                context,
                                text: context.l10n.authConfirmPassword,
                                hintText: context.l10n.authPasswordHintMinChars,
                                controller: confirmPassword,
                                obscureText: _obscureConfirmPassword,
                                suffixWidget: InkWell(
                                  onTap: () {
                                    setState(() {
                                      _obscureConfirmPassword =
                                          !_obscureConfirmPassword;
                                    });
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: Icon(
                                      _obscureConfirmPassword
                                          ? CupertinoIcons.eye_slash
                                          : NaijaImpactIcons.eye,
                                      size: 24,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withValues(alpha: 0.6),
                                    ),
                                  ),
                                ),
                              ),
                              if (confirmPassword.text.isNotEmpty)
                                ValueListenableBuilder(
                                  valueListenable: confirmPassword,
                                  builder: (context, value, child) {
                                    _hasMatch = value.text == password.text;
                                    return Padding(
                                      padding: const EdgeInsets.only(left: 16),
                                      child: AppText(
                                        text: _hasMatch
                                            ? context.l10n.authPasswordsMatch
                                            : context
                                                  .l10n
                                                  .authPasswordsDoNotMatch,
                                        fontSize: 12,
                                        color: _hasMatch
                                            ? Theme.of(
                                                context,
                                              ).colorScheme.primary
                                            : Theme.of(
                                                context,
                                              ).colorScheme.error,
                                      ),
                                    );
                                  },
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    40.toSizedBoxVertical,
                    AppButton.primaryButton(
                      context: context,
                      isLoading: state.status == CommonStateStatus.loading,
                      onPressed: () {
                        _authBloc.add(
                          AuthEvent.updatePassword(
                            newPassword: password.text.trim(),
                            confirmPassword: confirmPassword.text.trim(),
                            onSuccess: () {
                              AppSnackBar.showSuccessSnackBar(
                                context,
                                'Password updated successfully',
                                onClose: () {
                                  context.read<AuthCheckBloc>().add(
                                    const AuthCheckEvent.signedOut(),
                                  );
                                },
                              );
                            },
                            onFailure: (error) {
                              // Show error message
                              AppSnackBar.showFailureSnackBar(context, error);
                            },
                          ),
                        );
                      },
                      text: context.l10n.authConfirm,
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
          controller: controller,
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
