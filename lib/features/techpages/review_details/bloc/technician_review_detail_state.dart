part of 'technician_review_detail_bloc.dart';

class TechnicianReviewDetailState extends BaseBlocState {
  final RatingDetailEntity? review;
  final String? successMessage;

  TechnicianReviewDetailState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.review,
    this.successMessage,
  });

  factory TechnicianReviewDetailState.initialize() {
    return TechnicianReviewDetailState(isInitialLoading: true);
  }

  TechnicianReviewDetailState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    RatingDetailEntity? review,
    String? successMessage,
  }) {
    return TechnicianReviewDetailState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      review: review ?? this.review,
      successMessage: successMessage ?? this.successMessage,
    );
  }
}