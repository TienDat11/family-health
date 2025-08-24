part of 'technician_complain_bloc.dart';

class TechnicianComplainState extends BaseBlocState {
  final List<TechnicianComplainEntity> complains;
  final bool hasError;
  final String? search;

  TechnicianComplainState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.complains = const [],
    this.hasError = false,
    this.search,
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
    String? search
  }) {
    return TechnicianComplainState(
      errorMessage: errorMessage ?? this.errorMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      complains: complains ?? this.complains,
      hasError: hasError ?? this.hasError,
      search: search ?? this.search,
    );
  }
}
