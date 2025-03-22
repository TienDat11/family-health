part of 'payment_bloc.dart';

sealed class PaymentEvent extends BaseEvent {}

class InitialPaymentEvent extends PaymentEvent {
  final List<CartEntity>? cartEntities;

  InitialPaymentEvent({this.cartEntities});
}

class SelectPaymentAddressEvent extends PaymentEvent {
  final AddressEntity entity;

  SelectPaymentAddressEvent({required this.entity});
}

class SelectPaymentMethodEvent extends PaymentEvent {
  final PaymentMethod method;
  SelectPaymentMethodEvent({required this.method});
}

typedef OrderCreatedSuccessCallback = void Function(OrderCreatedEntity);

class CheckoutPaymentEvent extends PaymentEvent {
  OrderCreatedSuccessCallback? onSuccess;
  VoidCallback? onFailure;

  CheckoutPaymentEvent({
    this.onSuccess,
    this.onFailure,
  });
}
