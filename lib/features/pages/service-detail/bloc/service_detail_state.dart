part of 'service_detail_bloc.dart';

class ServiceDetailState extends BaseBlocState {
  final ServiceEntity? entity;
  final List<PackageServiceEntity> selectedPackages;
  final List<ServiceComboDetailRatingCountEntity> ratingCount;
  final int? selectedStarFilter;
  final bool isExpanded;
  final bool isFavorite;
  final bool isFavoritedInBackend;

  ServiceDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.isExpanded = false,
    this.selectedStarFilter,
    this.entity,
    this.selectedPackages = const [],
    this.ratingCount = const [],
    this.isFavorite = false,
    this.isFavoritedInBackend = false,
  });

  factory ServiceDetailState.initialize() {
    return ServiceDetailState(isInitialLoading: true);
  }

  ServiceDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    bool? isExpanded,
    int? selectedStarFilter,
    ServiceEntity? entity,
    List<PackageServiceEntity>? selectedPackages,
    List<ServiceComboDetailRatingCountEntity>? ratingCounts,
    bool? isFavorite,
    bool? isFavoritedInBackend,
  }) {
    return ServiceDetailState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isExpanded: isExpanded ?? this.isExpanded,
      selectedStarFilter: selectedStarFilter ?? this.selectedStarFilter,
      entity: entity ?? this.entity,
      selectedPackages: selectedPackages ?? this.selectedPackages,
      ratingCount: ratingCounts ?? this.ratingCount,
      isFavorite: isFavorite ?? this.isFavorite,
      isFavoritedInBackend: isFavoritedInBackend ?? this.isFavoritedInBackend,
    );
  }
}
