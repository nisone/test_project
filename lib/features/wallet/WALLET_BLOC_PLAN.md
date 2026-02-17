# Wallet Bloc Implementation Plan

## Overview

This document outlines the implementation plan for the wallet feature bloc, which will handle three main actions: **Top-up**, **Withdrawal**, and **Transfer between users**.

---

## Architecture

### State Management Pattern

Use **freezed** for immutable state classes with the following structure:

```
WalletBloc
├── WalletEvent (inputs)
├── WalletState (outputs)
└── WalletRepository (data source)
```

---

## 1. WalletState Definition

```dart
@freezed
class WalletState with _$WalletState {
  const factory WalletState({
    // Wallet data
    WalletModel? wallet,
    @Default([]) List<TransactionModel> transactions,

    // Loading states
    @Default(false) bool isLoadingWallet,
    @Default(false) bool isLoadingTransactions,
    @Default(false) bool isProcessingTransaction,

    // Pagination
    @Default(false) bool hasMoreTransactions,
    @Default(0) int transactionsOffset,

    // PIN states
    @Default(false) bool hasPin,
    @Default(false) bool isPinVerified,

    // User search (for transfers)
    @Default([]) List<Map<String, dynamic>> searchedUsers,
    @Default(false) bool isSearchingUsers,

    // Error/Success messages
    String? errorMessage,
    String? successMessage,
  }) = _WalletState;
}
```

---

## 2. WalletEvent Definition

```dart
@freezed
class WalletEvent with _$WalletEvent {
  // ===== WALLET & TRANSACTIONS =====

  /// Load user's wallet balance
  const factory WalletEvent.loadWallet() = _LoadWallet;

  /// Load transactions (with pagination)
  const factory WalletEvent.loadTransactions({
    @Default(false) bool refresh,
  }) = _LoadTransactions;

  /// Load more transactions (pagination)
  const factory WalletEvent.loadMoreTransactions() = _LoadMoreTransactions;

  // ===== TOP-UP =====

  /// Initiate a top-up transaction
  /// Called after Paystack payment is completed
  const factory WalletEvent.topUp({
    required double amount,
    required String reference,
  }) = _TopUp;

  // ===== WITHDRAWAL =====

  /// Initiate a withdrawal
  /// Requires PIN verification first
  const factory WalletEvent.withdraw({
    required double amount,
    required String accountName,
    required String accountNumber,
    required String bankCode,
    required String bankName,
    required String pin,
  }) = _Withdraw;

  // ===== TRANSFER =====

  /// Search users by username (for transfer recipient)
  const factory WalletEvent.searchUsers({
    required String query,
  }) = _SearchUsers;

  /// Transfer funds to another user
  /// Requires PIN verification
  const factory WalletEvent.transfer({
    required String recipientUsername,
    required double amount,
    required String pin,
  }) = _Transfer;

  // ===== PIN MANAGEMENT =====

  /// Check if user has a PIN set
  const factory WalletEvent.checkHasPin() = _CheckHasPin;

  /// Create a new PIN
  const factory WalletEvent.createPin({
    required String pin,
  }) = _CreatePin;

  /// Verify PIN (for secure operations)
  const factory WalletEvent.verifyPin({
    required String pin,
  }) = _VerifyPin;

  // ===== UTILITY =====

  /// Clear any error/success messages
  const factory WalletEvent.clearMessages() = _ClearMessages;
}
```

---

## 3. Bloc Implementation Structure

```dart
@injectable
class WalletBloc extends Bloc<WalletEvent, WalletState> {
  WalletBloc(this._repository) : super(const WalletState()) {
    // Wallet & Transactions
    on<_LoadWallet>(_onLoadWallet);
    on<_LoadTransactions>(_onLoadTransactions);
    on<_LoadMoreTransactions>(_onLoadMoreTransactions);

    // Top-up
    on<_TopUp>(_onTopUp);

    // Withdrawal
    on<_Withdraw>(_onWithdraw);

    // Transfer
    on<_SearchUsers>(_onSearchUsers);
    on<_Transfer>(_onTransfer);

    // PIN
    on<_CheckHasPin>(_onCheckHasPin);
    on<_CreatePin>(_onCreatePin);
    on<_VerifyPin>(_onVerifyPin);

    // Utility
    on<_ClearMessages>(_onClearMessages);
  }

  final WalletRepository _repository;
  static const _pageSize = 20;
}
```

