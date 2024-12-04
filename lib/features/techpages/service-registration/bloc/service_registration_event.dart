part of 'service_registration_bloc.dart';

sealed class ServiceRegistrationEvent extends BaseEvent {}

class InitialServiceRegistrationEvent extends ServiceRegistrationEvent {
  final String technicianId;
  InitialServiceRegistrationEvent({required this.technicianId});
}

class SelectServiceRegistrationEvent extends ServiceRegistrationEvent {
  final String serviceId;
  final String? packageServiceId;

  SelectServiceRegistrationEvent({
    required this.serviceId,
    this.packageServiceId,
  });
}

class UnselectServiceRegistrationEvent extends ServiceRegistrationEvent {
  final String serviceId;
  final String? packageServiceId;

  UnselectServiceRegistrationEvent({
    required this.serviceId,
    this.packageServiceId,
  });
}

class UpdateServiceRegistrationEvent extends ServiceRegistrationEvent {
  final String technicianId;
  VoidCallback? onSuccess;
  VoidCallback? onFailure;

  UpdateServiceRegistrationEvent({
    this.onFailure,
    this.onSuccess,
    required this.technicianId,
  });
}
