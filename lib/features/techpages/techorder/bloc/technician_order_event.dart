part of 'technician_order_bloc.dart';

sealed class TechnicianOrderEvent extends BaseEvent {}

class InitializeOrderEvent extends TechnicianOrderEvent {
  InitializeOrderEvent();
}

class RefreshOrderListEvent extends TechnicianOrderEvent {
  RefreshOrderListEvent();
}

class RefreshAllOrderListEvent extends TechnicianOrderEvent {
  RefreshAllOrderListEvent();
}

class ChangedOrderStatusEvent extends TechnicianOrderEvent {
  final OrderStatus status;
  ChangedOrderStatusEvent({required this.status});
}

class OnConfirmOrderRequestEvent extends TechnicianOrderEvent {
  final TechnicianOrderEntity entity;
  OnConfirmOrderRequestEvent({required this.entity});
}

class OnCancelOrderRequestEvent extends TechnicianOrderEvent {
  final String technicianOrderId;
  final String orderId;
  final String reason;
  final String? note;
  final int penaltyMoney;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  OnCancelOrderRequestEvent({
    required this.technicianOrderId,
    required this.orderId,
    required this.reason,
    this.note,
    required this.penaltyMoney,
    this.onSuccess,
    this.onFailure,
  });
}

class OnUpdateOrderRequestEvent extends TechnicianOrderEvent {
  final OrderStatus status;
  OnUpdateOrderRequestEvent({required this.status});
}

class TechnicianOrderSearchEvent extends TechnicianOrderEvent {
  final String? search;
  TechnicianOrderSearchEvent({this.search});
}

class TechnicianRealtimeSyncEvent extends TechnicianOrderEvent {
  final String technicianId;
  final String orderId;
  final String status;

  TechnicianRealtimeSyncEvent({
    required this.technicianId,
    required this.orderId,
    required this.status,
  });
}
