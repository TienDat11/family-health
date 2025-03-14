part of 'wallet_commission_customer_bloc.dart';

class WalletCommissionCustomerState extends BaseBlocState {
  List<AccumulateHistoryEntity> histories;
  DateTime? datetime;
  String? status;

  WalletCommissionCustomerState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.status,
    this.datetime,
    this.histories = const [],
  });

  factory WalletCommissionCustomerState.initialize() {
    return WalletCommissionCustomerState(isInitialLoading: true);
  }

  WalletCommissionCustomerState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    String? status,
    DateTime? datetime,
    List<AccumulateHistoryEntity>? histories,
  }) {
    return WalletCommissionCustomerState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      status: status ?? this.status,
      datetime: datetime ?? this.datetime,
      errorMessage: errorMessage ?? this.errorMessage,
      histories: histories ?? this.histories,
    );
  }
}
