part of 'order_bloc.dart';

sealed class OrderEvent extends BaseEvent {}

class InitializeOrderEvent extends OrderEvent {}

class RefreshOrderListEvent extends OrderEvent {}

class ChangedOrderStatusEvent extends OrderEvent {
  final OrderStatus status;

  ChangedOrderStatusEvent({required this.status});
}
