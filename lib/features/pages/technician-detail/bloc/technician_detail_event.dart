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

class ToggleExpandedEvent extends TechnicianDetailEvent {
  final bool isExpanded;

  ToggleExpandedEvent(this.isExpanded);
}

class ToggleFavoriteEvent extends TechnicianDetailEvent {
  final String technicianId;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  ToggleFavoriteEvent({
    required this.technicianId,
    this.onSuccess,
    this.onFailure,
  });
}