---

## 4. Event Handler Implementations

### 4.1 Load Wallet
```dart
Future<void> _onLoadWallet(
  _LoadWallet event,
  Emitter<WalletState> emit,
) async {
  emit(state.copyWith(isLoadingWallet: true, errorMessage: null));

  final userId = authProfileNotifier.value!.id;
  final result = await _repository.getWallet(userId).run();

  result.fold(
    (failure) => emit(state.copyWith(
      isLoadingWallet: false,
      errorMessage: failure.message,
    )),
    (wallet) => emit(state.copyWith(
      isLoadingWallet: false,
      wallet: wallet,
    )),
  );
}
```

### 4.2 Top-Up Flow
```dart
Future<void> _onTopUp(
  _TopUp event,
  Emitter<WalletState> emit,
) async {
  emit(state.copyWith(isProcessingTransaction: true, errorMessage: null));

  final result = await _repository.createTopUpTransaction(
    amount: event.amount,
    reference: event.reference,
  ).run();

  result.fold(
    (failure) => emit(state.copyWith(
      isProcessingTransaction: false,
      errorMessage: failure.message,
    )),
    (transaction) {
      emit(state.copyWith(
        isProcessingTransaction: false,
        successMessage: 'Top-up initiated. Waiting for confirmation.',
      ));
      // Reload wallet and transactions
      add(const WalletEvent.loadWallet());
      add(const WalletEvent.loadTransactions(refresh: true));
    },
  );
}
```

### 4.3 Withdrawal Flow
```dart
Future<void> _onWithdraw(
  _Withdraw event,
  Emitter<WalletState> emit,
) async {
  emit(state.copyWith(isProcessingTransaction: true, errorMessage: null));

  final userId = authProfileNotifier.value!.id;

  // First verify PIN
  final pinResult = await _repository.verifyPin(
    userId: userId,
    pin: event.pin,
  ).run();

  final isPinValid = pinResult.fold(
    (failure) {
      emit(state.copyWith(
        isProcessingTransaction: false,
        errorMessage: failure.message,
      ));
      return false;
    },
    (isValid) {
      if (!isValid) {
        emit(state.copyWith(
          isProcessingTransaction: false,
          errorMessage: 'Invalid PIN',
        ));
      }
      return isValid;
    },
  );

  if (!isPinValid) return;

  // Check sufficient balance
  if (state.wallet != null && state.wallet!.total < event.amount) {
    emit(state.copyWith(
      isProcessingTransaction: false,
      errorMessage: 'Insufficient balance',
    ));
    return;
  }

  // Generate unique reference
  final reference = 'WD_${DateTime.now().millisecondsSinceEpoch}_${uuid.v4()}';

  // Create withdrawal transaction
  final result = await _repository.createWithdrawalTransaction(
    amount: event.amount,
    reference: reference,
    accountName: event.accountName,
    accountNumber: event.accountNumber,
    bankCode: event.bankCode,
    bankName: event.bankName,
  ).run();

  result.fold(
    (failure) => emit(state.copyWith(
      isProcessingTransaction: false,
      errorMessage: failure.message,
    )),
    (transaction) {
      emit(state.copyWith(
        isProcessingTransaction: false,
        successMessage: 'Withdrawal initiated successfully',
      ));
      add(const WalletEvent.loadWallet());
      add(const WalletEvent.loadTransactions(refresh: true));
    },
  );
}
```

