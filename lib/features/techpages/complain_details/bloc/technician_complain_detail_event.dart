part of 'technician_complain_detail_bloc.dart';

sealed class TechnicianComplainDetailEvent extends BaseEvent {}

class TechnicianComplainDetailStarted extends TechnicianComplainDetailEvent {
  final String complainId;
  TechnicianComplainDetailStarted(this.complainId);
} 