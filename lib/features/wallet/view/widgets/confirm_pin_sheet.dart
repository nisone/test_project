import 'dart:async';
import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/wallet/view_model/attemptpinCubit/attempt_pin_cubit.dart';
import 'package:naija_impact/features/wallet/view_model/bloc/wallet_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class ConfirmPinSheet extends StatefulWidget {
  const ConfirmPinSheet({
    required this.amount,
    required this.accountName,
    required this.accountNumber,
    required this.bankCode,
    required this.bankName,
    required this.hasPin,
    required this.walletBloc,
    super.key,
  });
  final double amount;
  final String accountName;
  final String accountNumber;
  final String bankCode;
  final String bankName;
  final bool hasPin;
  final WalletBloc walletBloc;

  @override
  State<ConfirmPinSheet> createState() => _ConfirmPinSheetState();
}

class _ConfirmPinSheetState extends State<ConfirmPinSheet> {
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _confirmPinController = TextEditingController();
  final TextEditingController _verifyPinController = TextEditingController();

  String? _pinCode;
  String? _confirmCode;
  late _PinType _pinType;

  @override
  void initState() {
    super.initState();
    _pinType = widget.hasPin ? _PinType.verify : _PinType.create;
  }

  @override
  void dispose() {
    // Controllers are disposed by PinCodeTextField or parent
    // _pinController.dispose();
    // _confirmPinController.dispose();
    // _verifyPinController.dispose();
    super.dispose();
  }

  HashMap<String, dynamic> get _withdrawalData => HashMap.from({
    'amount': widget.amount,
    'accountName': widget.accountName,
    'accountNumber': widget.accountNumber,
    'bankCode': widget.bankCode,
    'bankName': widget.bankName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return BlocProvider.value(
      value: widget.walletBloc,
      child: BlocProvider(
        create: (context) => AttemptPinCubit(),
        child: BlocConsumer<WalletBloc, WalletState>(
          listener: (context, state) {
            if (state.successMessage != null) {
              Navigator.pop(context);
              _showProcessingDialog(context);
              context.read<WalletBloc>().add(const WalletEvent.clearMessages());
            }
            if (state.errorMessage != null) {
              if (_pinType == _PinType.verify) {
                context.read<AttemptPinCubit>().incrementAttempts();
              }
              AppSnackBar.showFailureSnackBar(context, state.errorMessage!);
              context.read<WalletBloc>().add(const WalletEvent.clearMessages());
            }
          },
          builder: (context, state) {
            return Container(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 5,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              decoration: BoxDecoration(
                color: theme.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(50),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildHeader(context, theme),
                    24.toVert,
                    IndexedStack(
                      index: _pinType == _PinType.create
                          ? 0
                          : _pinType == _PinType.confirm
                          ? 1
                          : 2,
                      children: [
                        _buildCreatePinContent(context, theme, state),
                        _buildConfirmPinContent(context, theme, state),
                        _buildVerifyPinContent(context, theme, state),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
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
        title = 'Verify PIN';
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

  Widget _buildCreatePinContent(
    BuildContext context,
    ColorScheme theme,
    WalletState state,
  ) {
    return Column(
      children: [
        const AppText(
          text: 'Create a 4-digit withdrawal PIN',
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        8.toVert,
        AppText(
          text: 'This PIN will be used to authorize withdrawals',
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
          text: 'Create PIN & Withdraw',
          isLoading: state.isCreatingPin || state.isVerifyingPin,
          isDisable: _confirmCode == null || _confirmCode!.length != 4,
          onPressed: () {
            if (_pinCode != _confirmCode) {
              AppSnackBar.showFailureSnackBar(context, 'PINs do not match');
              _confirmPinController.clear();
              setState(() => _confirmCode = null);
              return;
            }
            // Create PIN and then verify + withdraw
            final bloc = context.read<WalletBloc>()
              ..add(WalletEvent.createPin(pin: _pinCode!));
            // After PIN is created, verify and withdraw
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) {
                bloc.add(
                  WalletEvent.verifyPinAndWithdraw(
                    pin: _pinCode!,
                    withdrawalData: _withdrawalData,
                  ),
                );
              }
            });
          },
        ),
      ],
    );
  }

  Widget _buildVerifyPinContent(
    BuildContext context,
    ColorScheme theme,
    WalletState state,
  ) {
    return BlocBuilder<AttemptPinCubit, AttemptPinState>(
      builder: (context, attemptState) {
        if (attemptState.isLocked) {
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

        return Column(
          children: [
            const AppText(
              text: 'Enter your withdrawal PIN',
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
              },
            ),
            32.toVert,
            AppButton.primaryButton(
              context: context,
              text: 'Confirm Withdrawal',
              isLoading: state.isVerifyingPin || state.isProcessingTransaction,
              isDisable: _pinCode == null || _pinCode!.length != 4,
              onPressed: () {
                context.read<WalletBloc>().add(
                  WalletEvent.verifyPinAndWithdraw(
                    pin: _pinCode!,
                    withdrawalData: _withdrawalData,
                  ),
                );
              },
            ),
          ],
        );
      },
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

  void _showProcessingDialog(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (context) => Container(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 5,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          decoration: BoxDecoration(
            color: theme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.surfaceContainerHighest,
                      ),
                      child: Icon(
                        CupertinoIcons.xmark,
                        size: 16,
                        color: theme.onSurface,
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: AppText(
                        text: 'Withdraw',
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
              115.toVert,
              Icon(
                CupertinoIcons.checkmark_alt_circle_fill,
                size: 50,
                color: theme.primary,
              ),
              const AppText(
                text: 'Processing',
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
              8.toVert,
              AppText(
                text: 'Your withdrawal is being processed',
                fontSize: 14,
                color: theme.onSurfaceVariant,
                textAlign: TextAlign.center,
              ),
              24.toVert,
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: AppText(
                  text: 'See transaction status',
                  fontSize: 14,
                  color: theme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              221.toVert,
            ],
          ),
        ),
      ),
    );
  }
}

enum _PinType {
  create,
  confirm,
  verify,
}
