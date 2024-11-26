part of 'payment_address_bloc.dart';

sealed class PaymentAddressEvent extends BaseEvent {}

class InitializePaymentAddressEvent extends PaymentAddressEvent {
  final String? id;

  InitializePaymentAddressEvent({this.id});
}

class SelectPaymentAddressEvent extends PaymentAddressEvent {
  final AddressEntity entity;

  SelectPaymentAddressEvent({
    required this.entity,
  });
}
