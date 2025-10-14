// lib/features/techpages/realtime/realtime_state.dart

part of 'realtime_bloc.dart';

class RealtimeState extends BaseBlocState {
  final Map<String, DateTime> newOrders;

  RealtimeState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.newOrders = const {},
  });

  factory RealtimeState.initialize() {
    return RealtimeState();
  }

  RealtimeState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    Map<String, DateTime>? newOrders,
  }) {
    return RealtimeState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      newOrders: newOrders ?? this.newOrders,
    );
  }
}
