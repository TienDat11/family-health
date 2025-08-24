part of 'order_bloc.dart';

sealed class OrderEvent extends BaseEvent {}

class InitializeOrderEvent extends OrderEvent {}

class RefreshOrderListEvent extends OrderEvent {}

class ChangedOrderStatusEvent extends OrderEvent {
  final OrderStatus status;

  ChangedOrderStatusEvent({required this.status});
}

class CancelOrderStatusEvent extends OrderEvent {
  final String orderId;
  final String reason;
  String? description;

  final VoidCallback? onFailure;
  final VoidCallback? onSuccess;

  CancelOrderStatusEvent({
    required this.orderId,
    required this.reason,
    this.description,
    this.onFailure,
    this.onSuccess,
  });
}

class SearchOrderEvent extends OrderEvent {
  final String search;

  SearchOrderEvent({required this.search});
}
