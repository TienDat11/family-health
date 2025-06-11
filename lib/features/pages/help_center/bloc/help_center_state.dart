part of 'help_center_bloc.dart';

class HelpCenterState extends BaseBlocState {
  final List<FaqModel> faqs;
  final List<FaqCategoryEntity> faqCategory;
  final String? selectedCategoryId;

  HelpCenterState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.faqs = const [],
    this.faqCategory = const [],
    this.selectedCategoryId,
  });

  factory HelpCenterState.initialize() {
    return HelpCenterState(isInitialLoading: true);
  }

  HelpCenterState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<FaqModel>? faqs,
    List<FaqCategoryEntity>? faqCategory,
    String? selectedCategoryId,
  }) {
    return HelpCenterState(
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      faqs: faqs ?? this.faqs,
      faqCategory: faqCategory ?? this.faqCategory,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
    );
  }
}
