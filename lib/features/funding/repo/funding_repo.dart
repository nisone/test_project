import 'dart:collection';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/error/failure.dart';
import 'package:naija_impact/features/funding/model/funding_category_model.dart';
import 'package:naija_impact/features/funding/model/funding_model.dart';
import 'package:naija_impact/features/funding/model/funding_transaction_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Abstract interface for funding repository operations
abstract interface class FundingRepo {
  /// Get paginated list of all fundings
  TaskEither<Failure, List<FundingModel>> getFundings({
    int limit = DatabaseConstants.pageSize,
    int offset = 0,
    String? categoryId,
  });

  /// Get paginated list of fundings by type (project or campaign)
  TaskEither<Failure, List<FundingModel>> getFundingsByType({
    required FundingType fundingType,
    int limit = DatabaseConstants.pageSize,
    int offset = 0,
    String? categoryId,
  });

  /// Get a single funding by ID
  TaskEither<Failure, FundingModel> getFunding(String id);

  /// Create a new funding
  TaskEither<Failure, FundingModel> createFunding(
    HashMap<String, dynamic> data,
  );

  /// Update an existing funding
  TaskEither<Failure, FundingModel> updateFunding(
    String id,
    HashMap<String, dynamic> data,
  );

  /// Delete a funding
  TaskEither<Failure, Unit> deleteFunding(String id);

  /// Contribute to a funding (create a funding transaction)
  TaskEither<Failure, FundingTransactionModel> contributeTo({
    required String fundingId,
    required FundingType fundingType,
    required double amount,
    required String reference,
  });

  /// Contribute to a funding using wallet (deducts from contributor, credits creator)
  TaskEither<Failure, FundingTransactionModel> contributeWithWallet({
    required String fundingId,
    required FundingType fundingType,
    required double amount,
  });

  /// Get all funding categories
  TaskEither<Failure, List<FundingCategoryModel>> getCategories();

  /// Get funding transactions for a specific funding
  TaskEither<Failure, List<FundingTransactionModel>> getFundingTransactions({
    required String fundingId,
    int limit = DatabaseConstants.pageSize,
    int offset = 0,
  });

  /// Get user's funding transactions
  TaskEither<Failure, List<FundingTransactionModel>>
      getUserFundingTransactions({
    int limit = DatabaseConstants.pageSize,
    int offset = 0,
  });
}

@Injectable(as: FundingRepo)
class FundingRepoImpl implements FundingRepo {
  FundingRepoImpl({required SupabaseClient client}) : _client = client;

  final SupabaseClient _client;

  String? get _currentUserId => _client.auth.currentUser?.id;

