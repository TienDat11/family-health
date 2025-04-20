import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/service_combo_detail_rating_count_request.dart';
import 'package:glasses/domain/entities/service_combo_detail_rating_count_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/usecases/cart_usecases.dart';
import 'package:glasses/domain/usecases/service_combo_detail_rating_count_usecase.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'service_detail_event.dart';
part 'service_detail_state.dart';

class ServiceDetailBloc
    extends BaseBloc<ServiceDetailEvent, ServiceDetailState> {
  final FetchPackageDetailUseCase fetchPackage;
  final ServiceComboDetailRatingCountUseCase getRatingCountByStar;

  ServiceDetailBloc({
    required this.fetchPackage,
    required this.getRatingCountByStar,
  }) : super(ServiceDetailState.initialize()) {
    on<FetchServiceDetailEvent>(_fetchServiceDetail);
    on<SelectedPackageEvent>(_onSelectedPackage);
    on<UpdateStarFilterEvent>((event, emit) {
      emit(state.copyWith(selectedStarFilter: event.starFilter));
    });
    on<ToggleExpandedEvent>((event, emit) {
      emit(state.copyWith(isExpanded: event.isExpanded));
    });
  }

  FutureOr<void> _fetchServiceDetail(
    FetchServiceDetailEvent event,
    Emitter<ServiceDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchPackage.setParams(event.id);
      ServiceEntity entity = await fetchPackage.exec();
      getRatingCountByStar.setParams(
        ServiceComboDetailRatingCountRequest(
          packageId: entity.id,
        ),
      );
      final ratingResult = await getRatingCountByStar.exec();
      emit(state.copyWith(
        entity: entity,
        ratingCounts: ratingResult.data,
        isInitialLoading: false,
      ));
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectedPackage(
    SelectedPackageEvent event,
    Emitter<ServiceDetailState> emit,
  ) {
    LogUtils.methodIn();
    List<PackageServiceEntity> selectedPackages =
        List.from(state.selectedPackages);
    List<PackageServiceEntity>? packages = state.entity?.packages;
    if (selectedPackages.map((e) => e.id).contains(event.id)) {
      selectedPackages.removeWhere((e) => e.id == event.id);
    } else {
      PackageServiceEntity? entity =
          packages?.firstWhere((e) => e.id == event.id);
      if (entity != null) {
        selectedPackages.add(entity);
      }
    }
    emit(state.copyWith(selectedPackages: selectedPackages));
    LogUtils.methodOut();
  }
}
