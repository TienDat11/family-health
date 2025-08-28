part of 'fortune_wheel_bloc.dart';

class FortuneWheelState extends BaseBlocState {
  final List<LuckyNumberEntity> entities;
  FortuneWheelState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.entities = const [],
  });

  factory FortuneWheelState.initialize() {
    return FortuneWheelState(
      isInitialLoading: true,
      isLoading: false,
      entities: [],
      errorMessage: null,
    );
  }

  FortuneWheelState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<LuckyNumberEntity>? entities,
  }) {
    return FortuneWheelState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entities: entities ?? this.entities,
    );
  }
}
