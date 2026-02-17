import 'dart:collection';
import 'dart:developer';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/features/wallet/model/transaction_model.dart';
import 'package:naija_impact/features/wallet/model/wallet_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Failure class for wallet operations
class WalletFailure {
  const WalletFailure(this.message);
  final String message;
}

abstract interface class WalletRepo {
  TaskEither<WalletFailure, WalletModel> getWallet(String userId);

  TaskEither<WalletFailure, List<TransactionModel>> getTransactions({
    required String userId,
    int limit = 20,
    int offset = 0,
  });

  TaskEither<WalletFailure, TransactionModel> createTopUpTransaction(
    HashMap<String, dynamic> data,
  );

  TaskEither<WalletFailure, TransactionModel> createWithdrawalTransaction(
    HashMap<String, dynamic> data,
  );

  TaskEither<WalletFailure, TransactionModel> transferToUser(
    HashMap<String, dynamic> data,
  );

  TaskEither<WalletFailure, List<Map<String, dynamic>>> searchUsersByUsername(
    String username,
  );

  TaskEither<WalletFailure, bool> verifyPin({
    required String userId,
    required String pin,
  });

  TaskEither<WalletFailure, bool> hasPin(String userId);

  TaskEither<WalletFailure, void> createPin({
    required String userId,
    required String pin,
  });
}

/// Repository for wallet operations
@Injectable(as: WalletRepo)
class WalletRepository implements WalletRepo {
  WalletRepository(this._client);

  final SupabaseClient _client;

  /// Get the current user's wallet
  @override
  TaskEither<WalletFailure, WalletModel> getWallet(String userId) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from('user_wallet')
            .select()
            .eq('user_id', userId)
            .maybeSingle();

        if (response == null) {
          // Create wallet if it doesn't exist
          final newWallet = await _client
              .from('user_wallet')
              .insert({'user_id': userId})
              .select()
              .single();
          return WalletModel.fromJson(newWallet);
        }

