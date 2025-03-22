part of 'payment_method_bloc.dart';

sealed class PaymentMethodEvent extends BaseEvent {}

class InitialPaymentMethodEvent extends PaymentMethodEvent {
  final PaymentMethod type;
  InitialPaymentMethodEvent({required this.type});
}

class SelectPaymentMethodEvent extends PaymentMethodEvent {
  final PaymentMethod type;
  SelectPaymentMethodEvent({required this.type});
}
