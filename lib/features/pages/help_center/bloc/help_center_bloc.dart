import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/usecases/faq_usecases.dart';
import 'package:glasses/core/base_state.dart';

part 'help_center_event.dart';
part 'help_center_state.dart';

class HelpCenterBloc extends BaseBloc<HelpCenterEvent, HelpCenterState> {
  final FaqUsecases faqUsecases;

  HelpCenterBloc({required this.faqUsecases})
      : super(HelpCenterState.initialize()) {
    on<FetchFaqsEvent>(_onFetchFaqs);
  }

  Future<void> _onFetchFaqs(
    FetchFaqsEvent event,
    Emitter<HelpCenterState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final response = await faqUsecases.exec();
      emit(state.copyWith(
        isLoading: false,
        faqs: response.data,
        isInitialLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
        isInitialLoading: false,
      ));
    }
  }
}
