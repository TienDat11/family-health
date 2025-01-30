part of 'staff_detail_bloc.dart';

class StaffDetailState extends BaseBlocState {
  final TechnicianEntity? technician;
  final List<PackageServiceEntity> services;

  StaffDetailState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.technician,
    this.services = const [],
  });

  factory StaffDetailState.initial() {
    return StaffDetailState(isInitialLoading: true);
  }

  StaffDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    TechnicianEntity? technician,
    List<PackageServiceEntity>? services,
  }) {
    return StaffDetailState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      technician: technician ?? this.technician,
      services: services ?? this.services,
    );
  }
}
