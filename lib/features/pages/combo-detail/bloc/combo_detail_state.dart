part of 'combo_detail_bloc.dart';

class ComboDetailState extends BaseBlocState {
  final ComboEntity? entity;
  final PackageComboEntity? selectedPackage;
  final List<ServiceComboDetailRatingCountEntity> ratingCounts;
  final int? selectedStarFilter;
  final bool isExpanded;
  final bool isFavorite;
  final bool isFavoritedInBackend;
  final String? favouriteId;

  ComboDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entity,
    this.isExpanded = false,
    this.selectedStarFilter,
    this.selectedPackage,
    this.ratingCounts = const [],
    this.isFavorite = false,
    this.isFavoritedInBackend = false,
    this.favouriteId,
  });

  factory ComboDetailState.initialize() {
    return ComboDetailState(isInitialLoading: true);
  }

  ComboDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    bool? isExpanded,
    int? selectedStarFilter,
    ComboEntity? entity,
    PackageComboEntity? selectedPackage,
    List<ServiceComboDetailRatingCountEntity>? ratingCounts,
    bool? isFavorite,
    bool? isFavoritedInBackend,
    String? favouriteId,
  }) {
    return ComboDetailState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isExpanded: isExpanded ?? this.isExpanded,
      selectedStarFilter: selectedStarFilter ?? this.selectedStarFilter,
      entity: entity ?? this.entity,
      selectedPackage: selectedPackage ?? this.selectedPackage,
      ratingCounts: ratingCounts ?? this.ratingCounts,
      isFavorite: isFavorite ?? this.isFavorite,
      isFavoritedInBackend: isFavoritedInBackend ?? this.isFavoritedInBackend,
      favouriteId: favouriteId ?? this.favouriteId,
    );
  }
}
