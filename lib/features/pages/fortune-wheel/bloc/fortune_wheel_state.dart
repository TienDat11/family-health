part of 'fortune_wheel_bloc.dart';

class FortuneWheelState extends BaseBlocState {
  final List<LuckyNumberEntity> entities;
  final List<FAQEntity> faqs;
  FortuneWheelState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entities = const [],
    this.faqs = const [],
  });

  factory FortuneWheelState.initialize() {
    return FortuneWheelState(
      isInitialLoading: true,
      isLoading: false,
      entities: [],
      faqs: [],
      errorMessage: null,
    );
  }

  FortuneWheelState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<LuckyNumberEntity>? entities,
    List<FAQEntity>? faqs,
  }) {
    return FortuneWheelState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entities: entities ?? this.entities,
      faqs: faqs ?? this.faqs,
    );
  }
}
