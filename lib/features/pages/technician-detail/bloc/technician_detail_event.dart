part of 'technician_detail_bloc.dart';

class TechnicianDetailEvent extends BaseEvent {}

class InitialStaffDetailEvent extends TechnicianDetailEvent {
  final String id;
  InitialStaffDetailEvent({required this.id});
}

class OnPackageSelectedEvent extends TechnicianDetailEvent {
  final String id;
  OnPackageSelectedEvent({required this.id});
}

class ToggleFavoriteEvent extends TechnicianDetailEvent {}
