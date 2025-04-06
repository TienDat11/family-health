part of 'review_bloc.dart';

class ReviewState extends BaseBlocState {
  OrderEntity? entity;
  ReviewState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.entity,
  });

  factory ReviewState.initialize() {
    return ReviewState(
      isLoading: false,
      isInitialLoading: true,
      errorMessage: null,
    );
  }

  ReviewState loading() {
    return copyWith(isLoading: true);
  }

  ReviewState unloading() {
    return copyWith(isLoading: false);
  }

  ReviewState error(String message) {
    return copyWith(
      isLoading: false,
      isInitialLoading: false,
      errorMessage: message,
    );
  }

  ReviewState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderEntity? entity,
  }) {
    return ReviewState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
    );
  }
}
