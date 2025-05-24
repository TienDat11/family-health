part of 'wait_payment_bloc.dart';

class WaitPaymentState extends BaseBlocState {
  WaitPaymentState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
  });

  factory WaitPaymentState.initialize() {
    return WaitPaymentState(isInitialLoading: true);
  }

  WaitPaymentState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
  }) {
    return WaitPaymentState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
