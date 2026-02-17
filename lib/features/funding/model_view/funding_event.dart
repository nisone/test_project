part of 'funding_bloc.dart';

@freezed
class FundingEvent with _$FundingEvent {
  // Fetch fundings list (paginated)
  const factory FundingEvent.getFundings({
    @Default(false) bool refresh,
    String? categoryId,
  }) = _GetFundings;

  // Fetch fundings by type (paginated)
  const factory FundingEvent.getFundingsByType({
    required FundingType fundingType,
    @Default(false) bool refresh,
    String? categoryId,
  }) = _GetFundingsByType;

  // Fetch single funding detail
  const factory FundingEvent.getFunding(
    String id, {
    Function(FundingModel?)? onSuccess,
  }) = _GetFunding;

  // Create funding
  const factory FundingEvent.createFunding(
    HashMap<String, dynamic> data, {
    Function(FundingModel)? onSuccess,
  }) = _CreateFunding;

  // Update funding
  const factory FundingEvent.updateFunding(
    String id,
    HashMap<String, dynamic> data, {
    Function(FundingModel)? onSuccess,
  }) = _UpdateFunding;

  // Delete funding
  const factory FundingEvent.deleteFunding(
    String id, {
    Function()? onSuccess,
  }) = _DeleteFunding;

  // Contribute to funding
  const factory FundingEvent.contributeTo({
    required String fundingId,
    required FundingType fundingType,
    required double amount,
    required String reference,
    Function(FundingTransactionModel)? onSuccess,
  }) = _ContributeTo;

  // Contribute to funding with wallet (deducts from wallet, credits creator)
  const factory FundingEvent.contributeWithWallet({
    required String fundingId,
    required FundingType fundingType,
    required double amount,
    Function(FundingTransactionModel)? onSuccess,
    Function(String)? onError,
  }) = _ContributeWithWallet;

  // Fetch categories
  const factory FundingEvent.getCategories() = _GetCategories;

  // Fetch funding transactions
  const factory FundingEvent.getFundingTransactions({
    required String fundingId,
    @Default(false) bool refresh,
  }) = _GetFundingTransactions;

  // Fetch user's funding transactions
  const factory FundingEvent.getUserFundingTransactions({
    @Default(false) bool refresh,
  }) = _GetUserFundingTransactions;

  // Search categories
  const factory FundingEvent.searchCategories(String query) = _SearchCategories;

  // ==================== Validation Events ====================

  // Validate title
  const factory FundingEvent.validateTitle(String title) = _ValidateTitle;

  // Validate category
  const factory FundingEvent.validateCategory(String category) =
      _ValidateCategory;

  // Validate goal amount
  const factory FundingEvent.validateGoalAmount(String goalAmount) =
      _ValidateGoalAmount;

  // Validate impact
  const factory FundingEvent.validateImpact(String impact) = _ValidateImpact;

  // Validate description
  const factory FundingEvent.validateDescription(String description) =
      _ValidateDescription;

  // Validate cover image
  const factory FundingEvent.validateCoverImage(String? coverImageUrl) =
      _ValidateCoverImage;

  // Set show error message flag
  const factory FundingEvent.setShowErrorMessage() = _SetShowErrorMessage;

  // Clear all validation errors
  const factory FundingEvent.clearValidationErrors() = _ClearValidationErrors;
}
