part of 'voucher_details_bloc.dart';

class VoucherDetailsState extends BaseBlocState {
  final VoucherEntity? entity;

  VoucherDetailsState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.entity
  });

  factory VoucherDetailsState.initialize() {
    return VoucherDetailsState(isInitialLoading: true);
  }

  VoucherDetailsState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    VoucherEntity? entity,
  }) {
    return VoucherDetailsState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
    );
  }
}
