part of 'realtime_bloc.dart';

class RealtimeEvent extends BaseEvent {}

class RealtimeOrderEvent extends RealtimeEvent {
  final List<String> orderIds;

  RealtimeOrderEvent({required this.orderIds});
}
