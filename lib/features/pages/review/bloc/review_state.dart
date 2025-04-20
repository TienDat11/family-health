part of 'review_bloc.dart';

class ReviewState extends BaseBlocState {
  OrderEntity? entity;
  final bool isSubmitting;
  final bool submitSuccess;
  final String? submitError;
  final int successfulSubmissions;
  final List<String> submissionErrors;

  ReviewState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.entity,
    this.isSubmitting = false,
    this.submitSuccess = false,
    this.submitError,
    this.successfulSubmissions = 0,
    this.submissionErrors = const [],
  });

  factory ReviewState.initialize() {
    return ReviewState(
      isLoading: false,
      isInitialLoading: true,
      errorMessage: null,
      entity: null,
      isSubmitting: false,
      submitSuccess: false,
      submitError: null,
      successfulSubmissions: 0,
      submissionErrors: [],
    );
  }

  ReviewState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    OrderEntity? entity,
    bool? isSubmitting,
    bool? submitSuccess,
    String? submitError,
    int? successfulSubmissions,
    List<String>? submissionErrors,
  }) {
    return ReviewState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      submitSuccess: submitSuccess ?? this.submitSuccess,
      submitError: submitError ?? this.submitError,
      successfulSubmissions: successfulSubmissions ?? this.successfulSubmissions,
      submissionErrors: submissionErrors ?? this.submissionErrors,
    );
  }
}
