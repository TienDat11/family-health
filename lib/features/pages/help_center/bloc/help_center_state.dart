part of 'help_center_bloc.dart';

class HelpCenterState extends BaseBlocState {
  final List<FaqModel> faqs;

  HelpCenterState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.faqs = const [],
  });

  factory HelpCenterState.initialize() {
    return HelpCenterState(isInitialLoading: true);
  }

  HelpCenterState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<FaqModel>? faqs,
  }) {
    return HelpCenterState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      faqs: faqs ?? this.faqs,
    );
  }
}
