part of 'technician_complain_bloc.dart';

class TechnicianComplainState extends BaseBlocState {
  final List<TechnicianComplainEntity> complains;
  final bool hasError;
  final String? search;
  final DateTime? dateRequest;
  final String? responseStatus;

  TechnicianComplainState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.complains = const [],
    this.hasError = false,
    this.search,
    this.dateRequest,
    this.responseStatus,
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
    String? search,
    DateTime? dateRequest,
    String? responseStatus,
  }) {
    return TechnicianComplainState(
      errorMessage: errorMessage ?? this.errorMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      complains: complains ?? this.complains,
      hasError: hasError ?? this.hasError,
      search: search ?? this.search,
      dateRequest: dateRequest ?? this.dateRequest,
      responseStatus: responseStatus ?? this.responseStatus,
    );
  }
}
