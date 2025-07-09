part of 'collaborator_wallet_commission_management_bloc.dart';

class CollaboratorWalletCommissionManagementState extends BaseBlocState {
  AccumulateCommissionStatisticEntity? statistic;

  CollaboratorWalletCommissionManagementState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.statistic,
  });

  factory CollaboratorWalletCommissionManagementState.initialize() {
    return CollaboratorWalletCommissionManagementState(isInitialLoading: true);
  }

  CollaboratorWalletCommissionManagementState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    AccumulateCommissionStatisticEntity? statistic,
  }) {
    return CollaboratorWalletCommissionManagementState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      statistic: statistic ?? this.statistic,
    );
  }
} 