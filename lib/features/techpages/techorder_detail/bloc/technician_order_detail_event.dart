part of 'technician_order_detail_bloc.dart';

sealed class TechnicianOrderDetailEvent extends BaseEvent {}

class InitializeOrderDetailEvent extends TechnicianOrderDetailEvent {
  final String id;

  InitializeOrderDetailEvent({required this.id});
}

class OnCancelOrderRequestEvent extends TechnicianOrderDetailEvent {
  final TechnicianOrderEntity entity;

  OnCancelOrderRequestEvent({required this.entity});
}

class OnConfirmOrderRequestEvent extends TechnicianOrderDetailEvent {
  final TechnicianOrderEntity entity;

  OnConfirmOrderRequestEvent({required this.entity});
}
