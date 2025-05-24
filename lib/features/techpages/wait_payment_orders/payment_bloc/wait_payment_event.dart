part of 'wait_payment_bloc.dart';

sealed class WaitPaymentEvent extends BaseEvent {}

class CashPaymentEvent extends WaitPaymentEvent {
  final String userId;
  final String walletId;
  final String orderTechnicianId;
  final int amount;
  final Function(CashTransactionManipulateEntity)? onSuccess;
  final VoidCallback? onFailure;

  CashPaymentEvent({
    required this.userId,
    required this.walletId,
    required this.orderTechnicianId,
    required this.amount,
    this.onSuccess,
    this.onFailure,
  });
}
