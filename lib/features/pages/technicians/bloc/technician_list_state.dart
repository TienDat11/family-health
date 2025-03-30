part of 'technician_list_bloc.dart';

class ExpertiseTechnicianListState extends BaseBlocState {
  final TechnicianMode tabSelected;
  final List<ExpertiseTechnicianEntity> technicians;

  ExpertiseTechnicianListState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.technicians = const [],
    this.tabSelected = TechnicianMode.nearby,
  });

  factory ExpertiseTechnicianListState.initial() {
    return ExpertiseTechnicianListState(isInitialLoading: true);
  }

  ExpertiseTechnicianListState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    TechnicianMode? tabSelected,
    List<ExpertiseTechnicianEntity>? technicians,
  }) {
    return ExpertiseTechnicianListState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      technicians: technicians ?? this.technicians,
      tabSelected: tabSelected ?? this.tabSelected,
    );
  }
}
