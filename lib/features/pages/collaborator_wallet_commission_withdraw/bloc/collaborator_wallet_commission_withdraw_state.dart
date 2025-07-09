part of 'collaborator_wallet_commission_withdraw_bloc.dart';

class CollaboratorWalletCommissionWithdrawState extends BaseBlocState {
  final List<UserBankEntity> banks;
  UserBankEntity? bankSelected;

  CollaboratorWalletCommissionWithdrawState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.banks = const [],
    this.bankSelected,
  });

  factory CollaboratorWalletCommissionWithdrawState.initialize() {
    return CollaboratorWalletCommissionWithdrawState(isInitialLoading: true);
  }

  CollaboratorWalletCommissionWithdrawState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<UserBankEntity>? banks,
    UserBankEntity? bankSelected,
  }) {
    return CollaboratorWalletCommissionWithdrawState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      banks: banks ?? this.banks,
      bankSelected: bankSelected ?? this.bankSelected,
    );
  }
} 