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
    try {
      fetchOrderDetail.setParams(event.orderId);
      OrderEntity entity = await fetchOrderDetail.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        entity: entity,
      ));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false, errorMessage: e.toString()));
    }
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

    final currentOrder = state.entity;
    if (currentOrder == null || currentOrder.id == null) {
      emit(state.copyWith(
        isSubmitting: false,
        submitSuccess: false,
        submitError: 'Không tìm thấy đơn hàng để gắn đánh giá',
        successfulSubmissions: 0,
        submissionErrors: ['Order id trống'],
      ));
      return;
    }

    final List<bool> results = [];
    final List<String> errors = [];
    for (var i = 0; i < event.ratings.length; i++) {
      final rating = event.ratings[i];
      try {
        final params = RatingRequest(
          star: rating.star,
          content: rating.content ?? '',
          orderId: currentOrder.id!,
        );
        ratingUseCase.setParams(params);
        await ratingUseCase.exec();
        results.add(true);
      } catch (e, st) {
        LogUtils.e('Submit rating #${i + 1} failed');
        results.add(false);
        errors.add('Đánh giá ${i + 1}: ${e.toString()}');
      }
    }

    final successfulCount = results.where((r) => r).length;
    final allSuccess = results.isNotEmpty && results.every((r) => r);

    if (allSuccess) {
      emit(state.copyWith(
        isSubmitting: false,
        submitSuccess: true,
        successfulSubmissions: successfulCount,
        submissionErrors: [],
      ));
    } else {
      emit(state.copyWith(
        isSubmitting: false,
        submitSuccess: false,
        submitError: 'Một số đánh giá không gửi được',
        successfulSubmissions: successfulCount,
        submissionErrors: errors,
      ));
    }
  }
}
