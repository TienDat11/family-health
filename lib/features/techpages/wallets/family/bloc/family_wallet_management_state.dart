part of 'family_wallet_management_bloc.dart';

class FamilyWalletManagementState extends BaseBlocState {
  final List<UserBankEntity> banks;
  UserBankEntity? bankSelected;

  FamilyWalletManagementState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.banks = const [],
    this.bankSelected,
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
  }) {
    return FamilyWalletManagementState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      banks: banks ?? this.banks,
      bankSelected: bankSelected ?? this.bankSelected,
    );
  }
}
