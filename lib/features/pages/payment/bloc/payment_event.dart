part of 'payment_bloc.dart';

sealed class PaymentEvent extends BaseEvent {}

class InitialPaymentEvent extends PaymentEvent {}

class SelectPaymentAddressEvent extends PaymentEvent {
  final AddressEntity entity;

  SelectPaymentAddressEvent({required this.entity});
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
