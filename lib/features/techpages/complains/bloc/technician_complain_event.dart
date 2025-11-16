part of 'technician_complain_bloc.dart';

abstract class TechnicianComplainEvent extends BaseEvent {}

class OnInitializeTechnicianComplains extends TechnicianComplainEvent {}

class FetchTechnicianComplains extends TechnicianComplainEvent {}

class TechnicianComplainSearchEvent extends TechnicianComplainEvent {
  final String? search;
  TechnicianComplainSearchEvent({this.search});
}

class TechnicianComplainFilterEvent extends TechnicianComplainEvent {
  final DateTime? dateRequest;
  final String? responseStatus;
  TechnicianComplainFilterEvent({
    this.dateRequest,
    this.responseStatus,
  });
}
