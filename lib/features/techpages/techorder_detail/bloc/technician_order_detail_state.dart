part of 'technician_order_detail_bloc.dart';

class TechnicianOrderDetailState extends BaseBlocState {
  final OrderEntity? entity;
  final TechnicianOrderEntity? technicianOrder;
  final UserModel? client;

  TechnicianOrderDetailState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.entity,
    this.technicianOrder,
    this.client,
  });

  factory TechnicianOrderDetailState.initialize() {
    return TechnicianOrderDetailState(isInitialLoading: true);
  }

  TechnicianOrderDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderEntity? entity,
    TechnicianOrderEntity? technicianOrder,
    UserModel? client,
  }) {
    return TechnicianOrderDetailState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      technicianOrder: technicianOrder ?? this.technicianOrder,
      client: client ?? this.client,
    );
  }
}
