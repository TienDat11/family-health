import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/rating_request.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/rating_entity.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/domain/usecases/rating_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'review_event.dart';
part 'review_state.dart';

class ReviewBloc extends BaseBloc<ReviewEvent, ReviewState> {
  final FetchOrderDetailUseCase fetchOrderDetail;
  final RatingUseCase ratingUseCase;

  ReviewBloc({
    required this.fetchOrderDetail,
    required this.ratingUseCase,
  }) : super(ReviewState.initialize()) {
    on<InitialReviewEvent>(_onInitialReview);
    on<SubmitReviewEvent>(_onSubmitReview);
  }

  FutureOr<void> _onInitialReview(
      InitialReviewEvent event,
      Emitter<ReviewState> emit,
      ) async {
    LogUtils.methodIn();
    try {
      fetchOrderDetail.setParams(event.orderId);
      OrderEntity entity = await fetchOrderDetail.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        entity: entity,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  Future<void> _onSubmitReview(
      SubmitReviewEvent event,
      Emitter<ReviewState> emit,
      ) async {
    emit(state.copyWith(
      isSubmitting: true,
      submitError: null,
      submitSuccess: false,
      successfulSubmissions: 0,
      submissionErrors: [],
    ));

    try {
      final results = await Future.wait(event.ratings.map((rating) async {
        try {
          final params = RatingRequest(
            star: rating.star,
            content: rating.content,
            monthComboId: rating.type == 'combo' ? rating.monthComboId : null,
            serviceId: rating.type == 'service' ? rating.serviceId : null,
            type: rating.type,
          );
          ratingUseCase.setParams(params);
          await ratingUseCase.exec();
          return true;
        } catch (e) {
          LogUtils.e('Lỗi khi gửi đánh giá ${rating.type}: $e');
          return false;
        }
      }));

      final successfulCount = results.where((result) => result).length;
      final allSuccess = results.every((result) => result);

      if (allSuccess) {
        emit(state.copyWith(
          isSubmitting: false,
          submitSuccess: true,
          successfulSubmissions: successfulCount,
        ));
      } else {
        emit(state.copyWith(
          isSubmitting: false,
          submitSuccess: false,
          submitError: 'Một số đánh giá không gửi được',
          successfulSubmissions: successfulCount,
          submissionErrors: results
              .asMap()
              .entries
              .where((entry) => !entry.value)
              .map((entry) => 'Đánh giá ${entry.key + 1}: Thất bại')
              .toList(),
        ));
      }
    } catch (e) {
      LogUtils.e('Lỗi tổng quát khi gửi đánh giá: $e');
      emit(state.copyWith(
        isSubmitting: false,
        submitSuccess: false,
        submitError: 'Không thể gửi đánh giá: ${e.toString()}',
        successfulSubmissions: 0,
        submissionErrors: ['Lỗi tổng quát: ${e.toString()}'],
      ));
    }
  }
}
