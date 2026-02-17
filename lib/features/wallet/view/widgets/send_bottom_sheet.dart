import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_button.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/app_textfield.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/core/utils/app_snackbar.dart';
import 'package:naija_impact/features/wallet/view/widgets/send_pin_sheet.dart';
import 'package:naija_impact/features/wallet/view_model/bloc/wallet_bloc.dart';

class SendBottomSheet extends StatefulWidget {
  const SendBottomSheet({super.key});

  @override
  State<SendBottomSheet> createState() => _SendBottomSheetState();
}

class _SendBottomSheetState extends State<SendBottomSheet> {
  final _usernameController = TextEditingController();
  final _amountController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _usernameFocusNode = FocusNode();
  final _overlayController = OverlayPortalController();
  final _usernameFieldKey = GlobalKey();

  String? _selectedUserId;
  Timer? _debounceTimer;
  String? _selectedUsername;

  @override
  void initState() {
    super.initState();
    _usernameController.addListener(_onUsernameChanged);
    _usernameFocusNode.addListener(_onUsernameFocusChanged);
    // Check if user has PIN set
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<WalletBloc>().add(const WalletEvent.checkHasPin());
      }
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _usernameController.removeListener(_onUsernameChanged);
    _usernameFocusNode.removeListener(_onUsernameFocusChanged);
    _usernameController.dispose();
    _amountController.dispose();
    _usernameFocusNode.dispose();
    super.dispose();
  }

  void _onUsernameFocusChanged() {
    if (!_usernameFocusNode.hasFocus) {
      Future.delayed(const Duration(milliseconds: 200), () {
        if (mounted && !_usernameFocusNode.hasFocus) {
          _overlayController.hide();
        }
      });
    }
  }

  void _onUsernameChanged() {
    _debounceTimer?.cancel();
    final query = _usernameController.text.trim();

    if (query.isEmpty || query == _selectedUsername) {
      _overlayController.hide();
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (mounted && query.isNotEmpty) {
        context.read<WalletBloc>().add(
          WalletEvent.searchUsers(
            query: query.startsWith('@') ? query.substring(1) : query,
          ),
        );
      }
    });
  }

  void _selectUser(Map<String, dynamic> user) {
    final username = user['username'] as String;
    final userId = user['id'] as String;
    setState(() {
      _selectedUsername = username;
      _selectedUserId = userId;
      _usernameController.text = '@$username';
    });
    _overlayController.hide();
    _usernameFocusNode.unfocus();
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
            AppSnackBar.showSuccessSnackBar(
              context,
              message,
            );
          }
        }
        if (state.errorMessage != null) {
          final message = state.errorMessage!;
          context.read<WalletBloc>().add(const WalletEvent.clearMessages());
          AppSnackBar.showFailureSnackBar(context, message);
        }
        // Show/hide overlay based on search results
        if (state.searchedUsers.isNotEmpty && _usernameFocusNode.hasFocus) {
          _overlayController.show();
        } else if (state.searchedUsers.isEmpty && !state.isSearchingUsers) {
          _overlayController.hide();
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
                          text: 'Send',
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
                    text: 'RECIPIENT USERNAME',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                8.toVert,
                OverlayPortal(
                  controller: _overlayController,
                  overlayChildBuilder: (context) {
                    final renderBox =
                        _usernameFieldKey.currentContext?.findRenderObject()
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
                          child: state.isSearchingUsers
                              ? const Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Center(child: AppLoadingIndicator()),
                                )
                              : ListView.builder(
                                  shrinkWrap: true,
                                  padding: EdgeInsets.zero,
                                  itemCount: state.searchedUsers.length,
                                  itemBuilder: (context, index) {
                                    final user = state.searchedUsers[index];
                                    return _buildUserTile(user, theme);
                                  },
                                ),
                        ),
                      ),
                    );
                  },
                  child: AppTextField(
                    key: _usernameFieldKey,
                    controller: _usernameController,
                    focusNode: _usernameFocusNode,
                    hint: '@username',
                    suffixIcon: state.isSearchingUsers
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: AppLoadingIndicator(),
                          )
                        : null,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter recipient username';
                      }
                      return null;
                    },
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
                50.toVert,
                AppButton.primaryButton(
                  context: context,
                  text: 'Send Money',
                  isLoading: state.isProcessingTransaction,
                  isDisable: _selectedUserId == null,
                  onPressed: () {
                    if (_selectedUserId == null) {
                      AppSnackBar.showFailureSnackBar(
                        context,
                        'Please select a recipient',
                      );
                      return;
                    }
                    if (_formKey.currentState!.validate()) {
                      final amount = double.parse(
                        _amountController.text.trim(),
                      );
                      // Navigate to PIN confirmation sheet
                      final walletBloc = context.read<WalletBloc>();
                      Navigator.pop(context);
                      _showPinConfirmationSheet(
                        context,
                        amount: amount,
                        recipientUserId: _selectedUserId!,
                        recipientUsername: _selectedUsername ?? '',
                        hasPin: state.hasPin ?? false,
                        walletBloc: walletBloc,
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

  void _showPinConfirmationSheet(
    BuildContext context, {
    required double amount,
    required String recipientUserId,
    required String recipientUsername,
    required bool hasPin,
    required WalletBloc walletBloc,
  }) {
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => SendPinSheet(
          amount: amount,
          recipientUserId: recipientUserId,
          recipientUsername: recipientUsername,
          hasPin: hasPin,
          walletBloc: walletBloc,
        ),
      ),
    );
  }

  Widget _buildUserTile(Map<String, dynamic> user, ColorScheme theme) {
    final profileImageUrl = user['profile_image_url'] as String?;
    final username = user['username'] as String;
    final fullname = user['fullname'] as String?;

    return InkWell(
      onTap: () => _selectUser(user),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            // Profile image
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.surfaceContainerHighest,
              ),
              clipBehavior: Clip.antiAlias,
              child: profileImageUrl != null && profileImageUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: profileImageUrl,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Icon(
                        CupertinoIcons.person_fill,
                        size: 20,
                        color: theme.onSurfaceVariant,
                      ),
                      errorWidget: (context, url, error) => Icon(
                        CupertinoIcons.person_fill,
                        size: 20,
                        color: theme.onSurfaceVariant,
                      ),
                    )
                  : Icon(
                      CupertinoIcons.person_fill,
                      size: 20,
                      color: theme.onSurfaceVariant,
                    ),
            ),
            12.toHort,
            // User info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppText(
                    text: '@$username',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  if (fullname != null && fullname.isNotEmpty)
                    AppText(
                      text: fullname,
                      fontSize: 12,
                      color: theme.onSurfaceVariant,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
