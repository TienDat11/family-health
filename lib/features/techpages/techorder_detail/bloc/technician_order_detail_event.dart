part of 'technician_order_detail_bloc.dart';

sealed class TechnicianOrderDetailEvent extends BaseEvent {}

class InitializeOrderDetailEvent extends TechnicianOrderDetailEvent {
  final String orderId;
  final String techOrderId;

  InitializeOrderDetailEvent({
    required this.techOrderId,
    required this.orderId,
  });
}

class OnUpdateOrderDetailRequestEvent extends TechnicianOrderDetailEvent {
  final String orderId;
  final String techOrderId;
  final OrderStatus status;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  OnUpdateOrderDetailRequestEvent({
    required this.orderId,
    required this.techOrderId,
    required this.status,
    this.onSuccess,
    this.onFailure,
  });
}

class OnCompletedOrderDetailRequestEvent extends TechnicianOrderDetailEvent {
  final String orderId;
  final String techOrderId;
  final OrderStatus status;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  OnCompletedOrderDetailRequestEvent({
    required this.orderId,
    required this.techOrderId,
    required this.status,
    this.onSuccess,
    this.onFailure,
  });
}

class OnCancelOrderDetailRequestEvent extends TechnicianOrderDetailEvent {
  final String techOrderId;
  final String orderId;
  final String reason;
  final String? note;
  final int penaltyMoney;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  OnCancelOrderDetailRequestEvent({
    required this.techOrderId,
    required this.orderId,
    required this.reason,
    required this.penaltyMoney,
    this.note,
    this.onSuccess,
    this.onFailure,
  });
}
