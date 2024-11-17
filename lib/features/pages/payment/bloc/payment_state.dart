part of 'payment_bloc.dart';

class PaymentState extends BaseBlocState {
  final AddressEntity? address;
  final UserBankEntity? bank;
  final List<CartEntity> cartEntities;

  // prices
  final int totalBeforePrice;
  final int promotionPrice;
  final int surchargePrice;
  final int depositPrice;
  final int totalPrice;

  PaymentState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.address,
    this.bank,
    this.cartEntities = const [],
    this.totalBeforePrice = 0,
    this.promotionPrice = 0,
    this.surchargePrice = 0,
    this.depositPrice = 0,
    this.totalPrice = 0,
  });

  factory PaymentState.initialize() {
    return PaymentState(isInitialLoading: false, isLoading: false);
  }

  PaymentState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    AddressEntity? address,
    UserBankEntity? bank,
    List<CartEntity>? cartEntities,
    int? totalBeforePrice,
    int? promotionPrice,
    int? surchargePrice,
    int? depositPrice,
    int? totalPrice,
  }) {
    return PaymentState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      address: address ?? this.address,
      bank: bank ?? this.bank,
      cartEntities: cartEntities ?? this.cartEntities,
      totalBeforePrice: totalBeforePrice ?? this.totalBeforePrice,
      promotionPrice: promotionPrice ?? this.promotionPrice,
      surchargePrice: surchargePrice ?? this.surchargePrice,
      depositPrice: depositPrice ?? this.depositPrice,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }

  PaymentState loading() {
    return copyWith(isLoading: true);
  }

  PaymentState unloading() {
    return copyWith(isLoading: false);
  }
}
