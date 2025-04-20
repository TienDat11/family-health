import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';
import 'package:glasses/domain/usecases/fetch_rating_detail_use_case.dart';

part 'technician_review_detail_event.dart';
part 'technician_review_detail_state.dart';

class TechnicianReviewDetailBloc extends BaseBloc<TechnicianReviewDetailEvent, TechnicianReviewDetailState> {
  final FetchRatingDetailUseCase fetchRatingDetailUseCase;

  TechnicianReviewDetailBloc({required this.fetchRatingDetailUseCase})
      : super(TechnicianReviewDetailState.initialize()) {
    on<FetchTechnicianReviewDetailEvent>(_onFetchTechnicianReviewDetail);
  }

  Future<void> _onFetchTechnicianReviewDetail(
      FetchTechnicianReviewDetailEvent event,
      Emitter<TechnicianReviewDetailState> emit,
      ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      fetchRatingDetailUseCase.setParams(event.id);
      final review = await fetchRatingDetailUseCase.exec();
      emit(state.copyWith(isLoading: false, review: review, isInitialLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString(), isInitialLoading: false));
    }
  }
}