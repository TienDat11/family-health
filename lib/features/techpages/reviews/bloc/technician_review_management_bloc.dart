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

class TechnicianReviewManagementBloc
    extends BaseBloc<TechnicianReviewEvent, TechnicianReviewState> {
  final RatingListUsecase ratingListUsecase;

  TechnicianReviewManagementBloc({required this.ratingListUsecase})
      : super(TechnicianReviewState.initialize()) {
    on<FetchTechnicianReviewsEvent>(_onFetchTechnicianReviews);
    on<UpdateStarFilterEvent>((event, emit) {
      emit(state.copyWith(selectedStarFilter: event.starFilter));
    });
    on<FetchInitalTechnicianReviewsEvent>(_onFetchInitalTechnicianReviews);
    on<ToggleExpandedEvent>((event, emit) {
      emit(state.copyWith(isExpanded: event.isExpanded));
    });
    on<ApplyReviewFilterEvent>(_onApplyFilter);
    on<ResetReviewFiltersEvent>(_onResetFiltersAndReload);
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
      final reviews = response.data.map((model) => model.toEntity()).toList();
      emit(state.copyWith(
        isLoading: false,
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

  Future<void> _onFetchInitalTechnicianReviews(
    FetchInitalTechnicianReviewsEvent event,
    Emitter<TechnicianReviewState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(isLoading: true));
    try {
      ratingListUsecase.setParams(RatingListRequest(search: ''));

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
        errorMessage: null,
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

  List<ServiceComboDetailRatingCountEntity> extractRatingCounts(
      List<RatingEntity> reviews) {
    final Map<int, int> countMap = {};
    for (var review in reviews) {
      final star = (review.star ?? 0).round();
      countMap[star] = (countMap[star] ?? 0) + 1;
    }
    return countMap.entries
        .map((e) =>
            ServiceComboDetailRatingCountEntity(star: e.key, count: e.value))
        .toList();
  }

  Future<void> _onApplyFilter(
    ApplyReviewFilterEvent event,
    Emitter<TechnicianReviewState> emit,
  ) async {
    emit(state.copyWith(
        filterDate: event.date,
        filterStar: event.star,
        filterResponseStatus: event.status));

    final req = RatingListRequest.fromFilters(
      date: event.date,
      star: event.star,
      responseStatus: event.status,
      page: 1,
      limit: 20,
    );

    emit(state.copyWith(isLoadingList: true, errorMessage: null));
    try {
      ratingListUsecase.setParams(req);
      final res = await ratingListUsecase.exec();
      final reviews = res.data.map((e) => e.toEntity()).toList();

      emit(state.copyWith(
        isLoadingList: false,
        reviews: reviews,
        isInitialLoading: false,
        errorMessage: null,
        filterDate: null,
        filterStar: null,
        filterResponseStatus: null,
      ));
      event.onDone?.call();
    } catch (e) {
      emit(state.copyWith(
        isLoadingList: false,
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onResetFiltersAndReload(
    ResetReviewFiltersEvent event,
    Emitter<TechnicianReviewState> emit,
  ) async {
    emit(state.copyWith(
      filterDate: null,
      filterStar: null,
      filterResponseStatus: null,
      isLoading: true,
      errorMessage: null,
    ));
    try {
      ratingListUsecase.setParams(RatingListRequest(search: ''));
      final response = await ratingListUsecase.exec();
      final reviews = response.data.map((m) => m.toEntity()).toList();
      final avg = calculateAverage(reviews);
      final counts = extractRatingCounts(reviews);

      emit(state.copyWith(
        isLoading: false,
        isInitialLoading: false,
        errorMessage: null,
        totalRatings: response.total,
        averageRating: avg,
        ratingCounts: counts,
        reviews: reviews,
      ));
      event.onDone?.call();
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }
}
