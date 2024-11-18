part of 'combo_detail_bloc.dart';

class ComboDetailState extends BaseBlocState {
  final ComboEntity? entity;
  final PackageComboEntity? selectedPackage;

  ComboDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entity,
    this.selectedPackage,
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
  }) {
    return ComboDetailState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      selectedPackage: selectedPackage ?? this.selectedPackage,
    );
  }
}
