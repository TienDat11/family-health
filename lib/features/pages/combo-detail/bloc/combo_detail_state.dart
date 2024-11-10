part of 'combo_detail_bloc.dart';

class ComboDetailState extends BaseBlocState {
  final ComboEntity? entity;
  // final List<PackageServiceEntity> selectedPackages;

  ComboDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entity,
    // this.selectedPackages = const [],
  });

  factory ComboDetailState.initialize() {
    return ComboDetailState(isInitialLoading: true);
  }

  ComboDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    ComboEntity? entity,
    // List<PackageServiceEntity>? selectedPackages,
  }) {
    return ComboDetailState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      // selectedPackages: selectedPackages ?? this.selectedPackages,
    );
  }
}
