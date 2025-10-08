part of 'payment_bloc.dart';

class PaymentState extends BaseBlocState {
  final AddressEntity? address;
  final PaymentMethod? paymentMethod;
  final List<CartEntity> cartEntities;
  final Map<String, VoucherEntity> cartVouchers;
  final Map<String, List<VoucherEntity>> voucherMap;
  final PaymentDetailsConfirmEntity? paymentDetails;
  final CartType type;
  final int totalBeforePrice;
  final int promotionPrice;
  final int surchargePrice;
  final int depositPrice;
  final int totalPrice;
  final List<PrizeEntity> luckyWheelItems;
  final bool isLuckyWheelLoading;
  final String? luckyWheelErrorMessage;
  final List<String> luckyNumberIds;
  final int spinsLeft;
  final PrizeEntity? currentPrize;
  final bool isSpinning;
  final String? spinError;
  final double currentLat;
  final double currentLon;
  final bool isTechDistanceValid;
  final Set<String> invalidTimeOptionUuids;

  PaymentState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.address,
    this.paymentMethod = PaymentMethod.cash,
    this.type = CartType.package,
    this.cartEntities = const [],
    this.cartVouchers = const {},
    this.voucherMap = const {},
    this.paymentDetails,
    this.totalBeforePrice = 0,
    this.promotionPrice = 0,
    this.surchargePrice = 0,
    this.depositPrice = 0,
    this.totalPrice = 0,
    this.luckyWheelItems = const [],
    this.isLuckyWheelLoading = false,
    this.luckyWheelErrorMessage,
    this.luckyNumberIds = const [],
    this.spinsLeft = 0,
    this.currentPrize,
    this.isSpinning = false,
    this.spinError,
    this.currentLat = 0,
    this.currentLon = 0,
    this.isTechDistanceValid = true,
    this.invalidTimeOptionUuids = const {},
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
    CartType? type,
    List<CartEntity>? cartEntities,
    Map<String, List<VoucherEntity>>? voucherMap,
    Map<String, VoucherEntity>? cartVouchers,
    PaymentDetailsConfirmEntity? paymentDetails,
    int? totalBeforePrice,
    int? promotionPrice,
    int? surchargePrice,
    int? depositPrice,
    int? totalPrice,
    List<PrizeEntity>? luckyWheelItems,
    bool? isLuckyWheelLoading,
    String? luckyWheelErrorMessage,
    List<String>? luckyNumberIds,
    int? spinsLeft,
    PrizeEntity? currentPrize,
    bool? isSpinning,
    String? spinError,
    double? currentLat,
    double? currentLon,
    bool? isTechDistanceValid,
    Set<String>? invalidTimeOptionUuids,
  }) {
    return PaymentState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      address: address ?? this.address,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      type: type ?? this.type,
      cartEntities: cartEntities ?? this.cartEntities,
      cartVouchers: cartVouchers ?? this.cartVouchers,
      voucherMap: voucherMap ?? this.voucherMap,
      paymentDetails: paymentDetails ?? this.paymentDetails,
      totalBeforePrice: totalBeforePrice ?? this.totalBeforePrice,
      promotionPrice: promotionPrice ?? this.promotionPrice,
      surchargePrice: surchargePrice ?? this.surchargePrice,
      depositPrice: depositPrice ?? this.depositPrice,
      totalPrice: totalPrice ?? this.totalPrice,
      luckyWheelItems: luckyWheelItems ?? this.luckyWheelItems,
      isLuckyWheelLoading: isLuckyWheelLoading ?? this.isLuckyWheelLoading,
      luckyWheelErrorMessage:
          luckyWheelErrorMessage ?? this.luckyWheelErrorMessage,
      luckyNumberIds: luckyNumberIds ?? this.luckyNumberIds,
      spinsLeft: spinsLeft ?? this.spinsLeft,
      currentPrize: currentPrize ?? this.currentPrize,
      isSpinning: isSpinning ?? this.isSpinning,
      spinError: spinError ?? this.spinError,
      currentLon: currentLon ?? this.currentLon,
      currentLat: currentLat ?? this.currentLat,
      isTechDistanceValid: isTechDistanceValid ?? this.isTechDistanceValid,
      invalidTimeOptionUuids:
          invalidTimeOptionUuids ?? this.invalidTimeOptionUuids,
    );
  }

  PaymentState loading() {
    return copyWith(isLoading: true);
  }

  PaymentState unloading() {
    return copyWith(isLoading: false);
  }
}
