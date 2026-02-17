import 'dart:collection';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/di/dependency_injection.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/features/funding/model/funding_model.dart';
import 'package:naija_impact/features/funding/repo/funding_repo.dart';
import 'package:naija_impact/features/wallet/model/transaction_model.dart';
import 'package:naija_impact/features/wallet/model/wallet_model.dart';
import 'package:naija_impact/features/wallet/repository/wallet_repository.dart';
import 'package:naija_impact/features/wallet/view/pagination/transactions_pagination.dart';
import 'package:pay_with_paystack/pay_with_paystack.dart';
import 'package:uuid/uuid.dart';

part 'wallet_bloc.freezed.dart';
part 'wallet_event.dart';
part 'wallet_state.dart';

@injectable
class WalletBloc extends Bloc<WalletEvent, WalletState> {
  WalletBloc(this._repository, {required this.transactionsPagination})
    : super(const WalletState()) {
    on<_LoadWallet>(_onLoadWallet);
    on<_TopUp>(_onTopUp);
    on<_Withdraw>(_onWithdraw);
    on<_SearchUsers>(_onSearchUsers);
    on<_Transfer>(_onTransfer);
    on<_ClearMessages>(_onClearMessages);
    on<_CheckHasPin>(_onCheckHasPin);
    on<_CreatePin>(_onCreatePin);
    on<_VerifyPinAndWithdraw>(_onVerifyPinAndWithdraw);
    on<_VerifyPinAndTransfer>(_onVerifyPinAndTransfer);
    on<_VerifyPinAndContribute>(_onVerifyPinAndContribute);
  }

  final WalletRepo _repository;
  final TransactionsPagination transactionsPagination;
  static const _pageSize = 20;

  String get _userId => authProfileNotifier.value!.id;

