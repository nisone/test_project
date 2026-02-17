part of 'wallet_bloc.dart';

@freezed
sealed class WalletState with _$WalletState {
  const factory WalletState({
    WalletModel? wallet,
    @Default(false) bool isLoadingWallet,
    @Default(false) bool isProcessingTransaction,
    @Default([]) List<Map<String, dynamic>> searchedUsers,
    @Default(false) bool isSearchingUsers,
    String? errorMessage,
    String? successMessage,
    // PIN-related state
    @Default(false) bool isCheckingPin,
    @Default(false) bool isCreatingPin,
    @Default(false) bool isVerifyingPin,
    bool? hasPin,
    @Default(false) bool pinVerified,
  }) = _WalletState;
}
