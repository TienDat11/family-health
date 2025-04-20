import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/rating_review_model.dart';
import 'package:glasses/data/requests/rating_list_request.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/domain/entities/service_combo_detail_rating_count_entity.dart';
import 'package:glasses/domain/usecases/rating_list_usecase.dart';
import 'package:glasses/shared/utils/log_utils.dart';


part 'technician_review_management_event.dart';
part 'technician_review_management_state.dart';

class TechnicianReviewManagementBloc extends BaseBloc<TechnicianReviewEvent, TechnicianReviewState> {
  final RatingListUsecase ratingListUsecase;

  TechnicianReviewManagementBloc({required this.ratingListUsecase}) : super(TechnicianReviewState.initialize()) {
    on<FetchTechnicianReviewsEvent>(_onFetchTechnicianReviews);
    on<UpdateStarFilterEvent>((event, emit) {
      emit(state.copyWith(selectedStarFilter: event.starFilter));
    });
    on<ToggleExpandedEvent>((event, emit) {
      emit(state.copyWith(isExpanded: event.isExpanded));
    });
  }

  Future<void> _onFetchTechnicianReviews(
      FetchTechnicianReviewsEvent event,
      Emitter<TechnicianReviewState> emit,
      ) async {
    LogUtils.methodIn();
    emit(state.copyWith(isLoading: true));
    try {
      final request = event.params ?? RatingListRequest();
      ratingListUsecase.setParams(request);
      final response = await ratingListUsecase.exec();
      final totalRatings = response.total;
      final reviews = response.data.map((model) => model.toEntity()).toList();
      final averageRating = calculateAverage(reviews);
      final ratingCounts = extractRatingCounts(reviews);
      emit(state.copyWith(
        isLoading: false,
        totalRatings: totalRatings,
        averageRating: averageRating,
        ratingCounts: ratingCounts,
        reviews: reviews,
        isInitialLoading: false,
      ));
      event.onSuccess?.call();
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
        isInitialLoading: false,
      ));
      event.onFailure?.call();
    }
    LogUtils.methodOut();
  }

  double calculateAverage(List<RatingEntity> reviews) {
    if (reviews.isEmpty) return 0.0;
    final totalStars = reviews.fold(0.0, (sum, item) => sum + (item.star ?? 0));
    return totalStars / reviews.length;
  }

  List<ServiceComboDetailRatingCountEntity> extractRatingCounts(List<RatingEntity> reviews) {
    final Map<int, int> countMap = {};
    for (var review in reviews) {
      final star = (review.star ?? 0).round();
      countMap[star] = (countMap[star] ?? 0) + 1;
    }
    return countMap.entries.map((e) => ServiceComboDetailRatingCountEntity(star: e.key, count: e.value)).toList();
  }
}