  @override
  TaskEither<Failure, List<FundingModel>> getFundings({
    int limit = DatabaseConstants.pageSize,
    int offset = 0,
    String? categoryId,
  }) {
    return TaskEither.tryCatch(
      () async {
        var query = _client
            .from(DatabaseConstants.fundingDetailView)
            .select();

        if (categoryId != null) {
          query = query.eq('category_id', categoryId);
        }

        final response = await query
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return (response as List)
            .map((e) => FundingModel.fromJson(e as Map<String, dynamic>))
            .toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<FundingModel>> getFundingsByType({
    required FundingType fundingType,
    int limit = DatabaseConstants.pageSize,
    int offset = 0,
    String? categoryId,
  }) {
    return TaskEither.tryCatch(
      () async {
        final typeValue =
            fundingType == FundingType.project ? 'project' : 'campaign';

        var query = _client
            .from(DatabaseConstants.fundingDetailView)
            .select()
            .eq('funding_type', typeValue);

        if (categoryId != null) {
          query = query.eq('category_id', categoryId);
        }

        final response = await query
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return (response as List)
            .map((e) => FundingModel.fromJson(e as Map<String, dynamic>))
            .toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, FundingModel> getFunding(String id) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.fundingDetailView)
            .select()
            .eq('id', id)
            .single();

        return FundingModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, FundingModel> createFunding(
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        // Insert into the funding table
        final insertResponse = await _client
            .from(DatabaseConstants.fundingTable)
            .insert({
              ...data,
              'user_id': _currentUserId,
            })
            .select('id')
            .single();

        final fundingId = insertResponse['id'] as String;

        // Fetch from detail view to get computed fields
        final response = await _client
            .from(DatabaseConstants.fundingDetailView)
            .select()
            .eq('id', fundingId)
            .single();

        return FundingModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, FundingModel> updateFunding(
    String id,
    HashMap<String, dynamic> data,
  ) {
    return TaskEither.tryCatch(
      () async {
        // Update the funding table
        await _client
            .from(DatabaseConstants.fundingTable)
            .update(data)
            .eq('id', id)
            .eq('user_id', _currentUserId!);

        // Fetch from detail view to get computed fields
        final response = await _client
            .from(DatabaseConstants.fundingDetailView)
            .select()
            .eq('id', id)
            .single();

        return FundingModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, Unit> deleteFunding(String id) {
    return TaskEither.tryCatch(
      () async {
        await _client
            .from(DatabaseConstants.fundingTable)
            .delete()
            .eq('id', id)
            .eq('user_id', _currentUserId!);

        return unit;
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, FundingTransactionModel> contributeTo({
    required String fundingId,
    required FundingType fundingType,
    required double amount,
    required String reference,
  }) {
    return TaskEither.tryCatch(
      () async {
        final typeValue =
            fundingType == FundingType.project ? 'project' : 'campaign';

        final response = await _client
            .from(DatabaseConstants.fundingTransactionsTable)
            .insert({
              'funding_id': fundingId,
              'funding_type': typeValue,
              'amount': amount,
              'reference': reference,
              'transaction_status': 'pending',
            })
            .select()
            .single();

        return FundingTransactionModel.fromJson(response);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<FundingCategoryModel>> getCategories() {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.fundingCategoriesTable)
            .select()
            .order('name');

        return (response as List)
            .map(
              (e) =>
                  FundingCategoryModel.fromJson(e as Map<String, dynamic>),
            )
            .toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<FundingTransactionModel>> getFundingTransactions({
    required String fundingId,
    int limit = DatabaseConstants.pageSize,
    int offset = 0,
  }) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.fundingTransactionsTable)
            .select()
            .eq('funding_id', fundingId)
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return (response as List)
            .map(
              (e) => FundingTransactionModel.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, FundingTransactionModel> contributeWithWallet({
    required String fundingId,
    required FundingType fundingType,
    required double amount,
  }) {
    return TaskEither.tryCatch(
      () async {
        final typeValue =
            fundingType == FundingType.project ? 'project' : 'campaign';

        final response = await _client.rpc<Map<String, dynamic>>(
          'contribute_to_funding_with_wallet',
          params: {
            'p_funding_id': fundingId,
            'p_amount': amount,
            'p_funding_type': typeValue,
          },
        );

        if (response == null) {
          throw Exception('Failed to process contribution');
        }

        // Fetch the created funding transaction
        final transactionResponse = await _client
            .from(DatabaseConstants.fundingTransactionsTable)
            .select()
            .eq('reference', response['reference'] as String)
            .single();

        return FundingTransactionModel.fromJson(transactionResponse);
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }

  @override
  TaskEither<Failure, List<FundingTransactionModel>>
      getUserFundingTransactions({
    int limit = DatabaseConstants.pageSize,
    int offset = 0,
  }) {
    return TaskEither.tryCatch(
      () async {
        final response = await _client
            .from(DatabaseConstants.fundingTransactionsTable)
            .select()
            .eq('user_id', _currentUserId!)
            .order('created_at', ascending: false)
            .range(offset, offset + limit - 1);

        return (response as List)
            .map(
              (e) => FundingTransactionModel.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList();
      },
      (error, stackTrace) => Failure.unknown(
        message: handleException(error),
        stackTrace: stackTrace,
      ),
    );
  }
}
