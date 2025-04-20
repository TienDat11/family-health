part of 'voucher_list_bloc.dart';

class VoucherListState extends BaseBlocState {
  final List<UserVoucherEntity> userVoucherEntity; 
  final List<VoucherEntity> voucherEntity; 
  final AccumulateEntity? accumulate;

  VoucherListState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.userVoucherEntity = const [],
    this.voucherEntity = const [],

    this.accumulate,
  });

  factory VoucherListState.initialize() {
    return VoucherListState(isInitialLoading: true);
  }

  VoucherListState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<UserVoucherEntity>? userVoucherEntity,
    List<VoucherEntity>? voucherEntity,
    AccumulateEntity? accumulate,
  }) {
    return VoucherListState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      userVoucherEntity: userVoucherEntity ?? this.userVoucherEntity,
      voucherEntity: voucherEntity ?? this.voucherEntity,
      accumulate: accumulate ?? this.accumulate,
    );
  }
}
