part of 'service_registration_bloc.dart';

class ServiceRegistrationState extends BaseBlocState {
  final List<PackageServiceEntity> entities;
  final List<String> selectedIds;

  ServiceRegistrationState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.entities = const [],
    this.selectedIds = const [],
  });

  factory ServiceRegistrationState.initialize() {
    return ServiceRegistrationState(isInitialLoading: true);
  }

  ServiceRegistrationState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<PackageServiceEntity>? entities,
    List<String>? selectedIds,
  }) {
    return ServiceRegistrationState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entities: entities ?? this.entities,
      selectedIds: selectedIds ?? this.selectedIds,
    );
  }
}
