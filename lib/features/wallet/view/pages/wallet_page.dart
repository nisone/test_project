import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/extentions/app_extensions.dart';
import 'package:naija_impact/core/ui_component/app_text.dart';
import 'package:naija_impact/core/ui_component/loading_indicator.dart';
import 'package:naija_impact/features/wallet/view/widgets/deposit_bottom_sheet.dart';
import 'package:naija_impact/features/wallet/view_model/bloc/wallet_bloc.dart';
import 'package:naija_impact/features/wallet/model/transaction_model.dart';
import 'package:naija_impact/features/wallet/view/widgets/send_bottom_sheet.dart';
import 'package:naija_impact/features/wallet/view/widgets/withdraw_bottom_sheet.dart';
import 'package:naija_impact/naija_impact_icons_icons.dart';

@RoutePage()
class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<WalletBloc>()..add(const WalletEvent.loadWallet()),
      child: const _WalletPageContent(),
    );
  }
}

class _WalletPageContent extends StatefulWidget {
  const _WalletPageContent();

  @override
  State<_WalletPageContent> createState() => _WalletPageContentState();
}

class _WalletPageContentState extends State<_WalletPageContent> {
  bool _isBalanceVisible = true;
  int _selectedTabIndex = 0;

  String _formatCurrency(double amount) {
    final formatter = NumberFormat('#,##0', 'en_US');
    return '\u20A6${formatter.format(amount)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: CupertinoNavigationBar(
        backgroundColor: CupertinoTheme.of(context).barBackgroundColor,
        previousPageTitle: 'back',
        middle: const AppText(
          letterSpacing: -0.04,
          text: 'Wallet',
          fontWeight: FontWeight.w500,
          fontSize: 17,
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<WalletBloc, WalletState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () async {
                context.read<WalletBloc>().add(const WalletEvent.loadWallet());
                context.read<WalletBloc>().transactionsPagination.refresh();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    8.toVert,
                    _buildBalanceCard(theme, state),
                    8.toVert,
                    _buildActionButtons(theme),
                    // 8.toVert,
                    // _buildTabBar(theme),
                    8.toVert,
                    if (_selectedTabIndex == 0)
                      Expanded(
                        child: _buildTransactionsList(theme, state),
                      )
                    else
                      _buildDuesSection(theme),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBalanceCard(ColorScheme theme, WalletState state) {
    final balance = state.wallet?.total ?? 0.0;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 19, horizontal: 15),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: theme.primaryFixed.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.primaryContainer, width: 0.3),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppText(
                text: 'Total Balance',
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              6.toHort,
              GestureDetector(
                onTap: () {
                  setState(() => _isBalanceVisible = !_isBalanceVisible);
                },
                child: Icon(
                  _isBalanceVisible
                      ? NaijaImpactIcons.eye
                      : CupertinoIcons.eye_slash,
                  size: 20,
                ),
              ),
            ],
          ),
          4.toVert,
          if (state.isLoadingWallet)
            AppText(
              text: '\u20A60',
              fontSize: 24,
              color: theme.primary,
              fontWeight: FontWeight.w600,
            )
          else
            AppText(
              text: _isBalanceVisible
                  ? _formatCurrency(balance)
                  : '\u20A6******',
              fontSize: 24,
              color: theme.primary,
              fontWeight: FontWeight.w600,
            ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(ColorScheme theme) {
    return Row(
      children: [
        _transactionType(
          color: const Color(0xff2F80ED),
          transactionType: 'Deposit',
          transactionIcon: CupertinoIcons.add,
          theme: theme,
          onTap: _onDepositTap,
        ),
        5.toHort,
        _transactionType(
          color: const Color(0xff219653),
          transactionType: 'Send',
          transactionIcon: CupertinoIcons.arrow_up_right,
          theme: theme,
          onTap: _onSendTap,
        ),
        5.toHort,
        _transactionType(
          color: const Color(0xff9B51E0),
          transactionType: 'Withdraw',
          transactionIcon: CupertinoIcons.arrow_down,
          theme: theme,
          onTap: _onWithdrawTap,
        ),
      ],
    );
  }

  bool isLeftSelected = true;
  Widget _buildTabBar(ColorScheme theme) {
    return Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Stack(
        children: [
          // The Sliding White "Thumb"
          AnimatedAlign(
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeInOut,
            alignment: isLeftSelected
                ? Alignment.centerLeft
                : Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Container(
                width: 170, // Slightly less than half width
                decoration: BoxDecoration(
                  color: theme.surface,
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // The Labels
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _selectedTabIndex = 0;
                    isLeftSelected = true;
                  }),
                  behavior: HitTestBehavior.opaque,
                  child: Center(
                    child: Text(
                      'Transactions',
                      style: TextStyle(
                        color: isLeftSelected
                            ? const Color(0xFF1B5E20)
                            : Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() {
                    _selectedTabIndex = 1;
                    isLeftSelected = false;
                  }),
                  behavior: HitTestBehavior.opaque,
                  child: Center(
                    child: Text(
                      'Dues',
                      style: TextStyle(
                        color: !isLeftSelected
                            ? const Color(0xFF1B5E20)
                            : Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionsList(ColorScheme theme, WalletState state) {
    return PagingListener(
      controller: context
          .read<WalletBloc>()
          .transactionsPagination
          .pagingController,
      builder: (context, state, fetchNextPage) {
        return PagedListView.separated(
          state: state,
          fetchNextPage: fetchNextPage,
          separatorBuilder: (context, index) {
            return const SizedBox(
              height: 8,
            );
          },
          builderDelegate: PagedChildBuilderDelegate<TransactionModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const Center(child: AppLoadingIndicator()),
            noItemsFoundIndicatorBuilder: (context) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      Icon(
                        CupertinoIcons.doc_text,
                        size: 48,
                        color: theme.onSurfaceVariant,
                      ),
                      16.toVert,
                      AppText(
                        text: 'No transactions yet',
                        fontSize: 16,
                        color: theme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              );
            },
            itemBuilder: (context, item, index) {
              return _buildTransactionItem(theme, item);
            },
          ),
        );
      },
    );
  }

  Widget _buildTransactionItem(ColorScheme theme, TransactionModel tx) {
    final config = _getTransactionConfig(tx.type);
    final dateFormat = DateFormat('d MMM yyyy HH:mm');

    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 11),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 0.3, color: theme.surfaceDim),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.primaryFixed.withValues(alpha: 0.4),
            ),
            child: Icon(
              config['icon'] as IconData,
              size: 16,
              color: config['color'] as Color,
            ),
          ),
          8.toHort,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  text: config['title'] as String,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                2.toVert,
                AppText(
                  text: config['subtitle'] as String,
                  fontSize: 12,
                ),
                3.toVert,
                AppText(
                  text: dateFormat.format(tx.createdAt),
                  fontSize: 12,
                ),
                6.toVert,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      text: _formatCurrency(tx.amount),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: theme.primary,
                    ),
                    // _buildStatusBadge(theme, tx.status),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(ColorScheme theme, TransactionStatus? status) {
    Color bgColor;
    Color textColor;
    String text;

    switch (status) {
      case TransactionStatus.success:
        bgColor = Colors.green.withOpacity(0.1);
        textColor = Colors.green;
        text = 'Success';
      case TransactionStatus.pending:
        bgColor = Colors.orange.withOpacity(0.1);
        textColor = Colors.orange;
        text = 'Pending';
      case TransactionStatus.failed:
        bgColor = Colors.red.withOpacity(0.1);
        textColor = Colors.red;
        text = 'Failed';
      case TransactionStatus.rejected:
        bgColor = Colors.red.withOpacity(0.1);
        textColor = Colors.red;
        text = 'Rejected';
      default:
        bgColor = theme.surfaceContainerHighest;
        textColor = theme.onSurfaceVariant;
        text = 'Unknown';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: AppText(text: text, fontSize: 10, color: textColor),
    );
  }

  Map<String, dynamic> _getTransactionConfig(TransactionType? type) {
    switch (type) {
      case TransactionType.topup:
        return {
          'icon': CupertinoIcons.add,
          'color': const Color(0xff2F80ED),
          'title': 'Deposit',
          'subtitle': 'Account Top up',
        };
      case TransactionType.withdrawal:
        return {
          'icon': CupertinoIcons.arrow_down,
          'color': const Color(0xff9B51E0),
          'title': 'Withdraw',
          'subtitle': 'Bank Withdrawal',
        };
      case TransactionType.transfer:
        return {
          'icon': CupertinoIcons.arrow_up_right,
          'color': const Color(0xff219653),
          'title': 'Send',
          'subtitle': 'Fund Transfer',
        };
      case TransactionType.receive:
        return {
          'icon': CupertinoIcons.arrow_down_left,
          'color': const Color(0xff219653),
          'title': 'Received',
          'subtitle': 'Fund Received',
        };
      case TransactionType.gift:
        return {
          'icon': NaijaImpactIcons.handshake,
          'color': const Color(0xfff2994a),
          'title': 'Gift',
          'subtitle': 'Gift Sent',
        };
      case TransactionType.coursePurchase:
        return {
          'icon': NaijaImpactIcons.learn,
          'color': const Color(0xff2F80ED),
          'title': 'Course Purchase',
          'subtitle': 'Course Purchase',
        };
      case TransactionType.courseSale:
        return {
          'icon': NaijaImpactIcons.learn,
          'color': const Color(0xff219653),
          'title': 'Course Sale',
          'subtitle': 'Course Sale',
        };
      default:
        return {
          'icon': CupertinoIcons.circle,
          'color': Colors.grey,
          'title': 'Transaction',
          'subtitle': 'Unknown',
        };
    }
  }

  Widget _buildDuesSection(ColorScheme theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(
              CupertinoIcons.doc_text,
              size: 48,
              color: theme.onSurfaceVariant,
            ),
            16.toVert,
            AppText(
              text: 'No dues yet',
              fontSize: 16,
              color: theme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }

  Widget _transactionType({
    required String transactionType,
    required IconData transactionIcon,
    required ColorScheme theme,
    required VoidCallback onTap,
    Color? color,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: theme.surfaceContainer,
            borderRadius: BorderRadius.circular(8),
            // border: Border.all(width: 0.3, color: theme.outlineVariant),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(transactionIcon, color: color, size: 24),
                4.toVert,
                AppText(text: transactionType, fontSize: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onDepositTap() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => BlocProvider.value(
        value: context.read<WalletBloc>(),
        child: const DepositBottomSheet(),
      ),
    );
  }

  void _onSendTap() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => BlocProvider.value(
        value: context.read<WalletBloc>(),
        child: const SendBottomSheet(),
      ),
    );
  }

  void _onWithdrawTap() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => BlocProvider.value(
        value: context.read<WalletBloc>(),
        child: const WithdrawBottomSheet(),
      ),
    );
  }
}
