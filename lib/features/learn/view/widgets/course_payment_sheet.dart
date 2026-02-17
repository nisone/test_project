import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/learn/model/lms_course_model.dart';
import 'package:naija_impact/features/learn/view_model/course_bloc/course_bloc.dart';
import 'package:naija_impact/features/wallet/view_model/attemptpinCubit/attempt_pin_cubit.dart';
import 'package:naija_impact/features/wallet/view_model/bloc/wallet_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class CoursePaymentSheet extends StatefulWidget {
  const CoursePaymentSheet({
    required this.course,
    required this.courseBloc,
    required this.hasPin,
    required this.onSuccess,
    super.key,
  });

  final LmsCourseModel course;
  final CourseBloc courseBloc;
  final bool hasPin;
  final VoidCallback onSuccess;

  static Future<void> show({
    required BuildContext context,
    required LmsCourseModel course,
    required CourseBloc courseBloc,
    required bool hasPin,
    required VoidCallback onSuccess,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CoursePaymentSheet(
        course: course,
        courseBloc: courseBloc,
        hasPin: hasPin,
        onSuccess: onSuccess,
      ),
    );
  }

  @override
  State<CoursePaymentSheet> createState() => _CoursePaymentSheetState();
}

class _CoursePaymentSheetState extends State<CoursePaymentSheet> {
  late final WalletBloc _walletBloc;
  final _pinController = TextEditingController();
  final _confirmPinController = TextEditingController();
  final _verifyPinController = TextEditingController();

  bool _isProcessing = false;
  String? _errorMessage;
  String? _pinCode;
  String? _confirmCode;
  late _PinType _pinType;

  @override
  void initState() {
    super.initState();
    _walletBloc = getIt<WalletBloc>();
    _pinType = widget.hasPin ? _PinType.verify : _PinType.create;

    // Load wallet if not loaded
    if (_walletBloc.state.wallet == null) {
      _walletBloc.add(const WalletEvent.loadWallet());
    }
  }

  @override
  void dispose() {
    // Controllers are disposed by PinCodeTextField or parent
    // _pinController.dispose();
    // _confirmPinController.dispose();
    // _verifyPinController.dispose();
    super.dispose();
  }

  bool _hasSufficientBalance(WalletState walletState) {
    final wallet = walletState.wallet;
    if (wallet == null) return false;
    return wallet.total >= widget.course.amount;
  }

