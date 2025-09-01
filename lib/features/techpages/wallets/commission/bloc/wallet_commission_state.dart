part of 'wallet_commission_bloc.dart';

class WalletCommissionState extends BaseBlocState {
  final AccumulateCommissionStatisticEntity? statistic;

  // NEW:
  final List<CommissionTierEntity> tiers;
  final UserType? role;

  WalletCommissionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.statistic,
    this.tiers = const [],
    this.role,
  });

  factory WalletCommissionState.initialize() {
    return WalletCommissionState(isInitialLoading: true);
  }

  WalletCommissionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    AccumulateCommissionStatisticEntity? statistic,
    List<CommissionTierEntity>? tiers,
    UserType? role,
  }) {
    return WalletCommissionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      statistic: statistic ?? this.statistic,
      tiers: tiers ?? this.tiers,
      role: role ?? this.role,
    );
  }
}
