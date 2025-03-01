part of 'language_bloc.dart';

class LanguageState extends BaseBlocState {
  final Locale locale;

  LanguageState({
    required this.locale,
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
  });

  factory LanguageState.initialize() {
    return LanguageState(
      locale: const Locale.fromSubtags(languageCode: 'en'),
      isInitialLoading: false,
      errorMessage: Constants.kEmpty,
      isLoading: false,
    );
  }

  LanguageState copyWith({Locale? locale}) {
    return LanguageState(
      locale: locale ?? this.locale,
    );
  }
}
