part of 'voucher_list_bloc.dart';

class VoucherListState extends BaseBlocState {
  final List<VoucherEntity> entities;

  VoucherListState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.entities = const [],
  });

  factory VoucherListState.initialize() {
    return VoucherListState(isInitialLoading: true);
  }

  VoucherListState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<VoucherEntity>? entities,
  }) {
    return VoucherListState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entities: entities ?? this.entities,
    );
  }
}
