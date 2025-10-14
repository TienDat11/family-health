part of 'order_detail_bloc.dart';

class OrderDetailState extends BaseBlocState {
  final OrderEntity? entity;
  final AddressEntity? address;
  final int totalBeforePrice;
  final int promotionPrice;
  final int surchargePrice;
  final int depositPrice;
  final bool isReorderLoading;
  final List<CartEntity> reorderCartEntities;

  OrderDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entity,
    this.address,
    this.totalBeforePrice = 0,
    this.promotionPrice = 0,
    this.surchargePrice = 0,
    this.depositPrice = 0,
    this.isReorderLoading = false,
    this.reorderCartEntities = const [],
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
    int? totalBeforePrice,
    int? promotionPrice,
    int? surchargePrice,
    int? depositPrice,
    bool? isReorderLoading,
    List<CartEntity>? reorderCartEntities,
  }) {
    return OrderDetailState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      address: address ?? this.address,
      totalBeforePrice: totalBeforePrice ?? this.totalBeforePrice,
      promotionPrice: promotionPrice ?? this.promotionPrice,
      surchargePrice: surchargePrice ?? this.surchargePrice,
      depositPrice: depositPrice ?? this.depositPrice,
      isReorderLoading: isReorderLoading ?? this.isReorderLoading,
      reorderCartEntities: reorderCartEntities ?? this.reorderCartEntities,
    );
  }
}
