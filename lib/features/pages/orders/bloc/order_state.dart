part of 'order_bloc.dart';

class OrderState extends BaseBlocState {
  final OrderStatus tabSelected;
  final Map<OrderStatus, List<OrderEntity>> mapEntities;
  final Map<OrderStatus, List<TechnicianComplainEntity>> mapComplainEntities;
  final Map<OrderStatus, bool> hasReachedEndMap;

  List<OrderEntity> get entities {
    return mapEntities[tabSelected] ?? [];
  }

  List<TechnicianComplainEntity> get complainEntities {
    return mapComplainEntities[tabSelected] ?? [];
  }

  bool get isComplainTab => tabSelected == OrderStatus.complain;

  OrderState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.tabSelected = OrderStatus.all,
    this.mapEntities = const {},
    this.mapComplainEntities = const {},
    this.hasReachedEndMap = const {},
  });

  factory OrderState.initialize() {
    return OrderState(isInitialLoading: true);
  }

  OrderState mapWithMapEntities({
    Map<OrderStatus, List<OrderEntity>>? mapEntities,
    Map<OrderStatus, List<TechnicianComplainEntity>>? mapComplainEntities,
  }) {
    return OrderState(
      isLoading: isLoading,
      isInitialLoading: isInitialLoading,
      errorMessage: errorMessage,
      tabSelected: tabSelected,
      mapEntities: mapEntities ?? this.mapEntities,
      mapComplainEntities: mapComplainEntities ?? this.mapComplainEntities,
      hasReachedEndMap: hasReachedEndMap,
    );
  }

  OrderState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderStatus? tabSelected,
    List<OrderEntity>? entities,
    List<TechnicianComplainEntity>? complainEntities,
    bool? hasReachedEnd,
  }) {
    Map<OrderStatus, bool> newReachEndMap = Map.of(hasReachedEndMap);
    Map<OrderStatus, List<OrderEntity>> newEntities = Map.of(mapEntities);
    Map<OrderStatus, List<TechnicianComplainEntity>> newComplainEntities = Map.of(mapComplainEntities);
    
    if (hasReachedEnd != null) {
      newReachEndMap[tabSelected ?? this.tabSelected] = hasReachedEnd;
    }

    if (entities != null) {
      newEntities[tabSelected ?? this.tabSelected] = entities;
    }

    if (complainEntities != null) {
      newComplainEntities[tabSelected ?? this.tabSelected] = complainEntities;
    }

    return OrderState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      tabSelected: tabSelected ?? this.tabSelected,
      mapEntities: newEntities,
      mapComplainEntities: newComplainEntities,
      hasReachedEndMap: newReachEndMap,
    );
  }
}
