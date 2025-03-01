import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'language_event.dart';
part 'language_state.dart';

class LanguageBloc extends BaseBloc<LanguageEvent, LanguageState> {
  final StorageRepository storage;

  LanguageBloc({
    required this.storage,
  }) : super(LanguageState.initialize()) {
    on<LanguageInitial>(_onLanguageInitial);
    on<LanguageChanged>(_onLanguageChanged);
  }

  FutureOr<void> _onLanguageInitial(
    LanguageInitial event,
    Emitter<LanguageState> emit,
  ) {
    Locale savedLocale = storage.getLocale();
    emit(state.copyWith(locale: savedLocale));
  }

  FutureOr<void> _onLanguageChanged(
    LanguageChanged event,
    Emitter<LanguageState> emit,
  ) {
    storage.setLocale(event.locale.languageCode);
    emit(state.copyWith(locale: event.locale));
  }
}
