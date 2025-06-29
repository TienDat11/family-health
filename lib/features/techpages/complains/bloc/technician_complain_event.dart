part of 'technician_complain_bloc.dart';

abstract class TechnicianComplainEvent extends BaseEvent {}

class OnInitializeTechnicianComplains extends TechnicianComplainEvent {}

class FetchTechnicianComplains extends TechnicianComplainEvent {}
