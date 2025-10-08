part of 'payment_bloc.dart';

sealed class PaymentEvent extends BaseEvent {}

class InitialPaymentEvent extends PaymentEvent {
  final List<CartEntity>? cartEntities;
  final AddressEntity? address;
  InitialPaymentEvent({this.cartEntities, this.address});
}

class SelectPaymentAddressEvent extends PaymentEvent {
  final AddressEntity entity;
  SelectPaymentAddressEvent({required this.entity});
}

class SelectPaymentMethodEvent extends PaymentEvent {
  final PaymentMethod method;
  SelectPaymentMethodEvent({required this.method});
}

class SelectVoucherEvent extends PaymentEvent {
  final VoucherEntity voucher;
  final String entityId;
  SelectVoucherEvent({
    required this.entityId,
    required this.voucher,
  });
}

class RemoveVoucherEvent extends PaymentEvent {
  final String entityId;
  RemoveVoucherEvent({required this.entityId});
}

typedef OrderCreatedSuccessCallback = void Function(OrderCreatedEntity);

class CheckoutPaymentEvent extends PaymentEvent {
  OrderCreatedSuccessCallback? onSuccess;
  VoidCallback? onFailure;
  CheckoutPaymentEvent({this.onSuccess, this.onFailure});
}

class ConfirmPaymentEvent extends PaymentEvent {
  final String orderId;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;
  ConfirmPaymentEvent({
    required this.orderId,
    this.onSuccess,
    this.onFailure,
  });
}

class FetchPaymentDetailsEvent extends PaymentEvent {
  final String orderId;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;
  FetchPaymentDetailsEvent({
    required this.orderId,
    this.onSuccess,
    this.onFailure,
  });
}

class FetchLuckyWheelItemsEvent extends PaymentEvent {
  final String packageId;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;
  FetchLuckyWheelItemsEvent({
    required this.packageId,
    this.onSuccess,
    this.onFailure,
  });
}

class SpinLuckyWheelEvent extends PaymentEvent {}

class UpdateCartItemOptionAtIndexEvent extends PaymentEvent {
  final String cartId;
  final String itemId;
  final int optionIndex;
  final CartItemOptionEntity option;
  UpdateCartItemOptionAtIndexEvent({
    required this.cartId,
    required this.itemId,
    required this.optionIndex,
    required this.option,
  });
}

class RefreshAddressAndLocationEvent extends PaymentEvent {
  final String? addressId;
  RefreshAddressAndLocationEvent({this.addressId});
}

class SetTechnicianDistanceValidityEvent extends PaymentEvent {
  final bool isValid;
  SetTechnicianDistanceValidityEvent({required this.isValid});
}

class UpdateCartItemFullOptionsEvent extends PaymentEvent {
  final String cartId;
  final String itemId;
  final List<CartItemOptionEntity> options;
  UpdateCartItemFullOptionsEvent({
    required this.cartId,
    required this.itemId,
    required this.options,
  });
}
