part of 'wait_payment_order_bloc.dart';

class WaitPaymentOrderState extends BaseBlocState {
  final OrderStatus tabSelected;
  final List<TechnicianOrderEntity> entities;

  WaitPaymentOrderState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.tabSelected = OrderStatus.all,
    this.entities = const [],
  });

  factory WaitPaymentOrderState.initialize() {
    return WaitPaymentOrderState(isInitialLoading: true);
  }

  WaitPaymentOrderState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderStatus? tabSelected,
    List<TechnicianOrderEntity>? entities,
    bool? hasReachedEnd,
  }) {
    return WaitPaymentOrderState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      tabSelected: tabSelected ?? this.tabSelected,
      entities: entities ?? this.entities,
    );
  }
}
