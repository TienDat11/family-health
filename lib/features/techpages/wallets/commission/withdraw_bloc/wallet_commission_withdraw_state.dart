part of 'wallet_commission_withdraw_bloc.dart';

class WalletCommissionWithdrawState extends BaseBlocState {
  final List<UserBankEntity> banks;
  UserBankEntity? bankSelected;

  WalletCommissionWithdrawState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.banks = const [],
    this.bankSelected,
  });

  factory WalletCommissionWithdrawState.initialize() {
    return WalletCommissionWithdrawState(isInitialLoading: true);
  }

  WalletCommissionWithdrawState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<UserBankEntity>? banks,
    UserBankEntity? bankSelected,
  }) {
    return WalletCommissionWithdrawState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      banks: banks ?? this.banks,
      bankSelected: bankSelected ?? this.bankSelected,
    );
  }
}
