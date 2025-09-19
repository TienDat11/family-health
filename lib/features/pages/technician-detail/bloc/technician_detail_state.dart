part of 'technician_detail_bloc.dart';

class TechnicianDetailState extends BaseBlocState {
  final TechnicianEntity? technician;
  final List<PackageServiceEntity> services;
  final List<PackageServiceEntity> selectedPackages;
  final List<ServiceEntity> packages;
  final bool isExpanded;
  final bool isFavorite;
  final bool isFavoritedInBackend;
  final String? favouriteId;
  final String? expertiseId;

  TechnicianDetailState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.technician,
    this.services = const [],
    this.packages = const [],
    this.selectedPackages = const [],
    this.isFavorite = false,
    this.isFavoritedInBackend = false,
    this.isExpanded = false,
    this.expertiseId,
    this.favouriteId,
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
    List<ServiceEntity>? packages,
    List<PackageServiceEntity>? selectedPackages,
    bool? isFavorite,
    bool? isFavoritedInBackend,
    bool? isExpanded,
    String? expertiseId,
    String? favouriteId,
  }) {
    return TechnicianDetailState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      technician: technician ?? this.technician,
      services: services ?? this.services,
      packages: packages ?? this.packages,
      selectedPackages: selectedPackages ?? this.selectedPackages,
      isFavorite: isFavorite ?? this.isFavorite,
      isFavoritedInBackend: isFavoritedInBackend ?? this.isFavoritedInBackend,
      isExpanded: isExpanded ?? this.isExpanded,
      expertiseId: expertiseId ?? this.expertiseId,
      favouriteId: favouriteId ?? this.favouriteId,
    );
  }
}
