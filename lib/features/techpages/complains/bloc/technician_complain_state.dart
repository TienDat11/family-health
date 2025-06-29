part of 'technician_complain_bloc.dart';

class TechnicianComplainState extends BaseBlocState {
  final List<TechnicianComplainEntity> complains;
  final bool hasError;

  TechnicianComplainState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.complains = const [],
    this.hasError = false,
  });

  factory TechnicianComplainState.initialize() {
    return TechnicianComplainState(isInitialLoading: true);
  }

  TechnicianComplainState copyWith({
    String? errorMessage,
    bool? isInitialLoading,
    bool? isLoading,
    List<TechnicianComplainEntity>? complains,
    bool? hasError,
  }) {
    return TechnicianComplainState(
      errorMessage: errorMessage ?? this.errorMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      complains: complains ?? this.complains,
      hasError: hasError ?? this.hasError,
    );
  }
}
