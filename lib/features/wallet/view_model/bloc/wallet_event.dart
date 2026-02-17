part of 'wallet_bloc.dart';

@freezed
sealed class WalletEvent with _$WalletEvent {
  const factory WalletEvent.loadWallet() = _LoadWallet;

  const factory WalletEvent.topUp({
    required BuildContext context,
    required double amount,
  }) = _TopUp;

  const factory WalletEvent.withdraw(HashMap<String, dynamic> data) = _Withdraw;

  const factory WalletEvent.searchUsers({
    required String query,
  }) = _SearchUsers;

  const factory WalletEvent.transfer(HashMap<String, dynamic> data) = _Transfer;

  const factory WalletEvent.clearMessages() = _ClearMessages;

  const factory WalletEvent.checkHasPin() = _CheckHasPin;

  const factory WalletEvent.createPin({
    required String pin,
  }) = _CreatePin;

  const factory WalletEvent.verifyPinAndWithdraw({
    required String pin,
    required HashMap<String, dynamic> withdrawalData,
  }) = _VerifyPinAndWithdraw;

  const factory WalletEvent.verifyPinAndTransfer({
    required String pin,
    required HashMap<String, dynamic> transferData,
  }) = _VerifyPinAndTransfer;

  const factory WalletEvent.verifyPinAndContribute({
    required String pin,
    required String fundingId,
    required FundingType fundingType,
    required double amount,
    required VoidCallback onSuccess,
    required Function(String) onError,
  }) = _VerifyPinAndContribute;
}
