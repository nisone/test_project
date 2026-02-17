import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/funding/model/funding_model.dart';
import 'package:naija_impact/features/funding/model_view/funding_bloc.dart';
import 'package:naija_impact/features/wallet/view_model/attemptpinCubit/attempt_pin_cubit.dart';
import 'package:naija_impact/features/wallet/view_model/bloc/wallet_bloc.dart';
import 'package:pay_with_paystack/pay_with_paystack.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:uuid/uuid.dart';

class SupportCampaignBottomSheet extends StatefulWidget {
  const SupportCampaignBottomSheet({
    super.key,
    required this.campaign,
  });

  final FundingModel campaign;

  static Future<void> show(BuildContext context, FundingModel campaign) async {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SupportCampaignBottomSheet(campaign: campaign),
    );
  }

  @override
  State<SupportCampaignBottomSheet> createState() =>
      _SupportCampaignBottomSheetState();
}

class _SupportCampaignBottomSheetState
    extends State<SupportCampaignBottomSheet> {
  final _amountController = TextEditingController();

  late final WalletBloc _walletBloc;
  late final FundingBloc _fundingBloc;

  bool _isPaystackProcessing = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _walletBloc = getIt<WalletBloc>();
    _fundingBloc = getIt<FundingBloc>();

    // Load wallet and check PIN status
    if (_walletBloc.state.wallet == null) {
      _walletBloc.add(const WalletEvent.loadWallet());
    }
    _walletBloc.add(const WalletEvent.checkHasPin());
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _onPayWithWallet() {
    final amount = double.tryParse(_amountController.text.trim()) ?? 0;
    if (amount <= 0) {
      setState(() => _errorMessage = 'Please enter a valid amount');
      return;
    }

    final wallet = _walletBloc.state.wallet;
    if (wallet == null || wallet.total < amount) {
      setState(() => _errorMessage = 'Insufficient wallet balance');
      return;
    }

    final hasPin = _walletBloc.state.hasPin ?? false;

    // Close current sheet and open PIN sheet
    Navigator.pop(context);
    _showPinSheet(
      context,
      amount: amount,
      hasPin: hasPin,
    );
  }

  void _showPinSheet(
    BuildContext context, {
    required double amount,
    required bool hasPin,
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _CampaignPinSheet(
        campaign: widget.campaign,
        amount: amount,
        hasPin: hasPin,
        walletBloc: _walletBloc,
        fundingBloc: _fundingBloc,
      ),
    );
  }

  Future<void> _onPayWithPaystack() async {
    final amount = double.tryParse(_amountController.text.trim()) ?? 0;
    if (amount <= 0) {
      setState(() => _errorMessage = 'Please enter a valid amount');
      return;
    }

    setState(() {
      _isPaystackProcessing = true;
      _errorMessage = null;
    });

    String callbackUrl = 'https://naijaimpact.app/paystack';
    bool isTransactionCompleted = false;

    // Generate unique reference
    final uniqueTransRef =
        'CMP_${widget.campaign.id}_${const Uuid().v4()}_${DateTime.now().millisecondsSinceEpoch}';

    debugPrint('Generated campaign payment reference: $uniqueTransRef');

    try {
      // Get current user's email
      final userEmail =
          authProfileNotifier.value?.email ??
          sessionNotifier.value?.user.email ??
          '';

      await PayWithPayStack().now(
        context: context,
        secretKey: dotenv.get('PAYSTACK_SECRET_KEY'),
        customerEmail: userEmail.isNotEmpty
            ? userEmail
            : 'user@naijaimpact.app',
        reference: uniqueTransRef,
        callbackUrl: callbackUrl,
        currency: 'NGN',
        paymentChannel: ['mobile_money', 'card', 'ussd', 'bank_transfer'],
        amount: amount,
        transactionCompleted: (data) {
          debugPrint('Campaign payment completed: $data');
          isTransactionCompleted = true;
        },
        transactionNotCompleted: (data) {
          debugPrint('Campaign payment not completed: $data');
          isTransactionCompleted = false;
        },
      );

      await Future.delayed(const Duration(seconds: 1));

      if (isTransactionCompleted && mounted) {
        _createFundingTransactionAfterPaystack(amount, uniqueTransRef);
      } else if (mounted) {
        setState(() => _isPaystackProcessing = false);
        AppSnackBar.showFailureSnackBar(context, 'Payment was not completed');
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isPaystackProcessing = false);
        AppSnackBar.showFailureSnackBar(context, 'Payment failed: $e');
      }
    }
  }

  void _createFundingTransactionAfterPaystack(double amount, String reference) {
    _fundingBloc.add(
      FundingEvent.contributeTo(
        fundingId: widget.campaign.id,
        fundingType: widget.campaign.fundingType ?? FundingType.campaign,
        amount: amount,
        reference: reference,
        onSuccess: (transaction) {
          Navigator.pop(context);
          AppSnackBar.showSuccessSnackBar(
            context,
            'Successfully supported ${widget.campaign.title}!',
          );
        },
      ),
    );

    setState(() => _isPaystackProcessing = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _walletBloc),
        BlocProvider.value(value: _fundingBloc),
      ],
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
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
              child: _buildAmountInputContent(theme),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAmountInputContent(ColorScheme theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 4,
              width: 40,
              decoration: BoxDecoration(
                color: theme.onSurfaceVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
        12.toVert,
        Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton.filled(
                onPressed: () => Navigator.pop(context),
                style: IconButton.styleFrom(
                  backgroundColor: theme.surfaceDim,
                ),
                color: theme.onSurface,
                icon: const Icon(Icons.close),
              ),
            ),
            const AppText(
              text: 'Support Campaign',
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),

        32.toVert,

        // Amount Field
        const AppText(
          text: 'Amount ₦',
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        8.toVert,
        AppTextField(
          controller: _amountController,
          hint: 'Enter Amount',
          keyboardType: TextInputType.number,
          hasFillColor: false,
          borderSideColor: theme.primary,
          onChanged: (_) {
            if (_errorMessage != null) {
              setState(() => _errorMessage = null);
            }
          },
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

        // Buttons
        BlocBuilder<WalletBloc, WalletState>(
          builder: (context, walletState) {
            final wallet = walletState.wallet;
            final hasInsufficientBalance =
                wallet != null &&
                (double.tryParse(_amountController.text) ?? 0) > wallet.total;

            return Column(
              children: [
                AppButton.primaryButton(
                  context: context,
                  text: 'Pay with Wallet',
                  isLoading: walletState.isProcessingTransaction,
                  isDisable: hasInsufficientBalance,
                  onPressed: _onPayWithWallet,
                ),
                if (hasInsufficientBalance) ...[
                  8.toVert,
                  AppText(
                    text: 'Insufficient wallet balance',
                    fontSize: 12,
                    color: theme.error,
                  ),
                ],
              ],
            );
          },
        ),
        12.toVert,
        AppButton.outlinedButton(
          context: context,
          text: 'Pay with Paystack',
          backgroundColor: theme.inverseSurface,
          foregroundColor: theme.onInverseSurface,
          isLoading: _isPaystackProcessing,
          onPressed: _onPayWithPaystack,
        ),
      ],
    );
  }
}

