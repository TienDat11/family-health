part of 'order_detail_bloc.dart';

sealed class OrderDetailEvent extends BaseEvent {}

class InitialOrderDetailEvent extends OrderDetailEvent {
  final String id;

  InitialOrderDetailEvent({
    required this.id,
  });
}

class RefreshOrderDetailEvent extends OrderDetailEvent {
  final String id;

  RefreshOrderDetailEvent({
    required this.id,
  });
}

class ReorderOrderDetailEvent extends OrderDetailEvent {
  final void Function(List<CartEntity> entities)? onSuccess;
  final void Function(Object error)? onFailure;

  ReorderOrderDetailEvent({this.onSuccess, this.onFailure});
}
