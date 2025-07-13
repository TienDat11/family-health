part of 'technician_complain_detail_bloc.dart';

class TechnicianComplainDetailState extends BaseBlocState {
  final bool isInitialLoading;
  final String? errorMessage;
  final ComplainDetailEntity? complain;

  TechnicianComplainDetailState({
    this.isInitialLoading = false,
    this.errorMessage,
    this.complain,
  });

  TechnicianComplainDetailState copyWith({
    bool? isInitialLoading,
    String? errorMessage,
    ComplainDetailEntity? complain,
  }) {
    return TechnicianComplainDetailState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage,
      complain: complain ?? this.complain,
    );
  }
} 