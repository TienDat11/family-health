part of 'combo_detail_bloc.dart';

class ComboDetailState extends BaseBlocState {
  final ComboEntity? entity;
  final PackageComboEntity? selectedPackage;
  final List<ServiceComboDetailRatingCountEntity> ratingCounts;

  ComboDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entity,
    this.selectedPackage,
    this.ratingCounts = const [],
  });

  factory ComboDetailState.initialize() {
    return ComboDetailState(isInitialLoading: true);
  }

  ComboDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    ComboEntity? entity,
    PackageComboEntity? selectedPackage,
    List<ServiceComboDetailRatingCountEntity>? ratingCounts,
  }) {
    return ComboDetailState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      selectedPackage: selectedPackage ?? this.selectedPackage,
      ratingCounts: ratingCounts ?? this.ratingCounts,
    );
  }
}