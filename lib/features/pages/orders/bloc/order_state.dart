part of 'order_bloc.dart';

class OrderState extends BaseBlocState {
  final OrderStatus tabSelected;
  final List<OrderEntity> entities;

  OrderState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.tabSelected = OrderStatus.all,
    this.entities = const [],
  });

  factory OrderState.initialize() {
    return OrderState(isInitialLoading: true);
  }

  OrderState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderStatus? tabSelected,
    List<OrderEntity>? entities,
  }) {
    return OrderState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      tabSelected: tabSelected ?? this.tabSelected,
      entities: entities ?? this.entities,
    );
  }
}
