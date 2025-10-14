part of 'realtime_bloc.dart';

class RealtimeEvent extends BaseEvent {}

class RealtimeOrderEvent extends RealtimeEvent {
  final Map<String, DateTime> newOrders;

  RealtimeOrderEvent({required this.newOrders});
}

class RealtimeAcknowledgeEvent extends RealtimeEvent {
  final Set<String> acknowledgedIds;
  RealtimeAcknowledgeEvent({required this.acknowledgedIds});
}
