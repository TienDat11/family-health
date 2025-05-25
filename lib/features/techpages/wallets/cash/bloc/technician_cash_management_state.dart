part of 'technician_cash_management_bloc.dart';

class TechnicianCashManagementState extends BaseBlocState {
  List<UserBankEntity>? banks;
  StatisticTransactionEntity? statistic;

  TechnicianCashManagementState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.banks,
    this.statistic,
  });

  factory TechnicianCashManagementState.initialize() {
    return TechnicianCashManagementState(isInitialLoading: true);
  }

  TechnicianCashManagementState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<UserBankEntity>? banks,
    StatisticTransactionEntity? statistic,
  }) {
    return TechnicianCashManagementState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      banks: banks ?? this.banks,
      statistic: statistic ?? this.statistic,
    );
  }
}
