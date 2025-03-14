part of 'wallet_commission_technician_bloc.dart';

class WalletCommissionTechnicianState extends BaseBlocState {
  List<AccumulateHistoryEntity> histories;
  DateTime? datetime;
  String? status;

  WalletCommissionTechnicianState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.histories = const [],
    this.datetime,
    this.status,
  });

  factory WalletCommissionTechnicianState.initialize() {
    return WalletCommissionTechnicianState(isInitialLoading: true);
  }

  WalletCommissionTechnicianState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    String? status,
    DateTime? datetime,
    List<AccumulateHistoryEntity>? histories,
  }) {
    return WalletCommissionTechnicianState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
      datetime: datetime ?? this.datetime,
      histories: histories ?? this.histories,
    );
  }
}
