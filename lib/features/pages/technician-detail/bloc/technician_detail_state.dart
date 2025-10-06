part of 'technician_detail_bloc.dart';

class TechnicianDetailState extends BaseBlocState {
  final TechnicianEntity? technician;
  final List<PackageServiceEntity> services;
  final List<PackageServiceEntity> selectedPackages;
  final List<ServiceEntity> packages;
  final Map<String, String> serviceToPackageId;
  final bool isExpanded;
  final bool isFavorite;
  final bool isFavoritedInBackend;
  final String? favouriteId;
  final String? expertiseId;
  final List<ExpertiseTechnicianDistanceEntity> techniciansDistance;
  final double? currentLat;
  final double? currentLon;
  final List<AddressEntity> addresses;

  TechnicianDetailState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.technician,
    this.services = const [],
    this.packages = const [],
    this.selectedPackages = const [],
    this.serviceToPackageId = const {},
    this.isFavorite = false,
    this.isFavoritedInBackend = false,
    this.isExpanded = false,
    this.expertiseId,
    this.favouriteId,
    this.techniciansDistance = const [],
    this.currentLat,
    this.currentLon,
    this.addresses = const [],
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
    Map<String, String>? serviceToPackageId,
    bool? isFavorite,
    bool? isFavoritedInBackend,
    bool? isExpanded,
    String? expertiseId,
    String? favouriteId,
    List<ExpertiseTechnicianDistanceEntity>? techniciansDistance,
    double? currentLat,
    double? currentLon,
    List<AddressEntity>? addresses,
  }) {
    return TechnicianDetailState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      technician: technician ?? this.technician,
      services: services ?? this.services,
      packages: packages ?? this.packages,
      selectedPackages: selectedPackages ?? this.selectedPackages,
      serviceToPackageId: serviceToPackageId ?? this.serviceToPackageId,
      isFavorite: isFavorite ?? this.isFavorite,
      isFavoritedInBackend: isFavoritedInBackend ?? this.isFavoritedInBackend,
      isExpanded: isExpanded ?? this.isExpanded,
      expertiseId: expertiseId ?? this.expertiseId,
      favouriteId: favouriteId ?? this.favouriteId,
      techniciansDistance: techniciansDistance ?? this.techniciansDistance,
      currentLat: currentLat ?? this.currentLat,
      currentLon: currentLon ?? this.currentLon,
      addresses: addresses ?? this.addresses,
    );
  }
}
