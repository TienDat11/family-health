part of 'realtime_bloc.dart';

class RealtimeState extends BaseBlocState {
  final List<String> orderIds;

  RealtimeState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.orderIds = const [],
  });

  factory RealtimeState.initialize() {
    return RealtimeState();
  }

  RealtimeState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<String>? orderIds,
  }) {
    return RealtimeState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      orderIds: orderIds ?? this.orderIds,
    );
  }
}
