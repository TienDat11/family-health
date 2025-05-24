part of 'payment_bloc.dart';

class PaymentState extends BaseBlocState {
  final AddressEntity? address;
  final PaymentMethod? paymentMethod;
  final List<CartEntity> cartEntities;
  final Map<String, VoucherEntity> cartVouchers;
  final PaymentDetailsConfirmEntity? paymentDetails;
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
    this.paymentMethod = PaymentMethod.cash,
    this.cartEntities = const [],
    this.cartVouchers = const {},
    this.paymentDetails,
    this.totalBeforePrice = 0,
    this.promotionPrice = 0,
    this.surchargePrice = 0,
    this.depositPrice = 0,
    this.totalPrice = 0,
  });

  factory PaymentState.initialize() {
    return PaymentState(isInitialLoading: true, isLoading: false);
  }

  PaymentState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    AddressEntity? address,
    PaymentMethod? paymentMethod,
    List<CartEntity>? cartEntities,
    Map<String, VoucherEntity>? cartVouchers,
    PaymentDetailsConfirmEntity? paymentDetails,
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
      paymentMethod: paymentMethod ?? this.paymentMethod,
      cartEntities: cartEntities ?? this.cartEntities,
      cartVouchers: cartVouchers ?? this.cartVouchers,
      paymentDetails: paymentDetails ?? this.paymentDetails,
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
