part of 'complain_detail_bloc.dart';

class ComplainDetailState extends BaseBlocState {
  final bool isInitialLoading;
  final String? errorMessage;
  final ComplainDetailEntity? complain;

  ComplainDetailState({
    this.isInitialLoading = false,
    this.errorMessage,
    this.complain,
  });

  ComplainDetailState copyWith({
    bool? isInitialLoading,
    String? errorMessage,
    ComplainDetailEntity? complain,
  }) {
    return ComplainDetailState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage,
      complain: complain ?? this.complain,
    );
  }
} 