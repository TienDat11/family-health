part of 'family_wallet_management_bloc.dart';

class FamilyWalletManagementState extends BaseBlocState {
  final List<UserBankEntity> banks;
  UserBankEntity? bankSelected;
  FhWalletEntity? wallet;
  StatisticTransactionEntity? statistic;

  FamilyWalletManagementState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.banks = const [],
    this.bankSelected,
    this.wallet,
    this.statistic,
  });

  factory FamilyWalletManagementState.initialize() {
    return FamilyWalletManagementState(isInitialLoading: true);
  }

  FamilyWalletManagementState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<UserBankEntity>? banks,
    UserBankEntity? bankSelected,
    FhWalletEntity? wallet,
    StatisticTransactionEntity? statistic,
  }) {
    return FamilyWalletManagementState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      banks: banks ?? this.banks,
      bankSelected: bankSelected ?? this.bankSelected,
      wallet: wallet ?? this.wallet,
      statistic: statistic ?? this.statistic,
    );
  }
}
