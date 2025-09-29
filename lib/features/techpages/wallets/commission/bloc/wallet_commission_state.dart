part of 'wallet_commission_bloc.dart';

class WalletCommissionState extends BaseBlocState {
  final AccumulateCommissionStatisticEntity? statistic;
  final List<CommissionLayerEntity> tiers;
  final List<CommissionTierEntity> tiers_2;
  final UserType? role;

  WalletCommissionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.statistic,
    this.tiers = const [],
    this.tiers_2 = const [],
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
    List<CommissionLayerEntity>? tiers,
    List<CommissionTierEntity>? tiers_2,
    UserType? role,
  }) {
    return WalletCommissionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      statistic: statistic ?? this.statistic,
      tiers: tiers ?? this.tiers,
      tiers_2: tiers_2 ?? this.tiers_2,
      role: role ?? this.role,
    );
  }
}
