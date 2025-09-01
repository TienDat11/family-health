part of 'collaborator_wallet_commission_management_bloc.dart';

class CollaboratorWalletCommissionManagementState extends BaseBlocState {
  final AccumulateCommissionStatisticEntity? statistic;

  // NEW:
  final List<CommissionTierEntity> tiers;
  final UserType? role;

  CollaboratorWalletCommissionManagementState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.statistic,
    this.tiers = const [],
    this.role,
  });

  factory CollaboratorWalletCommissionManagementState.initialize() {
    return CollaboratorWalletCommissionManagementState(isInitialLoading: true);
  }

  CollaboratorWalletCommissionManagementState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    AccumulateCommissionStatisticEntity? statistic,
    List<CommissionTierEntity>? tiers,
    UserType? role,
  }) {
    return CollaboratorWalletCommissionManagementState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      statistic: statistic ?? this.statistic,
      tiers: tiers ?? this.tiers,
      role: role ?? this.role,
    );
  }
}
