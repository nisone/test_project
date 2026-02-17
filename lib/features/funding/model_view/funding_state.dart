part of 'funding_bloc.dart';

@freezed
sealed class FundingState with _$FundingState {
  const factory FundingState({
    // Funding list
    @Default([]) List<FundingModel> fundings,
    @Default(CommonStateStatus.initial) CommonStateStatus listStatus,
    @Default(false) bool hasReachedMax,
    @Default(0) int currentPage,

    // Single funding detail
    @Default(null) FundingModel? selectedFunding,
    @Default(CommonStateStatus.initial) CommonStateStatus detailStatus,

    // Categories
    @Default([]) List<FundingCategoryModel> categories,
    @Default([]) List<FundingCategoryModel> searchedCategories,
    @Default(false) bool isSearchingCategories,
    @Default(CommonStateStatus.initial) CommonStateStatus categoriesStatus,

    // Funding transactions
    @Default([]) List<FundingTransactionModel> transactions,
    @Default(CommonStateStatus.initial) CommonStateStatus transactionsStatus,

    // Action loading states
    @Default(false) bool isCreating,
    @Default(false) bool isUpdating,
    @Default(false) bool isDeleting,
    @Default(false) bool isContributing,

    // Validation error messages
    @Default(null) String? titleError,
    @Default(null) String? categoryError,
    @Default(null) String? goalAmountError,
    @Default(null) String? impactError,
    @Default(null) String? descriptionError,
    @Default(null) String? coverImageError,

    // Validation state
    @Default(false) bool showErrorMessage,

    // Error message
    @Default(null) String? failureMessage,
  }) = _FundingState;
}
