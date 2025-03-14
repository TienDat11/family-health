part of 'wallet_commission_bloc.dart';

class WalletCommissionState extends BaseBlocState {
  AccumulateCommissionStatisticEntity? statistic;

  WalletCommissionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.statistic,
  });

  factory WalletCommissionState.initialize() {
    return WalletCommissionState(isInitialLoading: true);
  }

  WalletCommissionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    AccumulateCommissionStatisticEntity? statistic,
  }) {
    return WalletCommissionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      statistic: statistic ?? this.statistic,
    );
  }
}
