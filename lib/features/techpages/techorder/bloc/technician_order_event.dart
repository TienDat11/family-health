part of 'technician_order_bloc.dart';

sealed class TechnicianOrderEvent extends BaseEvent {}

class InitializeOrderEvent extends TechnicianOrderEvent {}

class RefreshOrderListEvent extends TechnicianOrderEvent {}

class RefreshAllOrderListEvent extends TechnicianOrderEvent {}

class ChangedOrderStatusEvent extends TechnicianOrderEvent {
  final OrderStatus status;
  ChangedOrderStatusEvent({required this.status});
}

class OnUpdateOrderRequestEvent extends TechnicianOrderEvent {
  final TechnicianOrderEntity entity;
  final OrderStatus status;
  OnUpdateOrderRequestEvent({
    required this.entity,
    required this.status,
  });
}

class OnCancelOrderRequestEvent extends TechnicianOrderEvent {
  final TechnicianOrderEntity entity;
  OnCancelOrderRequestEvent({required this.entity});
}

class OnConfirmOrderRequestEvent extends TechnicianOrderEvent {
  final TechnicianOrderEntity entity;
  OnConfirmOrderRequestEvent({required this.entity});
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