  void _onConfirmPayment(BuildContext context) {
    if (_pinCode == null || _pinCode!.length != 4) {
      setState(() => _errorMessage = 'Please enter your 4-digit PIN');
      return;
    }

    setState(() {
      _isProcessing = true;
      _errorMessage = null;
    });

    widget.courseBloc.add(
      CourseEvent.purchaseAndEnroll(
        courseId: widget.course.id,
        amount: widget.course.amount,
        pin: _pinCode!,
        onSuccess: () {
          Navigator.of(context).pop();
          widget.onSuccess();
        },
        onFailure: () {
          setState(() {
            _isProcessing = false;
            _errorMessage = 'Payment failed. Please try again.';
          });
        },
        onInsufficientBalance: () {
          setState(() {
            _isProcessing = false;
            _errorMessage = 'Insufficient balance';
          });
        },
        onPinError: () {
          context.read<AttemptPinCubit>().incrementAttempts();
          context.read<AttemptPinCubit>().incrementAttempts();
          _verifyPinController.clear();
          setState(() {
            _isProcessing = false;
            _pinCode = null;
            _errorMessage = 'Incorrect PIN';
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return BlocProvider(
      create: (context) => AttemptPinCubit(),
      child: BlocBuilder<WalletBloc, WalletState>(
        bloc: _walletBloc,
        builder: (context, walletState) {
          return BlocBuilder<AttemptPinCubit, AttemptPinState>(
            builder: (context, attemptState) {
              final hasSufficientBalance = _hasSufficientBalance(walletState);

              return ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(50),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.surface.withValues(alpha: 0.65),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 16,
                        right: 16,
                        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                        top: 5,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildHeader(context, theme),
                            24.toVert,
                            _buildCourseInfo(theme),
                            24.toVert,
                            _buildWalletBalance(
                              theme,
                              walletState,
                              hasSufficientBalance,
                            ),
                            24.toVert,
                            if (!hasSufficientBalance)
                              _buildInsufficientBalance(
                                context,
                                theme,
                                walletState,
                              )
                            else
                              IndexedStack(
                                index: _pinType == _PinType.create
                                    ? 0
                                    : _pinType == _PinType.confirm
                                    ? 1
                                    : 2,
                                children: [
                                  _buildCreatePinContent(
                                    context,
                                    theme,
                                    walletState,
                                  ),
                                  _buildConfirmPinContent(
                                    context,
                                    theme,
                                    walletState,
                                  ),
                                  _buildVerifyPinContent(
                                    context,
                                    theme,
                                    attemptState,
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ColorScheme theme) {
    String title;
    switch (_pinType) {
      case _PinType.create:
        title = 'Create PIN';
      case _PinType.confirm:
        title = 'Confirm PIN';
      case _PinType.verify:
        title = 'Enroll in Course';
    }

    return Column(
      children: [
        Center(
          child: Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: theme.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        12.toVert,
        Row(
          children: [
            GestureDetector(
              onTap: () {
                if (_pinType == _PinType.confirm) {
                  setState(() {
                    _pinType = _PinType.create;
                    _confirmPinController.clear();
                    _confirmCode = null;
                  });
                } else {
                  Navigator.pop(context);
                }
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.surfaceContainerHighest,
                ),
                child: Icon(
                  _pinType == _PinType.confirm
                      ? CupertinoIcons.back
                      : CupertinoIcons.xmark,
                  size: 16,
                  color: theme.onSurface,
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: AppText(
                  text: title,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ],
    );
  }

  Widget _buildCourseInfo(ColorScheme theme) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: widget.course.coverImageUrl != null
              ? Image.network(
                  widget.course.coverImageUrl!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                )
              : Container(
                  width: 60,
                  height: 60,
                  color: theme.primaryContainer,
                  child: Icon(
                    Icons.school,
                    color: theme.onPrimaryContainer,
                  ),
                ),
        ),
        12.toHort,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: widget.course.title,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
              4.toVert,
              AppText(
                text: widget.course.amount.toNaira,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWalletBalance(
    ColorScheme theme,
    WalletState walletState,
    bool hasSufficientBalance,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const AppText(
            text: 'Wallet Balance',
            fontSize: 14,
          ),
          AppText(
            text: walletState.wallet?.total.toNaira ?? '₦0.00',
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: hasSufficientBalance ? theme.primary : theme.error,
          ),
        ],
      ),
    );
  }

  Widget _buildInsufficientBalance(
    BuildContext context,
    ColorScheme theme,
    WalletState walletState,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.errorContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: theme.error,
              ),
              12.toHort,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: 'Insufficient Balance',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: theme.error,
                    ),
                    AppText(
                      text:
                          'You need ${(widget.course.amount - (walletState.wallet?.total ?? 0)).toNaira} more',
                      fontSize: 12,
                      color: theme.onErrorContainer,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        32.toVert,
        AppButton.primaryButton(
          context: context,
          text: 'Top Up Wallet',
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  Widget _buildLockedContent(
    BuildContext context,
    ColorScheme theme,
    AttemptPinState attemptState,
  ) {
    return Column(
      children: [
        Icon(
          CupertinoIcons.lock_fill,
          size: 48,
          color: theme.error,
        ),
        16.toVert,
        const AppText(
          text: 'Too many failed attempts',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        8.toVert,
        AppText(
          text:
              'Please try again in ${attemptState.waitTime} '
              '${attemptState.waitTime == 1 ? 'minute' : 'minutes'}',
          fontSize: 14,
          color: theme.onSurfaceVariant,
          textAlign: TextAlign.center,
        ),
        32.toVert,
        AppButton.primaryButton(
          context: context,
          text: 'Close',
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  Widget _buildVerifyPinContent(
    BuildContext context,
    ColorScheme theme,
    AttemptPinState attemptState,
  ) {
    if (attemptState.isLocked) {
      return _buildLockedContent(context, theme, attemptState);
    }
    return Column(
      children: [
        const AppText(
          text: 'Enter your transaction PIN',
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        8.toVert,
        AppText(
          text: '${attemptState.attempts}/5 attempts',
          fontSize: 12,
          color: attemptState.attempts >= 3
              ? theme.error
              : theme.onSurfaceVariant,
        ),
        if (_errorMessage != null) ...[
          8.toVert,
          AppText(
            text: _errorMessage!,
            fontSize: 12,
            color: theme.error,
          ),
        ],
        32.toVert,

        _buildPinField(
          context: context,
          theme: theme,
          controller: _verifyPinController,
          onChanged: (value) {
            if (value.length == 4) {
              setState(() => _pinCode = value);
            } else {
              setState(() => _pinCode = null);
            }
            if (_errorMessage != null) {
              setState(() => _errorMessage = null);
            }
          },
        ),
        32.toVert,
        AppButton.primaryButton(
          context: context,
          text: 'Confirm Payment',
          isLoading: _isProcessing,
          isDisable: _pinCode == null || _pinCode!.length != 4,
          onPressed: () => _onConfirmPayment(context),
        ),
      ],
    );
  }

  Widget _buildCreatePinContent(
    BuildContext context,
    ColorScheme theme,
    WalletState state,
  ) {
    return Column(
      children: [
        const AppText(
          text: 'Create a 4-digit transaction PIN',
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        8.toVert,
        AppText(
          text: 'This PIN will be used to authorize transactions',
          fontSize: 12,
          color: theme.onSurfaceVariant,
        ),
        32.toVert,
        _buildPinField(
          context: context,
          theme: theme,
          controller: _pinController,
          onChanged: (value) {
            if (value.length == 4) {
              setState(() => _pinCode = value);
            } else {
              setState(() => _pinCode = null);
            }
          },
        ),
        32.toVert,
        AppButton.primaryButton(
          context: context,
          text: 'Continue',
          isDisable: _pinCode == null || _pinCode!.length != 4,
          onPressed: () {
            setState(() {
              _pinType = _PinType.confirm;
              _confirmPinController.clear();
              _confirmCode = null;
            });
          },
        ),
      ],
    );
  }

  Widget _buildConfirmPinContent(
    BuildContext context,
    ColorScheme theme,
    WalletState state,
  ) {
    return Column(
      children: [
        const AppText(
          text: 'Confirm your PIN',
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        8.toVert,
        AppText(
          text: 'Re-enter the PIN to confirm',
          fontSize: 12,
          color: theme.onSurfaceVariant,
        ),
        32.toVert,
        _buildPinField(
          context: context,
          theme: theme,
          controller: _confirmPinController,
          onChanged: (value) {
            if (value.length == 4) {
              setState(() => _confirmCode = value);
            } else {
              setState(() => _confirmCode = null);
            }
          },
        ),
        32.toVert,
        AppButton.primaryButton(
          context: context,
          text: 'Create PIN & Pay',
          isLoading: state.isCreatingPin || state.isVerifyingPin,
          isDisable: _confirmCode == null || _confirmCode!.length != 4,
          onPressed: () {
            if (_pinCode != _confirmCode) {
              AppSnackBar.showFailureSnackBar(context, 'PINs do not match');
              _confirmPinController.clear();
              setState(() => _confirmCode = null);
              return;
            }
            // Create PIN and then purchase
            _walletBloc.add(WalletEvent.createPin(pin: _pinCode!));
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) {
                _onConfirmPayment(context);
              }
            });
          },
        ),
      ],
    );
  }

  Widget _buildPinField({
    required BuildContext context,
    required ColorScheme theme,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
  }) {
    return SizedBox(
      width: 240,
      child: PinCodeTextField(
        appContext: context,
        length: 4,
        controller: controller,
        autoFocus: true,
        obscureText: true,
        obscuringCharacter: '●',
        backgroundColor: Colors.transparent,
        keyboardType: TextInputType.number,
        enableActiveFill: true,
        animationType: AnimationType.fade,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(4),
        ],
        pinTheme: PinTheme(
          shape: PinCodeFieldShape.box,
          borderRadius: BorderRadius.circular(12),
          fieldHeight: 56,
          fieldWidth: 50,
          activeFillColor: theme.surfaceContainerHighest,
          inactiveFillColor: theme.surfaceContainerHighest,
          selectedFillColor: theme.surfaceContainerHighest,
          activeColor: theme.primary,
          inactiveColor: theme.outlineVariant,
          selectedColor: theme.primary,
          activeBorderWidth: 1.5,
          inactiveBorderWidth: 1,
          selectedBorderWidth: 1.5,
        ),
        onChanged: onChanged,
      ),
    );
  }
}

enum _PinType { create, confirm, verify }