  Future<void> _onLoadWallet(
    _LoadWallet event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isLoadingWallet: true, errorMessage: null));

    final result = await _repository.getWallet(_userId).run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoadingWallet: false,
          errorMessage: failure.message,
        ),
      ),
      (wallet) => emit(
        state.copyWith(
          isLoadingWallet: false,
          wallet: wallet,
        ),
      ),
    );
  }

  Future<void> _onTopUp(
    _TopUp event,
    Emitter<WalletState> emit,
  ) async {
    String callbackUrl = 'https://naijaimpact.app/paystack';
    bool isTransactionCompleted = false;
    emit(state.copyWith(isProcessingTransaction: true, errorMessage: null));
    // Use uuid package for truly unique reference (PayWithPayStack's generator may cache)
    final uniqueTransRef =
        'TUP_${const Uuid().v4()}_${DateTime.now().millisecondsSinceEpoch}';
    debugPrint('Generated transaction reference: $uniqueTransRef');
    await PayWithPayStack().now(
      context: event.context,
      secretKey: dotenv.get('PAYSTACK_SECRET_KEY'),
      customerEmail: authProfileNotifier.value!.email,
      reference: uniqueTransRef,
      callbackUrl: callbackUrl,
      currency: 'NGN',
      paymentChannel: ['mobile_money', 'card', 'ussd', 'bank_transfer'],
      amount: event.amount,
      transactionCompleted: (data) {
        debugPrint('Transaction completed: $data');
        isTransactionCompleted = true;
      },
      transactionNotCompleted: (data) {
        debugPrint('Transaction not completed: $data');
        isTransactionCompleted = false;
      },
    );
    await Future.delayed(const Duration(seconds: 1), () {});
    if (isTransactionCompleted) {
      final transaction = await getPaystackTransaction(
        uniqueTransRef,
      ).then((result) => result['data'] as Map<String, dynamic>);
      final result = _repository.createTopUpTransaction(
        HashMap.from({
          'amount': event.amount,
          'type': TransactionType.topup.name,
          'status': transaction['status'] == 'success'
              ? TransactionStatus.success.name
              : transaction['status'] == 'pending'
              ? TransactionStatus.pending.name
              : TransactionStatus.failed.name,
          'ref': transaction['reference'],
        }),
      );

      await result.match(
        (failure) => emit(
          state.copyWith(
            isProcessingTransaction: false,
            errorMessage: failure.message,
          ),
        ),
        (transaction) {
          emit(
            state.copyWith(
              isProcessingTransaction: false,
              successMessage: 'Top-up initiated. Waiting for confirmation.',
            ),
          );
          add(const WalletEvent.loadWallet());
        },
      ).run();
    } else {
      emit(
        state.copyWith(
          isProcessingTransaction: false,
          errorMessage: 'Transaction not completed',
        ),
      );
    }
  }

  Future<void> _onWithdraw(
    _Withdraw event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isProcessingTransaction: true, errorMessage: null));
    final data = event.data;
    final amount = data['amount'] as double;
    // Check sufficient balance
    if (state.wallet != null && state.wallet!.total < amount) {
      emit(
        state.copyWith(
          isProcessingTransaction: false,
          errorMessage: 'Insufficient balance',
        ),
      );
      return;
    }

    final reference =
        'WD_${DateTime.now().millisecondsSinceEpoch}_${const Uuid().v4()}';

    final result = await _repository
        .createWithdrawalTransaction(
          HashMap.from({
            'amount': amount,
            'reference': reference,
            'accountName': data['accountName'],
            'accountNumber': data['accountNumber'],
            'bankCode': data['bankCode'],
            'bankName': data['bankName'],
          }),
        )
        .run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isProcessingTransaction: false,
          errorMessage: failure.message,
        ),
      ),
      (transaction) {
        emit(
          state.copyWith(
            isProcessingTransaction: false,
            successMessage: 'Withdrawal initiated successfully',
          ),
        );
        add(const WalletEvent.loadWallet());
      },
    );
  }

  Future<void> _onSearchUsers(
    _SearchUsers event,
    Emitter<WalletState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(state.copyWith(searchedUsers: [], isSearchingUsers: false));
      return;
    }

    emit(state.copyWith(isSearchingUsers: true));

    final result = await _repository.searchUsersByUsername(event.query).run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isSearchingUsers: false,
          errorMessage: failure.message,
        ),
      ),
      (users) => emit(
        state.copyWith(
          isSearchingUsers: false,
          searchedUsers: users,
        ),
      ),
    );
  }

  Future<void> _onTransfer(
    _Transfer event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isProcessingTransaction: true, errorMessage: null));
    final data = event.data;
    final amount = data['amount'] as double;
    // Check sufficient balance
    if (state.wallet != null && state.wallet!.total < amount) {
      emit(
        state.copyWith(
          isProcessingTransaction: false,
          errorMessage: 'Insufficient balance',
        ),
      );
      return;
    }

    final reference =
        'TF_${DateTime.now().millisecondsSinceEpoch}_${const Uuid().v4()}';

    final result = await _repository
        .transferToUser(
          HashMap.from({
            'senderUserId': _userId,
            'recipientUserId': data['recipientUserId'],
            'amount': amount,
            'reference': reference,
          }),
        )
        .run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isProcessingTransaction: false,
          errorMessage: failure.message,
        ),
      ),
      (transaction) {
        emit(
          state.copyWith(
            isProcessingTransaction: false,
            successMessage: 'Transfer successful!',
            searchedUsers: [],
          ),
        );
        add(const WalletEvent.loadWallet());
      },
    );
  }

  void _onClearMessages(
    _ClearMessages event,
    Emitter<WalletState> emit,
  ) {
    emit(
      state.copyWith(
        errorMessage: null,
        successMessage: null,
        pinVerified: false,
      ),
    );
  }

  Future<void> _onCheckHasPin(
    _CheckHasPin event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isCheckingPin: true, errorMessage: null));

    final result = await _repository.hasPin(_userId).run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isCheckingPin: false,
          errorMessage: failure.message,
        ),
      ),
      (hasPin) => emit(
        state.copyWith(
          isCheckingPin: false,
          hasPin: hasPin,
        ),
      ),
    );
  }

  Future<void> _onCreatePin(
    _CreatePin event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isCreatingPin: true, errorMessage: null));

    final result = await _repository
        .createPin(
          userId: _userId,
          pin: event.pin,
        )
        .run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isCreatingPin: false,
          errorMessage: failure.message,
        ),
      ),
      (_) => emit(
        state.copyWith(
          isCreatingPin: false,
          hasPin: true,
          successMessage: 'PIN created successfully',
        ),
      ),
    );
  }

  Future<void> _onVerifyPinAndWithdraw(
    _VerifyPinAndWithdraw event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isVerifyingPin: true, errorMessage: null));

    // First verify the PIN
    final verifyResult = await _repository
        .verifyPin(
          userId: _userId,
          pin: event.pin,
        )
        .run();

    final isValid = verifyResult.fold(
      (failure) {
        emit(
          state.copyWith(
            isVerifyingPin: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (isValid) {
        if (!isValid) {
          emit(
            state.copyWith(
              isVerifyingPin: false,
              errorMessage: 'Invalid PIN',
            ),
          );
        }
        return isValid;
      },
    );

    if (!isValid) return;

    // PIN verified, now process the withdrawal
    emit(
      state.copyWith(
        isVerifyingPin: false,
        pinVerified: true,
        isProcessingTransaction: true,
      ),
    );

    final data = event.withdrawalData;
    final amount = data['amount'] as double;

    // Check sufficient balance
    if (state.wallet != null && state.wallet!.total < amount) {
      emit(
        state.copyWith(
          isProcessingTransaction: false,
          errorMessage: 'Insufficient balance',
        ),
      );
      return;
    }

    final reference =
        'WD_${DateTime.now().millisecondsSinceEpoch}_${const Uuid().v4()}';

    final result = await _repository
        .createWithdrawalTransaction(
          HashMap.from({
            'amount': amount,
            'reference': reference,
            'account_name': data['accountName'],
            'account_number': data['accountNumber'],
            'bank_code': data['bankCode'],
            'bank_name': data['bankName'],
          }),
        )
        .run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isProcessingTransaction: false,
          errorMessage: failure.message,
        ),
      ),
      (transaction) {
        emit(
          state.copyWith(
            isProcessingTransaction: false,
            successMessage: 'Withdrawal initiated successfully',
          ),
        );
        add(const WalletEvent.loadWallet());
      },
    );
  }

  Future<void> _onVerifyPinAndTransfer(
    _VerifyPinAndTransfer event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isVerifyingPin: true, errorMessage: null));

    // First verify the PIN
    final verifyResult = await _repository
        .verifyPin(
          userId: _userId,
          pin: event.pin,
        )
        .run();

    final isValid = verifyResult.fold(
      (failure) {
        emit(
          state.copyWith(
            isVerifyingPin: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (isValid) {
        if (!isValid) {
          emit(
            state.copyWith(
              isVerifyingPin: false,
              errorMessage: 'Invalid PIN',
            ),
          );
        }
        return isValid;
      },
    );

    if (!isValid) return;

    // PIN verified, now process the transfer
    emit(
      state.copyWith(
        isVerifyingPin: false,
        pinVerified: true,
        isProcessingTransaction: true,
      ),
    );

    final data = event.transferData;
    final amount = data['amount'] as double;

    // Check sufficient balance
    if (state.wallet != null && state.wallet!.total < amount) {
      emit(
        state.copyWith(
          isProcessingTransaction: false,
          errorMessage: 'Insufficient balance',
        ),
      );
      return;
    }

    final reference =
        'TF_${DateTime.now().millisecondsSinceEpoch}_${const Uuid().v4()}';

    final result = await _repository
        .transferToUser(
          HashMap.from({
            'senderUserId': _userId,
            'recipientUserId': data['recipientUserId'],
            'amount': amount,
            'reference': reference,
          }),
        )
        .run();

    result.fold(
      (failure) => emit(
        state.copyWith(
          isProcessingTransaction: false,
          errorMessage: failure.message,
        ),
      ),
      (transaction) {
        emit(
          state.copyWith(
            isProcessingTransaction: false,
            successMessage: 'Transfer successful!',
            searchedUsers: [],
          ),
        );
        add(const WalletEvent.loadWallet());
      },
    );
  }

  Future<void> _onVerifyPinAndContribute(
    _VerifyPinAndContribute event,
    Emitter<WalletState> emit,
  ) async {
    emit(state.copyWith(isVerifyingPin: true, errorMessage: null));

    // First verify the PIN
    final verifyResult = await _repository
        .verifyPin(
          userId: _userId,
          pin: event.pin,
        )
        .run();

    final isValid = verifyResult.fold(
      (failure) {
        emit(
          state.copyWith(
            isVerifyingPin: false,
            errorMessage: failure.message,
          ),
        );
        return false;
      },
      (isValid) {
        if (!isValid) {
          emit(
            state.copyWith(
              isVerifyingPin: false,
              errorMessage: 'Invalid PIN',
            ),
          );
        }
        return isValid;
      },
    );

    if (!isValid) {
      event.onError('Invalid PIN');
      return;
    }

    // PIN verified, now process the contribution
    emit(
      state.copyWith(
        isVerifyingPin: false,
        pinVerified: true,
        isProcessingTransaction: true,
      ),
    );

    // Get FundingRepo via getIt
    final fundingRepo = getIt<FundingRepo>();

    final result = await fundingRepo
        .contributeWithWallet(
          fundingId: event.fundingId,
          fundingType: event.fundingType,
          amount: event.amount,
        )
        .run();

    result.fold(
      (failure) {
        event.onError(failure.message);
        emit(
          state.copyWith(
            isProcessingTransaction: false,
            errorMessage: failure.message,
          ),
        );
      },
      (transaction) {
        event.onSuccess();
        emit(
          state.copyWith(
            isProcessingTransaction: false,
            successMessage: 'Contribution successful!',
          ),
        );
        add(const WalletEvent.loadWallet());
      },
    );
  }
}

Future<Map<String, dynamic>> getPaystackTransaction(
  String uniqueTransRef,
) async {
  try {
    final response = await getIt<Dio>().get(
      'https://api.paystack.co/transaction/verify/$uniqueTransRef',
      options: Options(
        headers: {
          'Authorization': 'Bearer ${dotenv.get('PAYSTACK_SECRET_KEY')}',
        },
      ),
    );
    if (response.statusCode == 200) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception('Failed to get paystack transaction');
    }
  } catch (e) {
    throw Exception('Failed to get paystack transaction');
  }
}
