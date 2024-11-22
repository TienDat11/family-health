part of 'order_detail_bloc.dart';

sealed class OrderDetailEvent extends BaseEvent {}

class InitialOrderDetailEvent extends OrderDetailEvent {
  final String id;

  InitialOrderDetailEvent({
    required this.id,
  });
}
