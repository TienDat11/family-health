part of 'wait_payment_detail_order_bloc.dart';

class WaitPaymentDetailOrderState extends BaseBlocState {
  final TechnicianOrderEntity? entity;

  WaitPaymentDetailOrderState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.entity,
  });

  factory WaitPaymentDetailOrderState.initialize() {
    return WaitPaymentDetailOrderState(isInitialLoading: true);
  }

  WaitPaymentDetailOrderState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    TechnicianOrderEntity? entity,
  }) {
    return WaitPaymentDetailOrderState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
    );
  }
}