        return WalletModel.fromJson(response);
      },
      (error, stackTrace) => WalletFailure(
        error is PostgrestException
            ? error.message
            : 'Failed to fetch wallet: $error',
      ),
    );
  }

  /// Get user's transactions with pagination
  @override
  TaskEither<WalletFailure, List<TransactionModel>> getTransactions({
    required String userId,
    int limit = 20,
    int offset = 0,
  }) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from('transactions')
            .select('''
              *,
              other_user:users!other_user_id(
                id,
                username,
                fullname,
                profile_image_url
              )
            ''')
            .eq('user_id', userId)
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return (response as List)
            .map((e) => TransactionModel.fromJson(e as Map<String, dynamic>))
            .toList();
      },
      (error, stackTrace) => WalletFailure(
        error is PostgrestException
            ? error.message
            : 'Failed to fetch transactions: $error',
      ),
    );
  }

  /// Create a topup transaction (pending status, will be updated by webhook)
  @override
  TaskEither<WalletFailure, TransactionModel> createTopUpTransaction(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        final amount = data['amount'];
        final reference = data['reference'];
        final status = data['status'];
        final type = data['type'];
        final response = await _client
            .from('transactions')
            .insert({
              'amount': amount,
              'type': type,
              'status': status,
              'ref': reference,
            })
            .select()
            .single();

        return TransactionModel.fromJson(response);
      },
      (error, stackTrace) => WalletFailure(
        error is PostgrestException
            ? error.message
            : 'Failed to create topup transaction: $error',
      ),
    );
  }

  /// Create a withdrawal transaction
  /// The actual withdrawal is processed by the Supabase Edge Function
  @override
  TaskEither<WalletFailure, TransactionModel> createWithdrawalTransaction(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        final amount = data['amount'];
        final reference = data['reference'];
        final accountName = data['account_name'];
        final accountNumber = data['account_number'];
        final bankCode = data['bank_code'];
        final bankName = data['bank_name'];

        final response = await _client
            .from('transactions')
            .insert({
              'amount': amount,
              'type': 'withdrawal',
              'status': TransactionStatus
                  .pending
                  .name, // Trigger will deduct from wallet
              'ref': reference,
              'account_name': accountName,
              'account_number': accountNumber,
              'bank_code': bankCode,
              'bank_name': bankName,
            })
            .select()
            .single();

        return TransactionModel.fromJson(response);
      },
      (error, stackTrace) => WalletFailure(
        error is PostgrestException
            ? error.message
            : 'Failed to create withdrawal transaction: $error',
      ),
    );
  }

  /// Transfer funds to another user by username.
  /// Creates two transactions: 'transfer' for sender and 'receive' for
  /// recipient.
  @override
  TaskEither<WalletFailure, TransactionModel> transferToUser(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        final senderUserId = data['senderUserId'];
        final recipientUserId = data['recipientUserId'];
        final amount = data['amount'];
        final reference = data['reference'];

        if (recipientUserId == null) {
          throw Exception('Recipient user ID is required');
        }

        if (recipientUserId == senderUserId) {
          throw Exception('Cannot transfer to yourself');
        }

        // Create sender transaction (deducts from wallet via trigger)
        final senderTransaction = {
          'user_id': senderUserId,
          'amount': amount,
          'type': TransactionType.transfer.name,
          'status': TransactionStatus.success.name,
          'ref': reference,
          'other_user_id': recipientUserId,
        };
        final recipientTransaction = {
          'user_id': recipientUserId,
          'amount': amount,
          'type': TransactionType.receive.name,
          'status': TransactionStatus.success.name,
          'ref': '${reference}_receive',
          'other_user_id': senderUserId,
        };
        final transactions = [senderTransaction, recipientTransaction];
        final response = await _client
            .from('transactions')
            .insert(transactions)
            .select('''
              *,
              other_user:users!other_user_id(
                id,
                username,
                fullname,
                profile_image_url
              )
            ''');

        final userTransaction = response
            .where((e) => e['ref'] == reference)
            .first;

        return TransactionModel.fromJson(userTransaction);
      },
      (error, stackTrace) {
        log('transfer error', error: error, stackTrace: stackTrace);
        return WalletFailure(
          error is PostgrestException
              ? error.message
              : error is Exception
              ? error.toString().replaceFirst('Exception: ', '')
              : 'Failed to transfer funds: $error',
        );
      },
    );
  }

  /// Search users by username (for transfer recipient selection)
  @override
  TaskEither<WalletFailure, List<Map<String, dynamic>>> searchUsersByUsername(
    String query,
  ) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from('users')
            .select('id, username, fullname, profile_image_url')
            .ilike('username', '%$query%')
            .limit(10);

        return (response as List).cast<Map<String, dynamic>>();
      },
      (error, stackTrace) => WalletFailure(
        error is PostgrestException
            ? error.message
            : 'Failed to search users: $error',
      ),
    );
  }

  /// Verify user PIN for secure operations using bcrypt via RPC
  @override
  TaskEither<WalletFailure, bool> verifyPin({
    required String userId,
    required String pin,
  }) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client.rpc<bool>(
          'verify_user_pin',
          params: {
            'p_user_id': userId,
            'p_pin': pin,
          },
        );

        return response;
      },
      (error, stackTrace) => WalletFailure(
        error is PostgrestException
            ? error.message
            : error is Exception
                ? error.toString().replaceFirst('Exception: ', '')
                : 'Failed to verify PIN: $error',
      ),
    );
  }

  /// Check if user has a PIN set using RPC
  @override
  TaskEither<WalletFailure, bool> hasPin(String userId) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client.rpc<bool>(
          'has_user_pin',
          params: {'p_user_id': userId},
        );

        return response;
      },
      (error, stackTrace) => WalletFailure(
        error is PostgrestException
            ? error.message
            : 'Failed to check PIN status: $error',
      ),
    );
  }

  /// Create a PIN for the user using bcrypt via RPC
  @override
  TaskEither<WalletFailure, void> createPin({
    required String userId,
    required String pin,
  }) {
    return TaskEither.tryCatch(
      () async {
        await _client.rpc<void>(
          'upsert_user_pin',
          params: {
            'p_user_id': userId,
            'p_pin': pin,
          },
        );
      },
      (error, stackTrace) => WalletFailure(
        error is PostgrestException
            ? error.message
            : 'Failed to create PIN: $error',
      ),
    );
  }
}
