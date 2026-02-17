import 'dart:collection';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:naija_impact/core/api/constants.dart';
import 'package:naija_impact/core/enum/app_enum.dart';
import 'package:naija_impact/features/funding/model/funding_category_model.dart';
import 'package:naija_impact/features/funding/model/funding_model.dart';
import 'package:naija_impact/features/funding/model/funding_transaction_model.dart';
import 'package:naija_impact/features/funding/repo/funding_repo.dart';
import 'package:naija_impact/features/funding/view/pagination/funding_campaigns_pagination.dart';
import 'package:naija_impact/core/validation/funding_validator.dart';
import 'package:naija_impact/features/funding/view/pagination/funding_projects_pagination.dart';

part 'funding_event.dart';
part 'funding_state.dart';
part 'funding_bloc.freezed.dart';

@injectable
class FundingBloc extends Bloc<FundingEvent, FundingState> {
  FundingBloc(
    this._fundingRepo,
    this.fundingCampaignsPagination,
    this.fundingProjectsPagination,
  ) : super(const FundingState()) {
    _registerEventHandlers();
  }

  final FundingRepo _fundingRepo;
  final FundingCampaignsPagination fundingCampaignsPagination;
  final FundingProjectsPagination fundingProjectsPagination;

  void _registerEventHandlers() {
    // Fetch fundings
    on<_GetFundings>(_onGetFundings, transformer: droppable());
    on<_GetFundingsByType>(_onGetFundingsByType, transformer: droppable());
    on<_GetFunding>(_onGetFunding, transformer: restartable());

    // CRUD operations
    on<_CreateFunding>(_onCreateFunding, transformer: droppable());
    on<_UpdateFunding>(_onUpdateFunding, transformer: droppable());
    on<_DeleteFunding>(_onDeleteFunding, transformer: droppable());

    // Contributions
    on<_ContributeTo>(_onContributeTo, transformer: droppable());
    on<_ContributeWithWallet>(_onContributeWithWallet, transformer: droppable());

    // Categories
    on<_GetCategories>(_onGetCategories, transformer: droppable());
    on<_SearchCategories>(_onSearchCategories, transformer: restartable());

    // Transactions
    on<_GetFundingTransactions>(
      _onGetFundingTransactions,
      transformer: droppable(),
    );
    on<_GetUserFundingTransactions>(
      _onGetUserFundingTransactions,
      transformer: droppable(),
    );

    // Validation events
    on<_ValidateTitle>(_onValidateTitle);
    on<_ValidateCategory>(_onValidateCategory);
    on<_ValidateGoalAmount>(_onValidateGoalAmount);
    on<_ValidateImpact>(_onValidateImpact);
    on<_ValidateDescription>(_onValidateDescription);
    on<_ValidateCoverImage>(_onValidateCoverImage);
    on<_SetShowErrorMessage>(_onSetShowErrorMessage);
    on<_ClearValidationErrors>(_onClearValidationErrors);
  }

  // ==================== Fetch Fundings ====================

