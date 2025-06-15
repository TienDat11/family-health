import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/entities/faq_category_entity.dart';
import 'package:glasses/domain/usecases/faq_category_usecases.dart';
import 'package:glasses/domain/usecases/faq_usecases.dart';
import 'package:glasses/core/base_state.dart';

part 'help_center_event.dart';
part 'help_center_state.dart';

class HelpCenterBloc extends BaseBloc<HelpCenterEvent, HelpCenterState> {
  final FaqUsecases faqUsecases;
  final FaqCategoryUsecases faqCategoryUsecases;

  HelpCenterBloc({required this.faqUsecases, required this.faqCategoryUsecases})
      : super(HelpCenterState.initialize()) {
    on<FetchFaqsEvent>(_onFetchFaqs);
    on<ChangeFaqCategoryEvent>(_onChangeFaqCategory);
  }

  Future<void> _onFetchFaqs(
    FetchFaqsEvent event,
    Emitter<HelpCenterState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final faqCategory = await faqCategoryUsecases.exec();
      if (faqCategory.isNotEmpty) {
        faqUsecases.setParams(faqCategory[0].id);
        final response = await faqUsecases.exec();
        emit(state.copyWith(
          isLoading: false,
          faqs: response.data,
          faqCategory: faqCategory,
          isInitialLoading: false,
          selectedCategoryId: faqCategory[0].id,
        ));
      } else {
        emit(state.copyWith(
          isLoading: false,
          isInitialLoading: false,
          errorMessage: 'No FAQ categories available',
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
        isInitialLoading: false,
      ));
    }
  }

  Future<void> _onChangeFaqCategory(
    ChangeFaqCategoryEvent event,
    Emitter<HelpCenterState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      faqUsecases.setParams(event.categoryId);
      final response = await faqUsecases.exec();
      emit(state.copyWith(
        isLoading: false,
        faqs: response.data,
        selectedCategoryId: event.categoryId,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }
}
