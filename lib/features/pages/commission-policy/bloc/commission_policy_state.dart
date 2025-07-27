part of 'commission_policy_bloc.dart';

class CommissionPolicyState extends BaseBlocState {
  final FaqListResponseModel? faqList;
  CommissionPolicyState({
    bool isInitialLoading = false,
    bool isLoading = false,
    String? errorMessage,
    this.faqList,
  }) : super(
          isInitialLoading: isInitialLoading,
          isLoading: isLoading,
          errorMessage: errorMessage,
        );

  CommissionPolicyState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    FaqListResponseModel? faqList,
  }) {
    return CommissionPolicyState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      faqList: faqList ?? this.faqList,
    );
  }

  static CommissionPolicyState initial() =>
      CommissionPolicyState(isInitialLoading: true);
}
