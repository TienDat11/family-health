part of 'technician_order_bloc.dart';

sealed class TechnicianOrderEvent extends BaseEvent {}

class InitializeOrderEvent extends TechnicianOrderEvent {}

class RefreshOrderListEvent extends TechnicianOrderEvent {}

class ChangedOrderStatusEvent extends TechnicianOrderEvent {
  final OrderStatus status;

  ChangedOrderStatusEvent({required this.status});
}