// Separate PIN Sheet widget - follows SendPinSheet pattern
class _CampaignPinSheet extends StatefulWidget {
  final FundingModel campaign;
  final double amount;
  final bool hasPin;
  final WalletBloc walletBloc;
  final FundingBloc fundingBloc;

  const _CampaignPinSheet({
    required this.campaign,
    required this.amount,
    required this.hasPin,
    required this.walletBloc,
    required this.fundingBloc,
  });

  @override
  State<_CampaignPinSheet> createState() => _CampaignPinSheetState();
}

enum _PinType { create, confirm, verify }

class _CampaignPinSheetState extends State<_CampaignPinSheet> {
  final _pinController = TextEditingController();
  final _confirmPinController = TextEditingController();
  final _verifyPinController = TextEditingController();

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: widget.walletBloc),
        BlocProvider.value(value: widget.fundingBloc),
        BlocProvider(create: (context) => AttemptPinCubit()),
      ],
      child: BlocConsumer<WalletBloc, WalletState>(
        listener: (context, state) {
          if (state.successMessage != null) {
            Navigator.pop(context);
            AppSnackBar.showSuccessSnackBar(
              context,
              'Successfully supported ${widget.campaign.title}!',
            );
            widget.walletBloc.add(const WalletEvent.clearMessages());
          }
          if (state.errorMessage != null) {
            if (_pinType == _PinType.verify) {
              context.read<AttemptPinCubit>().incrementAttempts();
            }
            AppSnackBar.showFailureSnackBar(context, state.errorMessage!);
            widget.walletBloc.add(const WalletEvent.clearMessages());
          }
        },
        builder: (context, state) {
          return ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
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
                ),
              ),
            ),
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
            // Create PIN and then contribute
            widget.walletBloc.add(WalletEvent.createPin(pin: _pinCode!));
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) {
                widget.walletBloc.add(
                  WalletEvent.verifyPinAndContribute(
                    pin: _pinCode!,
                    fundingId: widget.campaign.id,
                    fundingType:
                        widget.campaign.fundingType ?? FundingType.campaign,
                    amount: widget.amount,
                    onSuccess: () {},
                    onError: (message) {},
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
            AppText(
              text: 'Amount: ${widget.amount.toNaira}',
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            24.toVert,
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
              text: 'Confirm Payment',
              isLoading: state.isVerifyingPin,
              isDisable: _pinCode == null || _pinCode!.length != 4,
              onPressed: () {
                widget.walletBloc.add(
                  WalletEvent.verifyPinAndContribute(
                    pin: _pinCode!,
                    fundingId: widget.campaign.id,
                    fundingType:
                        widget.campaign.fundingType ?? FundingType.campaign,
                    amount: widget.amount,
                    onSuccess: () {},
                    onError: (message) {
                      _verifyPinController.clear();
                      setState(() => _pinCode = null);
                    },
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
    Key? key,
    required BuildContext context,
    required ColorScheme theme,
    required TextEditingController controller,
    required ValueChanged<String> onChanged,
  }) {
    return SizedBox(
      width: 240,
      child: PinCodeTextField(
        key: key,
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
