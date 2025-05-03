part of 'technician_complain_bloc.dart';

class TechnicianComplainState extends BaseBlocState {
  TechnicianComplainState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
  });

  factory TechnicianComplainState.initialize() {
    return TechnicianComplainState(isInitialLoading: true);
  }
}
