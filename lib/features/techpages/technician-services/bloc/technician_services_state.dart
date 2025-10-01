part of 'technician_services_bloc.dart';

class TechnicianServicesState extends BaseBlocState {
  final List<PackageServiceEntity> entities;
  final List<String> selectedIds;
  final List<TechnicianServiceTypeModel> beforeIds;

  TechnicianServicesState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.entities = const [],
    this.selectedIds = const [],
    this.beforeIds = const [],
  });

  factory TechnicianServicesState.initialize() {
    return TechnicianServicesState(isInitialLoading: true);
  }

  TechnicianServicesState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<PackageServiceEntity>? entities,
    List<String>? selectedIds,
    List<TechnicianServiceTypeModel>? beforeIds,
  }) {
    return TechnicianServicesState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entities: entities ?? this.entities,
      selectedIds: selectedIds ?? this.selectedIds,
      beforeIds: beforeIds ?? this.beforeIds,
    );
  }
}
