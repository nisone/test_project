import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:naija_impact/r.dart';

@Preview(group: 'Auth', name: 'User detail page', size: Size(402, 874))
Widget userDetailPagePreview() {
  return const UserDetailPage();
}

@RoutePage()
class UserDetailPage extends StatefulWidget {
  const UserDetailPage({
    super.key,
    this.fullName,
    this.email,
  });

  final String? fullName;
  final String? email;

  @override
  State<UserDetailPage> createState() => _UserDetailPageState();
}

class _UserDetailPageState extends State<UserDetailPage> {
  // Variable
  late final AuthBloc _authBloc;
  bool isValidUsername = false;
  final emailController = TextEditingController();
  final fullnameController = TextEditingController();
  final professionController = TextEditingController();
  final usernameController = TextEditingController();
  // bool _isTyping = false;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _authBloc = getIt<AuthBloc>();
    if (widget.email != null) {
      emailController.text = widget.email!;
      _authBloc.add(
        AuthEvent.setEmail(widget.email!),
      );
    }
    if (widget.fullName != null) {
      fullnameController.text = widget.fullName!;
      _authBloc.add(
        AuthEvent.setFullname(widget.fullName!),
      );
    }
  }

  // Methods
  void _onUsernameChanged(String value) {
    // Cancel previous timer
    _debounceTimer?.cancel();

    // Immediately invalidate if length is less than 6
    if (value.length < 6) {
      setState(() {
        isValidUsername = false;
      });
      _authBloc.add(AuthEvent.setUsername(value));
      return;
    }

    // Debounce the username check
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      if (value.isNotEmpty && value.length >= 6) {
        _authBloc
          ..add(AuthEvent.setUsername(value))
          ..add(
            AuthEvent.verifyUsername(
              value,
              onSuccess: (isValid) {
                setState(() {
                  isValidUsername = isValid;
                });
              },
              onFailure: (failure) {
                setState(() {
                  isValidUsername = false;
                });
              },
            ),
          );
      }
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    emailController.dispose();
    fullnameController.dispose();
    professionController.dispose();
    usernameController.dispose();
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
            context.replaceRoute(const ProfilePictureRoute()),
          );
        } else if (state.status == CommonStateStatus.failure) {
          AppSnackBar.showFailureSnackBar(
            context,
            state.failureMessage,
          );
        }
      },
      builder: (BuildContext context, AuthState state) {
        final isLoading = state.status == CommonStateStatus.loading;
        return Scaffold(
          // Body
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        48.toSizedBoxVertical,

                        // Signup text
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Center(
                            child: AppText(
                              text: context.l10n.authUserDetails,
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
                            children: [
                              // Email
                              _textfieldHelperMethod(
                                text: context.l10n.authEmail,
                                hintText: context.l10n.authEmailHint,
                                controller: emailController,
                                readOnly: true,
                                onChanged: (email) {
                                  _authBloc.add(
                                    AuthEvent.setEmail(email),
                                  );
                                },
                                validator: (_) {
                                  return state.email?.value.fold(
                                    (l) => l.maybeMap(
                                      orElse: () => '',
                                      invalidEmail: (_) =>
                                          'invalid email address',
                                    ),
                                    (r) => null,
                                  );
                                },
                              ),
                              // Fullname
                              _textfieldHelperMethod(
                                maxLength: 20,
                                controller: fullnameController,
                                text: context.l10n.authFullName,
                                hintText: context.l10n.authFullNameHint,
                                onChanged: (fullname) {
                                  _authBloc.add(
                                    AuthEvent.setFullname(fullname),
                                  );
                                },
                                validator: (_) {
                                  return state.fullname?.value.fold(
                                    (l) => l.maybeMap(
                                      orElse: () => '',
                                      invalidFullName: (_) =>
                                          'invalid Fullname',
                                    ),
                                    (r) => null,
                                  );
                                },
                              ),

                              // Profession
                              _textfieldHelperMethod(
                                maxLength: 30,
                                controller: professionController,
                                text: context.l10n.authProfession,
                                hintText: context.l10n.authProfessionHint,
                                onChanged: (profession) {
                                  _authBloc.add(
                                    AuthEvent.setProfession(profession),
                                  );
                                },
                                validator: (_) {
                                  return state.profession?.value.fold(
                                    (l) => l.maybeMap(
                                      orElse: () => '',
                                      invalidProfession: (_) =>
                                          'invalid Profession',
                                    ),
                                    (r) => null,
                                  );
                                },
                              ),

                              // Username
                              _textfieldHelperMethod(
                                inputFormatters: [
                                  FilteringTextInputFormatter.deny(
                                    RegExp(r'[\s@]'),
                                  ),
                                ],
                                onChanged: _onUsernameChanged,
                                maxLength: 20,
                                controller: usernameController,
                                // prefixText: _isTyping ? '@' : null,
                                prefixIcon: AssetIcons.alt,
                                suffixIcon: _buildUsernameStatusIcon(state),
                                isSuffixIconLoading: state.isUserNameChecking,
                                text: context.l10n.authChooseUsername,
                                hintText: 'username',
                                validator: (_) {
                                  return state.userName?.value.fold(
                                    (l) => l.maybeMap(
                                      orElse: () => '',
                                      invalidUserName: (_) =>
                                          'invalid username',
                                    ),
                                    (r) => null,
                                  );
                                },
                              ),
                              Column(
                                children: [
                                  _usernameRequirementHelperMethod(
                                    context.l10n.authMinSixChars,
                                    isCompleted:
                                        usernameController.text.length >= 6,
                                  ),
                                  18.toSizedBoxVertical,
                                  _usernameRequirementHelperMethod(
                                    context.l10n.authNoSpecialChars,
                                    isCompleted:
                                        usernameController.text.isNotEmpty &&
                                        !usernameController.text.contains(
                                          RegExp(r'[^a-zA-Z0-9]+$'),
                                        ),
                                  ),
                                  32.toSizedBoxVertical,
                                  // Appbutton
                                  AppButton.primaryButton(
                                    context: context,
                                    isLoading: isLoading,
                                    isDisable:
                                        state.fullname?.isValid() != true ||
                                        state.email?.isValid() != true ||
                                        state.profession?.isValid() != true ||
                                        state.isUserNameChecking ||
                                        !isValidUsername,
                                    onPressed: () {
                                      _authBloc.add(
                                        const AuthEvent.saveUserData(),
                                      );
                                    },
                                    text: context.l10n.authContinue,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        45.toSizedBoxVertical,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Build username status icon based on state
  Widget _buildUsernameStatusIcon(AuthState state) {
    // Show result if we have checked and username is long enough
    if (isValidUsername && usernameController.text.length >= 6) {
      return Icon(
        isValidUsername
            ? CupertinoIcons.checkmark_alt_circle_fill
            : CupertinoIcons.xmark_circle_fill,
        size: 24,
        color: isValidUsername
            ? Theme.of(context).primaryColor
            : Theme.of(context).colorScheme.error,
      );
    }

    // Default grey icon
    return const Icon(
      CupertinoIcons.checkmark_alt_circle,
      size: 24,
      color: CupertinoColors.systemGrey,
    );
  }

  // Password requirement helper method
  Row _usernameRequirementHelperMethod(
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
              : CupertinoColors.systemGrey,
        ),
        AppText(
          text: text,
          fontSize: 16,
          color: const Color(0xff4F4F4F),
        ),
      ],
    );
  }

  // Textfield helper method
  Column _textfieldHelperMethod({
    required String text,
    required String hintText,
    required TextEditingController controller,
    Widget? suffixIcon,
    int? maxLength,
    String? prefixText,
    ValueChanged<String>? onChanged,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
    bool? isSuffixIconLoading,
    String? prefixIcon,
    bool? readOnly,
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
          onChanged: onChanged,
          inputFormatters: inputFormatters,
          controller: controller,
          maxLength: maxLength,
          prefixText: prefixText,
          prefix: prefixIcon,
          hint: hintText,
          validator: validator,
          suffixIcon: suffixIcon,
          isSuffixIconLoading: isSuffixIconLoading,
          readOnly: readOnly,
          prefixHeight: 15,
        ),
      ],
    );
  }
}
