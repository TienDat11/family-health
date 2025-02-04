part of 'accumulate_point_bloc.dart';

class AccumulatePointState extends BaseBlocState {
  final AccumulateEntity? accumulate;

  AccumulatePointState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.accumulate,
  });

  factory AccumulatePointState.initialize() {
    return AccumulatePointState(isInitialLoading: true);
  }

  AccumulatePointState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    AccumulateEntity? accumulate,
  }) {
    return AccumulatePointState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      accumulate: accumulate ?? this.accumulate,
    );
  }
}
