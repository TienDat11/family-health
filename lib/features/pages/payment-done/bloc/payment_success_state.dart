import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';

class PaymentSuccessState extends BaseBlocState {
  final List<LuckyNumberEntity> luckyNumbers;

  PaymentSuccessState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.luckyNumbers = const [],
  });

  factory PaymentSuccessState.initialize() {
    return PaymentSuccessState(isInitialLoading: true);
  }

  PaymentSuccessState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<LuckyNumberEntity>? luckyNumbers,
  }) {
    return PaymentSuccessState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      luckyNumbers: luckyNumbers ?? this.luckyNumbers,
    );
  }

  PaymentSuccessState loading() {
    return copyWith(isLoading: true);
  }

  PaymentSuccessState unloading() {
    return copyWith(isLoading: false);
  }
}
