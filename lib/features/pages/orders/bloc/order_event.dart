part of 'order_bloc.dart';

sealed class OrderEvent extends BaseEvent {}

class InitializeOrderEvent extends OrderEvent {
  final OrderStatus? tab;
  final String? search;
  final bool onlyCurrent;

  InitializeOrderEvent({
    this.tab,
    this.search,
    this.onlyCurrent = false,
  });
}

class RefreshOrderListEvent extends OrderEvent {}

class ChangedOrderStatusEvent extends OrderEvent {
  final OrderStatus status;
  ChangedOrderStatusEvent({required this.status});
}

class CancelOrderStatusEvent extends OrderEvent {
  final OrderEntity order;
  final String reason;
  final String? description;

  final VoidCallback? onFailure;
  final VoidCallback? onSuccess;

  CancelOrderStatusEvent({
    required this.order,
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

class UseComboPressed extends OrderEvent {
  final String orderId;
  UseComboPressed({required this.orderId});
}

class ClearOrderMessage extends OrderEvent {}

class ConsumeUseComboNav extends OrderEvent {}
