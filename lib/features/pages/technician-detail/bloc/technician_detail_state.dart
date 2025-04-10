part of 'technician_detail_bloc.dart';

class TechnicianDetailState extends BaseBlocState {
  final TechnicianEntity? technician;
  final List<PackageServiceEntity> services;
  final List<String> selectedServices;

  TechnicianDetailState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.technician,
    this.services = const [],
    this.selectedServices = const [],
  });

  factory TechnicianDetailState.initial() {
    return TechnicianDetailState(isInitialLoading: true);
  }

  TechnicianDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    TechnicianEntity? technician,
    List<PackageServiceEntity>? services,
    List<String>? selectedServices,
  }) {
    return TechnicianDetailState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      technician: technician ?? this.technician,
      services: services ?? this.services,
      selectedServices: selectedServices ?? this.selectedServices,
    );
  }
}
