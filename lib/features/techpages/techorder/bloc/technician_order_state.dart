part of 'technician_order_bloc.dart';

class TechnicianOrderState extends BaseBlocState {
  final OrderStatus tabSelected;
  final List<TechnicianOrderEntity> entities;
  final Map<OrderStatus, List<TechnicianOrderEntity>> mapEntities;
  final Map<OrderStatus, int> pageByStatus;
  final Map<OrderStatus, bool> hasMoreByStatus;
  final Map<OrderStatus, DateTime?> anchorByStatus;
  final Map<OrderStatus, Set<String>> seenIdsByStatus;
  final bool isLoadingMore;
  final String? search;

  TechnicianOrderState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.tabSelected = OrderStatus.ordered,
    this.entities = const [],
    this.mapEntities = const {},
    this.pageByStatus = const {},
    this.hasMoreByStatus = const {},
    this.anchorByStatus = const {},
    this.seenIdsByStatus = const {},
    this.isLoadingMore = false,
    this.search,
  });

  factory TechnicianOrderState.initialize() {
    return TechnicianOrderState(isInitialLoading: true);
  }

  TechnicianOrderState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderStatus? tabSelected,
    List<TechnicianOrderEntity>? entities,
    Map<OrderStatus, List<TechnicianOrderEntity>>? mapEntities,
    Map<OrderStatus, int>? pageByStatus,
    Map<OrderStatus, bool>? hasMoreByStatus,
    Map<OrderStatus, DateTime?>? anchorByStatus,
    Map<OrderStatus, Set<String>>? seenIdsByStatus,
    bool? isLoadingMore,
    String? search,
  }) {
    return TechnicianOrderState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      tabSelected: tabSelected ?? this.tabSelected,
      entities: entities ?? this.entities,
      mapEntities: mapEntities ?? this.mapEntities,
      pageByStatus: pageByStatus ?? this.pageByStatus,
      hasMoreByStatus: hasMoreByStatus ?? this.hasMoreByStatus,
      anchorByStatus: anchorByStatus ?? this.anchorByStatus,
      seenIdsByStatus: seenIdsByStatus ?? this.seenIdsByStatus,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      search: search ?? this.search,
    );
  }
}
