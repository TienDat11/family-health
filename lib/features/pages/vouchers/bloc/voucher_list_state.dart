part of 'voucher_list_bloc.dart';

class VoucherListState extends BaseBlocState {
  final List<UserVoucherEntity> entities; 
  final AccumulateEntity? accumulate;

  VoucherListState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.entities = const [],
    this.accumulate,
  });

  factory VoucherListState.initialize() {
    return VoucherListState(isInitialLoading: true);
  }

  VoucherListState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<UserVoucherEntity>? entities,
    AccumulateEntity? accumulate,
  }) {
    return VoucherListState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entities: entities ?? this.entities,
      accumulate: accumulate ?? this.accumulate,
    );
  }
}
