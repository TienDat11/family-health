part of 'wait_payment_order_bloc.dart';

sealed class WaitPaymentOrderEvent extends BaseEvent {}

class InitializeWaitPaymentOrderEvent extends WaitPaymentOrderEvent {}

class RefreshWaitPaymentOrderListEvent extends WaitPaymentOrderEvent {}

class ChangedOrderStatusEvent extends WaitPaymentOrderEvent {
  final OrderStatus status;

  ChangedOrderStatusEvent({required this.status});
}

class OnUpdateOrderRequestEvent extends WaitPaymentOrderEvent {
  final TechnicianOrderEntity entity;
  final OrderStatus status;

  OnUpdateOrderRequestEvent({
    required this.entity,
    required this.status,
  });
}

class OnCancelOrderRequestEvent extends WaitPaymentOrderEvent {
  final TechnicianOrderEntity entity;

  OnCancelOrderRequestEvent({required this.entity});
}

class OnConfirmOrderRequestEvent extends WaitPaymentOrderEvent {
  final TechnicianOrderEntity entity;

  OnConfirmOrderRequestEvent({required this.entity});
}
