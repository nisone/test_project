import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/features/wallet/view/widgets/confirm_pin_sheet.dart';
import 'package:naija_impact/features/wallet/view_model/bloc/wallet_bloc.dart';

class WithdrawBottomSheet extends StatefulWidget {
  const WithdrawBottomSheet({super.key});

  @override
  State<WithdrawBottomSheet> createState() => _WithdrawBottomSheetState();
}

class _WithdrawBottomSheetState extends State<WithdrawBottomSheet> {
  final String _baseUrl = 'https://api.paystack.co';
  final _bankController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _amountController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _bankFocusNode = FocusNode();
  final _overlayController = OverlayPortalController();
  final _bankFieldKey = GlobalKey();

  List<Map<String, dynamic>> _allBanks = [];
  List<Map<String, dynamic>> _filteredBanks = [];
  bool _isLoadingBanks = true;
  String? _selectedBankName;
  String _selectedBankCode = '';
  String? _accountName;
  bool _isVerifyingAccount = false;
  String? _verificationError;

  @override
  void initState() {
    super.initState();
    _fetchBanks();
    _accountNumberController.addListener(_onAccountNumberChanged);
    _bankController.addListener(_onBankSearchChanged);
    _bankFocusNode.addListener(_onBankFocusChanged);
    // Check if user has PIN set
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<WalletBloc>().add(const WalletEvent.checkHasPin());
      }
    });
  }

  @override
  void dispose() {
    _accountNumberController.removeListener(_onAccountNumberChanged);
    _bankController.removeListener(_onBankSearchChanged);
    _bankFocusNode.removeListener(_onBankFocusChanged);
    _bankController.dispose();
    _accountNumberController.dispose();
    _amountController.dispose();
    _bankFocusNode.dispose();
    super.dispose();
  }

  void _onBankFocusChanged() {
    if (_bankFocusNode.hasFocus && _filteredBanks.isNotEmpty) {
      _overlayController.show();
    } else if (!_bankFocusNode.hasFocus) {
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted && !_bankFocusNode.hasFocus) {
          _overlayController.hide();
        }
      });
    }
  }

  void _onBankSearchChanged() {
    final query = _bankController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredBanks = _allBanks;
      } else {
        _filteredBanks = _allBanks
            .where(
              (bank) => (bank['name'] as String).toLowerCase().contains(query),
            )
            .toList();
      }
    });
    if (_filteredBanks.isNotEmpty && _bankFocusNode.hasFocus) {
      _overlayController.show();
    } else {
      _overlayController.hide();
    }
  }

  void _onAccountNumberChanged() {
    if (_accountNumberController.text.length == 10 &&
        _selectedBankCode.isNotEmpty) {
      setState(() {
        _isVerifyingAccount = true;
        _verificationError = null;
        _accountName = null;
      });
      _verifyAccount()
          .then((value) {
            setState(() {
              _accountName = value;
              _isVerifyingAccount = false;
            });
          })
          .catchError((error) {
            setState(() {
              _isVerifyingAccount = false;
              _verificationError =
                  'Could not verify account. Please check the details.';
              _accountName = null;
            });
          });
    } else {
      setState(() {
        _accountName = null;
        _verificationError = null;
      });
    }
  }

  Future<void> _fetchBanks() async {
    final paystackSecretKey = dotenv.get('PAYSTACK_SECRET_KEY');
    final dio = getIt<Dio>();

    try {
      final response = await dio.get<Map<String, dynamic>>(
        '$_baseUrl/bank?currency=NGN',
        options: Options(
          headers: {'Authorization': 'Bearer $paystackSecretKey'},
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final banks = response.data!['data'] as List<dynamic>;
        setState(() {
          _allBanks = banks.map((e) => e as Map<String, dynamic>).toList();
          _filteredBanks = _allBanks;
          _isLoadingBanks = false;
        });
      }
    } catch (error) {
      setState(() => _isLoadingBanks = false);
      debugPrint('Failed to fetch banks: $error');
    }
  }

  Future<String> _verifyAccount() async {
    final paystackSecretKey = dotenv.get('PAYSTACK_SECRET_KEY');
    final dio = getIt<Dio>();

    final response = await dio.get<Map<String, dynamic>>(
      '$_baseUrl/bank/resolve',
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $paystackSecretKey',
        },
      ),
      queryParameters: {
        'account_number': _accountNumberController.text,
        'bank_code': _selectedBankCode,
      },
    );

    if (response.statusCode == 200 && response.data != null) {
      final account = response.data!['data'] as Map<String, dynamic>;
      return account['account_name'] as String;
    } else {
      throw Exception('Failed to verify account');
    }
  }

  void _selectBank(Map<String, dynamic> bank) {
    setState(() {
      _selectedBankName = bank['name'] as String;
      _selectedBankCode = bank['code'] as String;
      _bankController.text = _selectedBankName!;
      _accountName = null;
      _verificationError = null;
    });
    _overlayController.hide();
    _bankFocusNode.unfocus();
    if (_accountNumberController.text.length == 10) {
      _onAccountNumberChanged();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return BlocBuilder<WalletBloc, WalletState>(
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
            child: SingleChildScrollView(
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
                            text: 'Withdraw',
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 40),
                    ],
                  ),
                  24.toVert,
                  const Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: AppText(
                      text: 'BANK NAME',
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  8.toVert,
                  OverlayPortal(
                    controller: _overlayController,
                    overlayChildBuilder: (context) {
                      final renderBox =
                          _bankFieldKey.currentContext?.findRenderObject()
                              as RenderBox?;
                      final size = renderBox?.size ?? Size.zero;
                      final offset =
                          renderBox?.localToGlobal(Offset.zero) ?? Offset.zero;

                      return Positioned(
                        left: offset.dx,
                        top: offset.dy + size.height + 4,
                        width: size.width,
                        child: Material(
                          elevation: 4,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            constraints: const BoxConstraints(maxHeight: 200),
                            decoration: BoxDecoration(
                              color: theme.surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: theme.outlineVariant,
                                width: 0.5,
                              ),
                            ),
                            child: _isLoadingBanks
                                ? const Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Center(child: AppLoadingIndicator()),
                                  )
                                : ListView.builder(
                                    shrinkWrap: true,
                                    padding: EdgeInsets.zero,
                                    itemCount: _filteredBanks.length,
                                    itemBuilder: (context, index) {
                                      final bank = _filteredBanks[index];
                                      return InkWell(
                                        onTap: () => _selectBank(bank),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 12,
                                          ),
                                          child: AppText(
                                            text: bank['name'] as String,
                                            fontSize: 14,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                          ),
                        ),
                      );
                    },
                    child: AppTextField(
                      key: _bankFieldKey,
                      controller: _bankController,
                      focusNode: _bankFocusNode,
                      hint: 'Search bank...',
                      suffixIcon: Icon(
                        CupertinoIcons.chevron_down,
                        size: 16,
                        color: theme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  32.toVert,
                  const Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: AppText(
                      text: 'ACCOUNT NUMBER',
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  8.toVert,
                  AppTextField(
                    controller: _accountNumberController,
                    hint: 'Enter Account Number',
                    keyboardType: TextInputType.number,
                    maxLength: 10,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter account number';
                      }
                      if (value.length != 10) {
                        return 'Account number must be 10 digits';
                      }
                      return null;
                    },
                  ),
                  if (_isVerifyingAccount)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          const SizedBox(
                            width: 14,
                            height: 14,
                            child: AppLoadingIndicator(),
                          ),
                          8.toHort,
                          AppText(
                            text: 'Verifying account...',
                            fontSize: 12,
                            color: theme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    )
                  else if (_verificationError != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: AppText(
                        text: _verificationError!,
                        fontSize: 12,
                        color: theme.error,
                      ),
                    )
                  else if (_accountName != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8, left: 16),
                      child: AppText(
                        text: _accountName!,
                        fontSize: 14,
                        color: theme.primary,
                      ),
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
                  24.toVert,
                  AppButton.primaryButton(
                    context: context,
                    text: 'Withdraw',
                    isLoading: state.isProcessingTransaction,
                    isDisable:
                        _selectedBankCode.isEmpty || _accountName == null,
                    onPressed: () {
                      if (_selectedBankCode.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please select a bank')),
                        );
                        return;
                      }
                      if (_accountName == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Please wait for account verification',
                            ),
                          ),
                        );
                        return;
                      }
                      if (_formKey.currentState!.validate()) {
                        // Navigate to PIN confirmation sheet
                        final walletBloc = context.read<WalletBloc>();
                        Navigator.pop(context);
                        _showPinConfirmationSheet(
                          context,
                          amount: double.parse(_amountController.text.trim()),
                          accountName: _accountName!,
                          accountNumber: _accountNumberController.text,
                          bankCode: _selectedBankCode,
                          bankName: _selectedBankName!,
                          hasPin: state.hasPin ?? false,
                          walletBloc: walletBloc,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showPinConfirmationSheet(
    BuildContext context, {
    required double amount,
    required String accountName,
    required String accountNumber,
    required String bankCode,
    required String bankName,
    required bool hasPin,
    required WalletBloc walletBloc,
  }) {
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => ConfirmPinSheet(
          amount: amount,
          accountName: accountName,
          accountNumber: accountNumber,
          bankCode: bankCode,
          bankName: bankName,
          hasPin: hasPin,
          walletBloc: walletBloc,
        ),
      ),
    );
  }
}
