part of 'payment_bloc.dart';

sealed class PaymentEvent extends BaseEvent {}

class InitialPaymentEvent extends PaymentEvent {}

class SelectPaymentAddressEvent extends PaymentEvent {
  final AddressEntity entity;

  SelectPaymentAddressEvent({required this.entity});
}

class CheckoutPaymentEvent extends PaymentEvent {
  VoidCallback? onSuccess;
  VoidCallback? onFailure;

  CheckoutPaymentEvent({
    this.onSuccess,
    this.onFailure,
  });
}
