part of 'payment_address_bloc.dart';

sealed class PaymentAddressEvent extends BaseEvent {}

class PaymentAddressInitialize extends PaymentAddressEvent {}
