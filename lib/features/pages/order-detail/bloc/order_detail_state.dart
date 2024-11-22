part of 'order_detail_bloc.dart';

class OrderDetailState extends BaseBlocState {
  final OrderEntity? entity;
  final AddressEntity? address;

  OrderDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entity,
    this.address,
  });

  factory OrderDetailState.initialize() {
    return OrderDetailState(isInitialLoading: true);
  }

  OrderDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderEntity? entity,
    AddressEntity? address,
  }) {
    return OrderDetailState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      address: address ?? this.address,
    );
  }
}
