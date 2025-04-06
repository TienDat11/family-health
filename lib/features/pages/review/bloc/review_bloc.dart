import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'review_event.dart';
part 'review_state.dart';

class ReviewBloc extends BaseBloc<ReviewEvent, ReviewState> {
  final FetchOrderDetailUseCase fetchOrderDetail;
  ReviewBloc({
    required this.fetchOrderDetail,
  }) : super(ReviewState.initialize()) {
    on<InitialReviewEvent>(_onInitialReview);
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
}