  Future<void> _onGetFundings(
    _GetFundings event,
    Emitter<FundingState> emit,
  ) async {
    // If refreshing, reset pagination
    final offset = event.refresh
        ? 0
        : state.currentPage * DatabaseConstants.pageSize;

    if (event.refresh) {
      emit(
        state.copyWith(
          listStatus: CommonStateStatus.loading,
          hasReachedMax: false,
          currentPage: 0,
        ),
      );
    } else if (state.hasReachedMax) {
      return;
    } else {
      emit(state.copyWith(listStatus: CommonStateStatus.loading));
    }

    final result = _fundingRepo.getFundings(
      offset: offset,
      categoryId: event.categoryId,
    );

    await result.match(
      (failure) => emit(
        state.copyWith(
          listStatus: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (fundings) {
        final hasReachedMax = fundings.length < DatabaseConstants.pageSize;
        final updatedFundings = event.refresh
            ? fundings
            : [...state.fundings, ...fundings];

        emit(
          state.copyWith(
            listStatus: CommonStateStatus.success,
            fundings: updatedFundings,
            hasReachedMax: hasReachedMax,
            currentPage: event.refresh ? 1 : state.currentPage + 1,
          ),
        );
      },
    ).run();
  }

  Future<void> _onGetFundingsByType(
    _GetFundingsByType event,
    Emitter<FundingState> emit,
  ) async {
    // If refreshing, reset pagination
    final offset = event.refresh
        ? 0
        : state.currentPage * DatabaseConstants.pageSize;

    if (event.refresh) {
      emit(
        state.copyWith(
          listStatus: CommonStateStatus.loading,
          hasReachedMax: false,
          currentPage: 0,
        ),
      );
    } else if (state.hasReachedMax) {
      return;
    } else {
      emit(state.copyWith(listStatus: CommonStateStatus.loading));
    }

    final result = _fundingRepo.getFundingsByType(
      fundingType: event.fundingType,
      offset: offset,
      categoryId: event.categoryId,
    );

    await result.match(
      (failure) => emit(
        state.copyWith(
          listStatus: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (fundings) {
        final hasReachedMax = fundings.length < DatabaseConstants.pageSize;
        final updatedFundings = event.refresh
            ? fundings
            : [...state.fundings, ...fundings];

        emit(
          state.copyWith(
            listStatus: CommonStateStatus.success,
            fundings: updatedFundings,
            hasReachedMax: hasReachedMax,
            currentPage: event.refresh ? 1 : state.currentPage + 1,
          ),
        );
      },
    ).run();
  }

  Future<void> _onGetFunding(
    _GetFunding event,
    Emitter<FundingState> emit,
  ) async {
    emit(state.copyWith(detailStatus: CommonStateStatus.loading));

    final result = _fundingRepo.getFunding(event.id);

    await result.match(
      (failure) => emit(
        state.copyWith(
          detailStatus: CommonStateStatus.failure,
          failureMessage: failure.message,
        ),
      ),
      (funding) {
        event.onSuccess?.call(funding);
        emit(
          state.copyWith(
            detailStatus: CommonStateStatus.success,
            selectedFunding: funding,
          ),
        );
      },
    ).run();
  }

  // ==================== CRUD Operations ====================

  Future<void> _onCreateFunding(
    _CreateFunding event,
    Emitter<FundingState> emit,
  ) async {
    emit(state.copyWith(isCreating: true));

    final result = _fundingRepo.createFunding(event.data);

    await result.match(
      (failure) => emit(
        state.copyWith(
          isCreating: false,
          failureMessage: failure.message,
        ),
      ),
      (funding) {
        event.onSuccess?.call(funding);
        // Clear validation errors on success
        emit(
          state.copyWith(
            isCreating: false,
            fundings: [funding, ...state.fundings],
            titleError: null,
            categoryError: null,
            goalAmountError: null,
            impactError: null,
            descriptionError: null,
            coverImageError: null,
            showErrorMessage: false,
          ),
        );
      },
    ).run();
  }

  Future<void> _onUpdateFunding(
    _UpdateFunding event,
    Emitter<FundingState> emit,
  ) async {
    emit(state.copyWith(isUpdating: true));

    final result = _fundingRepo.updateFunding(event.id, event.data);

    await result.match(
      (failure) => emit(
        state.copyWith(
          isUpdating: false,
          failureMessage: failure.message,
        ),
      ),
      (funding) {
        event.onSuccess?.call(funding);
        // Update in the list
        final updatedFundings = state.fundings.map((f) {
          return f.id == funding.id ? funding : f;
        }).toList();

        emit(
          state.copyWith(
            isUpdating: false,
            fundings: updatedFundings,
            selectedFunding: state.selectedFunding?.id == funding.id
                ? funding
                : null,
            titleError: null,
            categoryError: null,
            goalAmountError: null,
            impactError: null,
            descriptionError: null,
            coverImageError: null,
            showErrorMessage: false,
          ),
        );
      },
    ).run();
  }

  Future<void> _onDeleteFunding(
    _DeleteFunding event,
    Emitter<FundingState> emit,
  ) async {
    emit(state.copyWith(isDeleting: true));

    final result = _fundingRepo.deleteFunding(event.id);

    await result.match(
      (failure) => emit(
        state.copyWith(
          isDeleting: false,
          failureMessage: failure.message,
        ),
      ),
      (_) {
        event.onSuccess?.call();
        // Remove from the list
        final updatedFundings = state.fundings
            .where((f) => f.id != event.id)
            .toList();

        emit(
          state.copyWith(
            isDeleting: false,
            fundings: updatedFundings,
            selectedFunding: state.selectedFunding?.id == event.id
                ? null
                : state.selectedFunding,
          ),
        );
      },
    ).run();
  }

  // ==================== Contributions ====================

  Future<void> _onContributeTo(
    _ContributeTo event,
    Emitter<FundingState> emit,
  ) async {
    emit(state.copyWith(isContributing: true));

    final result = _fundingRepo.contributeTo(
      fundingId: event.fundingId,
      fundingType: event.fundingType,
      amount: event.amount,
      reference: event.reference,
    );

    await result.match(
      (failure) => emit(
        state.copyWith(
          isContributing: false,
          failureMessage: failure.message,
        ),
      ),
      (transaction) {
        event.onSuccess?.call(transaction);
        emit(state.copyWith(isContributing: false));
      },
    ).run();
  }

  Future<void> _onContributeWithWallet(
    _ContributeWithWallet event,
    Emitter<FundingState> emit,
  ) async {
    emit(state.copyWith(isContributing: true, failureMessage: null));

    final result = await _fundingRepo.contributeWithWallet(
      fundingId: event.fundingId,
      fundingType: event.fundingType,
      amount: event.amount,
    );

    await result.match(
      (failure) {
        event.onError?.call(failure.message);
        emit(
          state.copyWith(
            isContributing: false,
            failureMessage: failure.message,
          ),
        );
      },
      (transaction) {
        event.onSuccess?.call(transaction);
        emit(state.copyWith(isContributing: false));
      },
    ).run();
  }

  // ==================== Categories ====================

  Future<void> _onSearchCategories(
    _SearchCategories event,
    Emitter<FundingState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(state.copyWith(
        searchedCategories: [],
        isSearchingCategories: false,
      ));
      return;
    }

    emit(state.copyWith(isSearchingCategories: true));

    // Filter categories locally based on query
    final query = event.query.toLowerCase();
    final filtered = state.categories.where((category) {
      return category.name.toLowerCase().contains(query);
    }).toList();

    // If no local results and we haven't loaded categories yet, fetch them
    if (filtered.isEmpty && state.categories.isEmpty) {
      final result = _fundingRepo.getCategories();
      await result.match(
        (failure) => emit(
          state.copyWith(
            isSearchingCategories: false,
            failureMessage: failure.message,
          ),
        ),
        (categories) {
          final newlyFiltered = categories.where((category) {
            return category.name.toLowerCase().contains(query);
          }).toList();
          emit(
            state.copyWith(
              categories: categories,
              searchedCategories: newlyFiltered,
              isSearchingCategories: false,
            ),
          );
        },
      ).run();
    } else {
      emit(state.copyWith(
        searchedCategories: filtered,
        isSearchingCategories: false,
      ));
    }
  }

  Future<void> _onGetCategories(
    _GetCategories event,
    Emitter<FundingState> emit,
  ) async {
    emit(state.copyWith(categoriesStatus: CommonStateStatus.loading));

    final result = _fundingRepo.getCategories();

    await result
        .match(
          (failure) => emit(
            state.copyWith(
              categoriesStatus: CommonStateStatus.failure,
              failureMessage: failure.message,
            ),
          ),
          (categories) => emit(
            state.copyWith(
              categoriesStatus: CommonStateStatus.success,
              categories: categories,
              searchedCategories: categories,
            ),
          ),
        )
        .run();
  }

  // ==================== Transactions ====================

  Future<void> _onGetFundingTransactions(
    _GetFundingTransactions event,
    Emitter<FundingState> emit,
  ) async {
    if (event.refresh) {
      emit(state.copyWith(transactionsStatus: CommonStateStatus.loading));
    }

    final result = _fundingRepo.getFundingTransactions(
      fundingId: event.fundingId,
    );

    await result
        .match(
          (failure) => emit(
            state.copyWith(
              transactionsStatus: CommonStateStatus.failure,
              failureMessage: failure.message,
            ),
          ),
          (transactions) => emit(
            state.copyWith(
              transactionsStatus: CommonStateStatus.success,
              transactions: transactions,
            ),
          ),
        )
        .run();
  }

  Future<void> _onGetUserFundingTransactions(
    _GetUserFundingTransactions event,
    Emitter<FundingState> emit,
  ) async {
    if (event.refresh) {
      emit(state.copyWith(transactionsStatus: CommonStateStatus.loading));
    }

    final result = _fundingRepo.getUserFundingTransactions();

    await result
        .match(
          (failure) => emit(
            state.copyWith(
              transactionsStatus: CommonStateStatus.failure,
              failureMessage: failure.message,
            ),
          ),
          (transactions) => emit(
            state.copyWith(
              transactionsStatus: CommonStateStatus.success,
              transactions: transactions,
            ),
          ),
        )
        .run();
  }

  // ==================== Validation ====================

  void _onValidateTitle(
    _ValidateTitle event,
    Emitter<FundingState> emit,
  ) {
    final error = FundingValidator.validateTitle(event.title);
    emit(state.copyWith(titleError: error));
  }

  void _onValidateCategory(
    _ValidateCategory event,
    Emitter<FundingState> emit,
  ) {
    final error = FundingValidator.validateCategory(event.category);
    emit(state.copyWith(categoryError: error));
  }

  void _onValidateGoalAmount(
    _ValidateGoalAmount event,
    Emitter<FundingState> emit,
  ) {
    final error = FundingValidator.validateGoalAmount(event.goalAmount);
    emit(state.copyWith(goalAmountError: error));
  }

  void _onValidateImpact(
    _ValidateImpact event,
    Emitter<FundingState> emit,
  ) {
    final error = FundingValidator.validateImpact(event.impact);
    emit(state.copyWith(impactError: error));
  }

  void _onValidateDescription(
    _ValidateDescription event,
    Emitter<FundingState> emit,
  ) {
    final error = FundingValidator.validateDescription(event.description);
    emit(state.copyWith(descriptionError: error));
  }

  void _onValidateCoverImage(
    _ValidateCoverImage event,
    Emitter<FundingState> emit,
  ) {
    final error = FundingValidator.validateCoverImage(event.coverImageUrl);
    emit(state.copyWith(coverImageError: error));
  }

  void _onSetShowErrorMessage(
    _SetShowErrorMessage event,
    Emitter<FundingState> emit,
  ) {
    emit(state.copyWith(showErrorMessage: true));
  }

  void _onClearValidationErrors(
    _ClearValidationErrors event,
    Emitter<FundingState> emit,
  ) {
    emit(
      state.copyWith(
        titleError: null,
        categoryError: null,
        goalAmountError: null,
        impactError: null,
        descriptionError: null,
        coverImageError: null,
        showErrorMessage: false,
        failureMessage: null,
      ),
    );
  }
}
