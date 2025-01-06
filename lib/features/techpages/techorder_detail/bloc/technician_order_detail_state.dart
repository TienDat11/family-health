part of 'technician_order_detail_bloc.dart';

class TechnicianOrderDetailState extends BaseBlocState {
  final OrderEntity? entity;
  final UserModel? client;

  TechnicianOrderDetailState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.entity,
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
    UserModel? client,
  }) {
    return TechnicianOrderDetailState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      client: client ?? this.client,
    );
  }
}
