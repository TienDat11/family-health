import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/technician_review_feed_back_request.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';
import 'package:glasses/domain/usecases/fetch_rating_detail_use_case.dart';
import 'package:glasses/domain/usecases/submit_feed_back_technician_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_review_detail_event.dart';
part 'technician_review_detail_state.dart';

class TechnicianReviewDetailBloc
    extends BaseBloc<TechnicianReviewDetailEvent, TechnicianReviewDetailState> {
  final FetchRatingDetailUseCase fetchRatingDetailUseCase;
  final SubmitFeedBackTechnicianUsecases submitFeedBackUseCase;

  TechnicianReviewDetailBloc({
    required this.fetchRatingDetailUseCase,
    required this.submitFeedBackUseCase,
  }) : super(TechnicianReviewDetailState.initialize()) {
    on<FetchTechnicianReviewDetailEvent>(_onFetchTechnicianReviewDetail);
    on<SubmitTechnicianReviewFeedbackEvent>(_onSubmitTechnicianReviewFeedback);
  }

  Future<void> _onFetchTechnicianReviewDetail(
    FetchTechnicianReviewDetailEvent event,
    Emitter<TechnicianReviewDetailState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      fetchRatingDetailUseCase.setParams(event.id);
      final review = await fetchRatingDetailUseCase.exec();
      LogUtils.d(
          'Tôi đang muốn xem trong này có gì nhỉ ${review.orderId?.orderCode} ${review.clientId?.username} ${review.clientId?.gender} ${review.clientId?.country}');
      emit(state.copyWith(
          isLoading: false, review: review, isInitialLoading: false));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false,
          errorMessage: e.toString(),
          isInitialLoading: false));
    }
  }

  Future<void> _onSubmitTechnicianReviewFeedback(
      SubmitTechnicianReviewFeedbackEvent event,
      Emitter<TechnicianReviewDetailState> emit,
      ) async {
    if (state.review == null) {
      emit(state.copyWith(errorMessage: 'Không có đánh giá để gửi phản hồi'));
      return;
    }
    try {
      final request = TechnicianReviewFeedBackRequest(
        ratingId: state.review!.id,
        content: event.content,
      );
      submitFeedBackUseCase.setParams(request);
      await submitFeedBackUseCase.exec();
      emit(state.copyWith(successMessage: 'Phản hồi đã được gửi thành công'));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }
}
