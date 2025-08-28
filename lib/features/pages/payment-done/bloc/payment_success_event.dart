import 'package:glasses/core/base_event.dart';

abstract class PaymentSuccessEvent extends BaseEvent {}

class PaymentSuccessInitial extends PaymentSuccessEvent {
  final String orderId;
  PaymentSuccessInitial({required this.orderId});
}

class PaymentSuccessUnInitial extends PaymentSuccessEvent {}
