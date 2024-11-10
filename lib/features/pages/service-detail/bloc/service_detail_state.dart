part of 'service_detail_bloc.dart';

class ServiceDetailState extends BaseBlocState {
  final ServiceEntity? entity;
  final List<PackageServiceEntity> selectedPackages;

  ServiceDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entity,
    this.selectedPackages = const [],
  });

  factory ServiceDetailState.initialize() {
    return ServiceDetailState(isInitialLoading: true);
  }

  ServiceDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    ServiceEntity? entity,
    List<PackageServiceEntity>? selectedPackages,
  }) {
    return ServiceDetailState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      selectedPackages: selectedPackages ?? this.selectedPackages,
    );
  }
}
