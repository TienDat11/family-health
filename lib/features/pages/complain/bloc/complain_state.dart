part of 'complain_bloc.dart';

class ComplainState extends BaseBlocState {
  final String? orderId;
  final QualityOfServiceComplainType? type;
  final String? complain;
  final List<XFile> issueImages;

  ComplainState({
    super.errorMessage,
    super.isLoading,
    super.isInitialLoading,
    this.orderId,
    this.type,
    this.complain,
    this.issueImages = const [],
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
    QualityOfServiceComplainType? type,
    String? complain,
    List<XFile>? issueImages,
  }) {
    return ComplainState(
      errorMessage: errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      orderId: orderId ?? this.orderId,
      type: type ?? this.type,
      complain: complain ?? this.complain,
      issueImages: issueImages ?? this.issueImages,
    );
  }
}
