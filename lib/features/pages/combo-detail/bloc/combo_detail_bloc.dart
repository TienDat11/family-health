import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'combo_detail_event.dart';
part 'combo_detail_state.dart';

class ComboDetailBloc extends BaseBloc<ComboDetailEvent, ComboDetailState> {
  final FetchComboDetailUseCase fetchCombo;

  ComboDetailBloc({
    required this.fetchCombo,
  }) : super(ComboDetailState.initialize()) {
    on<FetchComboDetailEvent>(_fetchServiceDetail);
    on<SelectedPackageEvent>(_onSelectedPackage);
  }

  FutureOr<void> _fetchServiceDetail(
    FetchComboDetailEvent event,
    Emitter<ComboDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchCombo.setParams(event.id);
      ComboEntity entity = await fetchCombo.exec();
      emit(state.copyWith(entity: entity, isInitialLoading: false));
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectedPackage(
    SelectedPackageEvent event,
    Emitter<ComboDetailState> emit,
  ) {
    // LogUtils.methodIn();
    // List<PackageServiceEntity> selectedPackages =
    //     List.from(state.selectedPackages);
    // List<PackageServiceEntity>? packages = state.entity?.packages;
    // if (selectedPackages.map((e) => e.id).contains(event.id)) {
    //   selectedPackages.removeWhere((e) => e.id == event.id);
    // } else {
    //   PackageServiceEntity? entity =
    //       packages?.firstWhere((e) => e.id == event.id);
    //   if (entity != null) {
    //     selectedPackages.add(entity);
    //   }
    // }
    // emit(state.copyWith(selectedPackages: selectedPackages));
    // LogUtils.methodOut();
  }
}
