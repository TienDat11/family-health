part of 'complain_bloc.dart';

class ComplainState extends BaseBlocState {
  final String? orderId;
  final String? transactionId;
  final QualityOfServiceComplainType? orderComplainType;
  final TransactionComplainType? transactionComplainType;
  final ComplainIssueType? issueType;
  final String? complain;
  final List<XFile> issueImages;
  final bool isTransactionComplain;

  ComplainState({
    super.errorMessage,
    super.isLoading,
    super.isInitialLoading,
    this.orderId,
    this.transactionId,
    this.orderComplainType,
    this.transactionComplainType,
    this.issueType,
    this.complain,
    this.issueImages = const [],
    this.isTransactionComplain = false,
  });

  factory ComplainState.initial() {
    return ComplainState(
      errorMessage: '',
      isLoading: false,
      isInitialLoading: false,
    );
  }

  ComplainState copyWith({
    String? errorMessage,
    bool? isLoading,
    bool? isInitialLoading,
    String? orderId,
    String? transactionId,
    QualityOfServiceComplainType? orderComplainType,
    TransactionComplainType? transactionComplainType,
    ComplainIssueType? issueType,
    String? complain,
    List<XFile>? issueImages,
    bool? isTransactionComplain,
  }) {
    return ComplainState(
      errorMessage: errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      orderId: orderId ?? this.orderId,
      transactionId: transactionId ?? this.transactionId,
      orderComplainType: orderComplainType ?? this.orderComplainType,
      transactionComplainType: transactionComplainType ?? this.transactionComplainType,
      issueType: issueType ?? this.issueType,
      complain: complain ?? this.complain,
      issueImages: issueImages ?? this.issueImages,
      isTransactionComplain: isTransactionComplain ?? this.isTransactionComplain,
    );
  }

  // Helper getters for backward compatibility
  QualityOfServiceComplainType? get type => orderComplainType;
}
