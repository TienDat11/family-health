part of 'language_bloc.dart';

class LanguageEvent extends BaseEvent {}

class LanguageInitial extends LanguageEvent {
  LanguageInitial();
}

class LanguageChanged extends LanguageEvent {
  final Locale locale;
  LanguageChanged({
    required this.locale,
  });
}
