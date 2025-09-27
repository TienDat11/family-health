part of 'technician_services_bloc.dart';

sealed class TechnicianServicesEvent extends BaseEvent {}

class InitialServiceRegistrationEvent extends TechnicianServicesEvent {
  final String technicianId;
  InitialServiceRegistrationEvent({required this.technicianId});
}

class SelectServiceRegistrationEvent extends TechnicianServicesEvent {
  final String serviceId;
  final String? packageServiceId;

  SelectServiceRegistrationEvent({
    required this.serviceId,
    this.packageServiceId,
  });
}

class UnselectServiceRegistrationEvent extends TechnicianServicesEvent {
  final String serviceId;
  final String? packageServiceId;

  UnselectServiceRegistrationEvent({
    required this.serviceId,
    this.packageServiceId,
  });
}

class UpdateServiceRegistrationEvent extends TechnicianServicesEvent {
  final String expertiseId;
  final String technicianId;
  VoidCallback? onSuccess;
  VoidCallback? onFailure;

  UpdateServiceRegistrationEvent({
    this.onFailure,
    this.onSuccess,
    required this.expertiseId,
    required this.technicianId,
  });
}
