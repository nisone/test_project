import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/wallet/view_model/bloc/wallet_bloc.dart';
import 'package:uuid/uuid.dart';

class DepositBottomSheet extends StatefulWidget {
  const DepositBottomSheet({super.key});

  @override
  State<DepositBottomSheet> createState() => _DepositBottomSheetState();
}

class _DepositBottomSheetState extends State<DepositBottomSheet> {
  final _amountController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return BlocConsumer<WalletBloc, WalletState>(
      listener: (context, state) {
        if (state.successMessage != null) {
          final message = state.successMessage!;
          context.read<WalletBloc>().add(const WalletEvent.clearMessages());

          if (context.mounted) {
            AppSnackBar.showSuccessSnackBar(context, message);
          }
        }
        if (state.errorMessage != null) {
          final message = state.errorMessage!;
          context.read<WalletBloc>().add(const WalletEvent.clearMessages());
          AppSnackBar.showFailureSnackBar(context, message);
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
            borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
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
                          text: 'Deposit',
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
                32.toVert,
                const Padding(
                  padding: EdgeInsets.only(left: 16),
                  child: AppText(
                    text: 'AMOUNT \u20A6',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                8.toVert,
                AppTextField(
                  controller: _amountController,
                  hint: 'Enter Amount',
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter amount';
                    }
                    final amount = double.tryParse(value);
                    if (amount == null || amount <= 0) {
                      return 'Please enter a valid amount';
                    }
                    return null;
                  },
                ),
                50.toVert,
                AppButton.primaryButton(
                  context: context,
                  text: 'Deposit',
                  isLoading: state.isProcessingTransaction,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<WalletBloc>().add(
                        WalletEvent.topUp(
                          context: context,
                          amount: double.parse(_amountController.text.trim()),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
