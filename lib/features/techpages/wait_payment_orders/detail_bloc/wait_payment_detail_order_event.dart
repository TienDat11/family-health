part of 'wait_payment_detail_order_bloc.dart';

sealed class WaitPaymentDetailOrderEvent extends BaseEvent {}

class InitializeWaitPaymentDetailOrderEvent
    extends WaitPaymentDetailOrderEvent {
  final String id;
  InitializeWaitPaymentDetailOrderEvent({
    required this.id,
  });
}
