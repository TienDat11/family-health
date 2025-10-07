part of 'technician_order_bloc.dart';

class TechnicianOrderState extends BaseBlocState {
  final OrderStatus tabSelected;
  final Map<OrderStatus, List<TechnicianOrderEntity>> mapEntities;
  final Map<OrderStatus, bool> hasReachedEndMap;
  final String? search;

  List<TechnicianOrderEntity> get entities {
    return mapEntities[tabSelected] ?? [];
  }

  TechnicianOrderState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.tabSelected = OrderStatus.all,
    this.mapEntities = const {},
    this.hasReachedEndMap = const {},
    this.search,
  });

  factory TechnicianOrderState.initialize() {
    return TechnicianOrderState(isInitialLoading: true);
  }

  TechnicianOrderState mapWithMapEntities({
    Map<OrderStatus, List<TechnicianOrderEntity>>? mapEntities,
  }) {
    return TechnicianOrderState(
      isLoading: isLoading,
      isInitialLoading: isInitialLoading,
      errorMessage: errorMessage,
      tabSelected: tabSelected,
      mapEntities: mapEntities ?? this.mapEntities,
      hasReachedEndMap: hasReachedEndMap,
      search: search,
    );
  }

  TechnicianOrderState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderStatus? tabSelected,
    List<TechnicianOrderEntity>? entities,
    bool? hasReachedEnd,
    String? search,
  }) {
    Map<OrderStatus, bool> newReachEndMap = Map.of(hasReachedEndMap);
    Map<OrderStatus, List<TechnicianOrderEntity>> newEntities =
        Map.of(mapEntities);
    if (hasReachedEnd != null) {
      newReachEndMap[tabSelected ?? this.tabSelected] = hasReachedEnd;
    }
    if (entities != null) {
      newEntities[tabSelected ?? this.tabSelected] = entities;
    }
    return TechnicianOrderState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      tabSelected: tabSelected ?? this.tabSelected,
      mapEntities: newEntities,
      hasReachedEndMap: newReachEndMap,
      search: search ?? this.search,
    );
  }
}
