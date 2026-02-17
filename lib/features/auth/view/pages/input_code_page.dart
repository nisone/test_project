import 'dart:async';
import 'dart:collection';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/router/router.gr.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/ui_component/status_bar_icons.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/auth/view/widgets/pin_text_field_widget.dart';
import 'package:naija_impact/features/auth/view_model/auth_bloc/auth_bloc.dart';
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart';
import 'package:naija_impact/l10n/l10n.dart';

@Preview(group: 'Auth', name: 'Input code page', size: Size(402, 874))
Widget inputCodePagePreview() {
  return const InputCodePage(
    email: '',
  );
}

@RoutePage()
class InputCodePage extends StatefulWidget {
  const InputCodePage({
    required this.email,
    this.isPasswordRecovery = false,
    super.key,
  });
  final String email;
  final bool isPasswordRecovery;
  @override
  State<InputCodePage> createState() => _InputCodePageState();
}

class _InputCodePageState extends State<InputCodePage> {
  // Variable
  late final AuthBloc _authBloc;
  late final ProfileBloc _profileBloc;
  int? _confirmCode;
  bool isLoading = false;
  int _timeLeft = 0;
  Timer? _timer;

  // Method
  @override
  void initState() {
    _authBloc = getIt<AuthBloc>();
    _profileBloc = getIt<ProfileBloc>();
    _countdown();
    super.initState();
  }

  @override
  void dispose() {
    _authBloc.close();
    _profileBloc.close();
    _timer?.cancel();
    super.dispose();
  }

  // Countdown
  void _countdown() {
    _timer?.cancel();
    setState(() {
      _timeLeft = 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        setState(() {
          _timeLeft--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    StatusBarIcons.setIconsColor(context);

    return BlocConsumer<AuthBloc, AuthState>(
      bloc: _authBloc,
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        48.toSizedBoxVertical,

                        // Header text
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 32),
                          child: Center(
                            child: AppText(
                              text: widget.isPasswordRecovery
                                  ? context.l10n.authPasswordReset
                                  : context.l10n.authEmailVerification,
                              fontWeight: FontWeight.bold,
                              fontSize: 34,
                            ),
                          ),
                        ),
                        Center(
                          child: Column(
                            spacing: 8,
                            children: [
                              AppText(
                                text: context.l10n.authEnterCode,
                                fontSize: 16,
                              ),
                              AppText(
                                text: widget.email,
                                fontSize: 16,
                                color: const Color(0xffAEAEB2),
                              ),
                            ],
                          ),
                        ),
                        32.toSizedBoxVertical,
                        PinCodeFieldWidget(
                          onChanged: (value) {
                            if (value.length == 6) {
                              _confirmCode = int.parse(value);
                              setState(() {});
                            }
                          },
                        ),
                        94.toSizedBoxVertical,
                        AppButton.primaryButton(
                          context: context,
                          isDisable: _confirmCode == null,
                          isLoading: state.status == CommonStateStatus.loading,
                          text: context.l10n.authConfirm,
                          // foregroundColor: _confirmCode != null
                          //     ? Colors.white
                          //     : const Color(0x3C3C434D),
                          onPressed: () => _authBloc.add(
                            AuthEvent.verifyOtp(
                              HashMap.from({
                                'email': widget.email,
                                'otp': _confirmCode.toString(),
                                'isPasswordRecovery': widget.isPasswordRecovery,
                              }),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Buttom texts
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 32),
                    child: Column(
                      spacing: 16,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: context.l10n.authNoCodeReceived,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color(0xff828282),
                                ),
                              ),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: InkWell(
                                  onTap: _timeLeft != 0
                                      ? null
                                      : widget.isPasswordRecovery
                                      ? () => _authBloc.add(
                                          AuthEvent.passwordRecovery(
                                            email: widget.email,
                                            onSuccess: () {
                                              _countdown();
                                              AppSnackBar.showSuccessSnackBar(
                                                context,
                                                'Password reset pin sent to your email',
                                              );
                                            },
                                            onFailure: (failure) {
                                              _countdown();
                                            },
                                          ),
                                        )
                                      : () => _authBloc.add(
                                          AuthEvent.resendEmailVerification(
                                            widget.email,
                                            onSuccess: () {
                                              _countdown();
                                              AppSnackBar.showSuccessSnackBar(
                                                context,
                                                'Email verification pin sent to your email',
                                              );
                                            },
                                            onFailure: (failure) {
                                              _countdown();
                                            },
                                            isRecovery:
                                                widget.isPasswordRecovery,
                                          ),
                                        ),
                                  child: isLoading
                                      ? const AppLoadingIndicator()
                                      : AppText(
                                          text: _timeLeft == 0
                                              ? context.l10n.authResend
                                              : _timeLeft == 1
                                              ? context.l10n
                                                    .authWaitSecondsSingular(
                                                      _timeLeft,
                                                    )
                                              : context.l10n
                                                    .authWaitSecondsPlural(
                                                      _timeLeft,
                                                    ),
                                          fontSize: 16,
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.primary,
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!widget.isPasswordRecovery)
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: context.l10n.authWrongEmail,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Color(0xff828282),
                                  ),
                                ),
                                TextSpan(
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () => context.router.replaceAll([
                                      const SignupInitRoute(),
                                      const SignupRoute(),
                                    ]),
                                  text: context.l10n.authSignUp,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, AuthState state) {
        if (state.status == CommonStateStatus.success) {
          if (widget.isPasswordRecovery) {
            unawaited(context.replaceRoute(const NewPasswordRoute()));
          } else {
            unawaited(
              context.replaceRoute(
                UserDetailRoute(
                  email: widget.email,
                ),
              ),
            );
          }
        } else if (state.status == CommonStateStatus.failure) {
          AppSnackBar.showFailureSnackBar(
            context,
            state.failureMessage,
          );
        }
      },
    );
  }
}
