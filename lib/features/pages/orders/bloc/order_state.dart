part of 'order_bloc.dart';

class OrderState extends BaseBlocState {
  final OrderStatus tabSelected;
  final Map<OrderStatus, List<OrderEntity>> mapEntities;

  final Map<OrderStatus, bool> hasReachedEndMap;

  List<OrderEntity> get entities {
    return mapEntities[tabSelected] ?? [];
  }

  OrderState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.tabSelected = OrderStatus.all,
    this.mapEntities = const {},
    this.hasReachedEndMap = const {},
  });

  factory OrderState.initialize() {
    return OrderState(isInitialLoading: true);
  }

  OrderState mapWithMapEntities({
    Map<OrderStatus, List<OrderEntity>>? mapEntities,
  }) {
    return OrderState(
      isLoading: isLoading,
      isInitialLoading: isInitialLoading,
      errorMessage: errorMessage,
      tabSelected: tabSelected,
      mapEntities: mapEntities ?? this.mapEntities,
      hasReachedEndMap: hasReachedEndMap,
    );
  }

  OrderState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderStatus? tabSelected,
    List<OrderEntity>? entities,
    bool? hasReachedEnd,
  }) {
    Map<OrderStatus, bool> newReachEndMap = Map.of(hasReachedEndMap);
    Map<OrderStatus, List<OrderEntity>> newEntities = Map.of(mapEntities);
    if (hasReachedEnd != null) {
      newReachEndMap[tabSelected ?? this.tabSelected] = hasReachedEnd;
    }

    if (entities != null) {
      newEntities[tabSelected ?? this.tabSelected] = entities;
    }

    return OrderState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      tabSelected: tabSelected ?? this.tabSelected,
      mapEntities: newEntities,
      hasReachedEndMap: newReachEndMap,
    );
  }
}
