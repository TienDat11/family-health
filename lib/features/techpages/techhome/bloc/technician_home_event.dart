part of 'technician_home_bloc.dart';

sealed class TechnicianHomeEvent extends BaseEvent {}

class InitialTechnicianHomeEvent extends TechnicianHomeEvent {}

class TechnicianUpdateLocationEvent extends TechnicianHomeEvent {}

class TechnicianToggleReceiveTourEvent extends TechnicianHomeEvent {
  final bool enable;
  TechnicianToggleReceiveTourEvent(this.enable);
}

class _ClearToastEvent extends TechnicianHomeEvent {}
