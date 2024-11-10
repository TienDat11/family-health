part of 'expertise_technician_bloc.dart';

class ExpertiseTechnicianState extends BaseBlocState {
  final List<TechnicianEntity> technicians;

  ExpertiseTechnicianState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.technicians = const [],
  });

  factory ExpertiseTechnicianState.initialize() {
    return ExpertiseTechnicianState(isInitialLoading: true);
  }

  ExpertiseTechnicianState hideInitialLoading() {
    return copyWith(isInitialLoading: false);
  }

  ExpertiseTechnicianState copyWith({
    List<TechnicianEntity>? technicians,
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ExpertiseTechnicianState(
      technicians: technicians ?? this.technicians,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