### 4.4 Transfer Flow
```dart
Future<void> _onTransfer(
  _Transfer event,
  Emitter<WalletState> emit,
) async {
  emit(state.copyWith(isProcessingTransaction: true, errorMessage: null));

  final userId = authProfileNotifier.value!.id;

  // First verify PIN
  final pinResult = await _repository.verifyPin(
    userId: userId,
    pin: event.pin,
  ).run();

  final isPinValid = pinResult.fold(
    (failure) {
      emit(state.copyWith(
        isProcessingTransaction: false,
        errorMessage: failure.message,
      ));
      return false;
    },
    (isValid) {
      if (!isValid) {
        emit(state.copyWith(
          isProcessingTransaction: false,
          errorMessage: 'Invalid PIN',
        ));
      }
      return isValid;
    },
  );

  if (!isPinValid) return;

  // Check sufficient balance
  if (state.wallet != null && state.wallet!.total < event.amount) {
    emit(state.copyWith(
      isProcessingTransaction: false,
      errorMessage: 'Insufficient balance',
    ));
    return;
  }

  // Generate unique reference
  final reference = 'TF_${DateTime.now().millisecondsSinceEpoch}_${uuid.v4()}';

  // Execute transfer
  final result = await _repository.transferToUser(
    senderUserId: userId,
    recipientUsername: event.recipientUsername,
    amount: event.amount,
    reference: reference,
  ).run();

  result.fold(
    (failure) => emit(state.copyWith(
      isProcessingTransaction: false,
      errorMessage: failure.message,
    )),
    (transaction) {
      emit(state.copyWith(
        isProcessingTransaction: false,
        successMessage: 'Transfer successful!',
        searchedUsers: [], // Clear search results
      ));
      add(const WalletEvent.loadWallet());
      add(const WalletEvent.loadTransactions(refresh: true));
    },
  );
}
```

---

## 5. UI Integration Points

### 5.1 Wallet Page (Main Screen)
- Display wallet balance from `state.wallet`
- Show recent transactions from `state.transactions`
- Three action buttons: Deposit, Send, Withdraw

### 5.2 Top-Up Flow
1. User taps "Deposit"
2. Enter amount
3. Open Paystack payment sheet
4. On success: dispatch `WalletEvent.topUp(amount, reference)`
5. Show loading state
6. Display success/error message

### 5.3 Withdrawal Flow
1. User taps "Withdraw"
2. Enter amount
3. Select/Enter bank details (account name, number, bank)
4. Enter PIN
5. Dispatch `WalletEvent.withdraw(...)`
6. Show loading state
7. Display success/error message

### 5.4 Transfer Flow
1. User taps "Send"
2. Search recipient by username
3. Select recipient from results
4. Enter amount
5. Enter PIN
6. Dispatch `WalletEvent.transfer(...)`
7. Show loading state
8. Display success/error message

---

## 6. Files to Create/Modify

### New Files
```
lib/features/wallet/
├── bloc/
│   ├── wallet_bloc.dart        # Main bloc implementation
│   ├── wallet_event.dart       # Event definitions (part of bloc)
│   └── wallet_state.dart       # State definitions (part of bloc)
├── model/
│   ├── wallet_model.dart       ✅ Created
│   ├── transaction_model.dart  ✅ Created
│   └── models.dart             ✅ Created (barrel export)
├── repository/
│   └── wallet_repository.dart  ✅ Created
└── view/
    └── pages/
        ├── wallet_page.dart          # Main wallet screen
        ├── top_up_page.dart          # Top-up amount entry
        ├── withdrawal_page.dart      # Withdrawal form
        ├── transfer_page.dart        # Transfer form with user search
        └── pin_entry_page.dart       # PIN entry dialog/sheet
```

### Files to Remove/Replace
- `lib/features/wallet/view_model/dropsBloc/` - Replace with new bloc

---

## 7. Implementation Order

1. **Generate freezed code** for models
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

2. **Create new bloc files** (wallet_bloc.dart with parts)

3. **Register in DI** - Should auto-register via @injectable

4. **Update wallet_page.dart** to use new bloc

5. **Create sub-pages** for each action (top-up, withdrawal, transfer)

6. **Test each flow** individually

---

## 8. Notes

### Paystack Integration
- Top-up uses Paystack payment sheet (existing `pay_with_paystack` package)
- Withdrawal is processed by Supabase Edge Function `withdraw_funds`
- Webhook handler `update_transaction` updates transaction status

### Security
- All sensitive operations (withdrawal, transfer) require PIN verification
- PIN is stored in `user_pin` table
- RLS policies ensure users can only access their own data

### Real-time Updates (Future Enhancement)
- Consider using Supabase Realtime to listen for transaction status changes
- This would automatically update UI when webhook processes transactions
