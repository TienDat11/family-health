part of 'order_bloc.dart';

class OrderState extends BaseBlocState {
  final OrderStatus tabSelected;
  final Map<OrderStatus, List<OrderEntity>> mapEntities;
  final Map<OrderStatus, List<TechnicianComplainEntity>> mapComplainEntities;
  final Map<OrderStatus, bool> hasReachedEndMap;
  final String searchKeyword;
  final Set<String> cancellingOrderIds;
  final Set<String> cancelledOrderIds;
  final Set<String> usingComboIds;
  final String? successMessage;
  final String? useComboOrderId;
  final int navTick;

  List<OrderEntity> get entities => mapEntities[tabSelected] ?? [];
  List<TechnicianComplainEntity> get complainEntities =>
      mapComplainEntities[tabSelected] ?? [];
  bool get isComplainTab => tabSelected == OrderStatus.complain;

  OrderState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.tabSelected = OrderStatus.all,
    this.mapEntities = const {},
    this.mapComplainEntities = const {},
    this.hasReachedEndMap = const {},
    this.searchKeyword = '',
    Set<String>? cancellingOrderIds,
    Set<String>? cancelledOrderIds,
    Set<String>? usingComboIds,
    this.successMessage,
    this.useComboOrderId,
    this.navTick = 0,
  })  : cancellingOrderIds = cancellingOrderIds ?? const <String>{},
        cancelledOrderIds = cancelledOrderIds ?? const <String>{},
        usingComboIds = usingComboIds ?? const <String>{};

  factory OrderState.initialize() {
    return OrderState(
      isInitialLoading: true,
      tabSelected: OrderStatus.all,
      mapEntities: const {},
      mapComplainEntities: const {},
      hasReachedEndMap: const {},
      searchKeyword: '',
      cancellingOrderIds: const <String>{},
      cancelledOrderIds: const <String>{},
      usingComboIds: const <String>{},
    );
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
      searchKeyword: searchKeyword,
      cancellingOrderIds: cancellingOrderIds,
      cancelledOrderIds: cancelledOrderIds,
      successMessage: successMessage,
      useComboOrderId: useComboOrderId,
      navTick: navTick,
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
    String? searchKeyword,
    Set<String>? cancellingOrderIds,
    Set<String>? cancelledOrderIds,
    Set<String>? usingComboIds,
    String? successMessage,
    String? useComboOrderId,
    int? navTick,
    bool clearErrorMessage = false,
    bool clearSuccessMessage = false,
  }) {
    final effectiveTab = tabSelected ?? this.tabSelected;

    final Map<OrderStatus, bool> newReachEndMap = Map.of(hasReachedEndMap);
    if (hasReachedEnd != null) {
      newReachEndMap[effectiveTab] = hasReachedEnd;
    }

    final Map<OrderStatus, List<OrderEntity>> newEntities = Map.of(mapEntities);
    if (entities != null) {
      newEntities[effectiveTab] = entities;
    }

    final Map<OrderStatus, List<TechnicianComplainEntity>> newComplainEntities =
        Map.of(mapComplainEntities);
    if (complainEntities != null) {
      newComplainEntities[effectiveTab] = complainEntities;
    }

    return OrderState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      tabSelected: effectiveTab,
      mapEntities: newEntities,
      mapComplainEntities: newComplainEntities,
      hasReachedEndMap: newReachEndMap,
      searchKeyword: searchKeyword ?? this.searchKeyword,
      cancellingOrderIds: cancellingOrderIds ?? this.cancellingOrderIds,
      cancelledOrderIds: cancelledOrderIds ?? this.cancelledOrderIds,
      usingComboIds: usingComboIds ?? this.usingComboIds,
      successMessage:
          clearSuccessMessage ? null : (successMessage ?? this.successMessage),
      useComboOrderId: useComboOrderId ?? this.useComboOrderId,
      navTick: navTick ?? this.navTick,
    );
  }
}
