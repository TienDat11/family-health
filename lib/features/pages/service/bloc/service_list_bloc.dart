import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'service_list_event.dart';
part 'service_list_state.dart';

class ServiceListBloc extends BaseBloc<ServiceListEvent, ServiceListState> {
  final FetchServiceListUseCase fetchPackages;
  final FetchComboListUseCase fetchCombos;
  ServiceListBloc({
    required this.fetchPackages,
    required this.fetchCombos,
  }) : super(ServiceListState.initialize()) {
    on<ServiceListInitialize>(_onServiceListInitialize);
    on<SinglePackageListRefresh>(_onSinglePackageRefresh);
    on<ComboPackageListRefresh>(_onComboPackageRefresh);
    on<LoadMoreSinglePackageList>(_onLoadMoreSinglePackage);
    on<LoadMoreComboPackageList>(_onLoadMoreComboPackage);
  }

  FutureOr<void> _onServiceListInitialize(
    ServiceListInitialize event,
    Emitter<ServiceListState> emit,
  ) async {
    LogUtils.methodIn();

    try {
      fetchPackages.setParams(ServiceParams(
        page: 1,
        limited: Constants.kSinglePackageLimit,
        perPage: Constants.kSinglePackageLimit,
      ));
      fetchCombos.setParams(ServiceParams(
        page: 1,
        limited: Constants.kComboPackageLimit,
        perPage: Constants.kComboPackageLimit,
      ));

      final packageResponse = await fetchPackages.exec();
      int packageTotal = packageResponse.totalElements;
      List<ServiceListEntity> packages = packageResponse.items.map((e) {
        return e.toListEntity();
      }).toList();

      final comboResponse = await fetchCombos.exec();
      int comboTotal = comboResponse.totalElements;
      List<ComboListEntity> combos = comboResponse.items.map((e) {
        return e.toListEntity();
      }).toList();

      emit(state.copyWith(
        packages: packages,
        combos: combos,
        hasComboReachedEnd: comboTotal == combos.length,
        hasPackageReachedEnd: packageTotal == packages.length,
        isInitialLoading: false,
      ));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSinglePackageRefresh(
    SinglePackageListRefresh event,
    Emitter<ServiceListState> emit,
  ) async {
    LogUtils.methodIn();

    try {
      // loading
      emit(state.startSinglePackageRefreshing());
      fetchPackages.setParams(ServiceParams(
        page: 1,
        limited: Constants.kSinglePackageLimit,
        perPage: Constants.kSinglePackageLimit,
      ));
      final packageResponse = await fetchPackages.exec();
      int packageTotal = packageResponse.totalElements;
      List<ServiceListEntity> packages = packageResponse.items.map((e) {
        return e.toListEntity();
      }).toList();

      emit(state.copyWith(
        packages: packages,
        currentPackagePage: 1,
        isSingleRefreshing: false,
        hasPackageReachedEnd: packageTotal == packages.length,
      ));
    } on Exception catch (e) {
      emit(state.endSinglePackageRefreshing());
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onComboPackageRefresh(
    ComboPackageListRefresh event,
    Emitter<ServiceListState> emit,
  ) async {
    LogUtils.methodIn();

    try {
      // loading
      emit(state.startComboPackageRefreshing());

      fetchCombos.setParams(ServiceParams(
        page: 1,
        limited: Constants.kComboPackageLimit,
        perPage: Constants.kComboPackageLimit,
      ));

      final comboResponse = await fetchCombos.exec();
      int comboTotal = comboResponse.totalElements;
      List<ComboListEntity> combos = comboResponse.items.map((e) {
        return e.toListEntity();
      }).toList();

      emit(state.copyWith(
        combos: combos,
        currentComboPage: 1,
        isComboRefreshing: false,
        hasComboReachedEnd: comboTotal == combos.length,
      ));
    } on Exception catch (e) {
      emit(state.endComboPackageRefreshing());
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onLoadMoreSinglePackage(
    LoadMoreSinglePackageList event,
    Emitter<ServiceListState> emit,
  ) async {
    LogUtils.methodIn();
    if (state.isSingleLoadingMore ||
        state.hasPackageReachedEnd ||
        state.isInitialLoading) {
      return;
    }
    emit(state.startSinglePackageLoadingMore());
    try {
      final nextPage = state.currentPackagePage + 1;
      fetchPackages.setParams(ServiceParams(
        page: nextPage,
        limited: Constants.kSinglePackageLimit,
        perPage: Constants.kSinglePackageLimit,
      ));

      final packageResponse = await fetchPackages.exec();
      int packageTotal = packageResponse.totalElements;
      List<ServiceListEntity> packages = packageResponse.items.map((e) {
        return e.toListEntity();
      }).toList();

      List<ServiceListEntity> currentPackages = List.from(state.packages);
      currentPackages.addAll(packages);

      emit(state.copyWith(
        packages: currentPackages,
        isSingleLoadingMore: false,
        currentPackagePage: nextPage,
        hasPackageReachedEnd: packageTotal == currentPackages.length,
      ));
    } catch (e) {
      emit(state.endSinglePackageLoadingMore());
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onLoadMoreComboPackage(
    LoadMoreComboPackageList event,
    Emitter<ServiceListState> emit,
  ) async {
    LogUtils.methodIn();
    if (state.isComboLoadingMore ||
        state.hasComboReachedEnd ||
        state.isInitialLoading) {
      return;
    }
    emit(state.startComboPackageLoadingMore());
    try {
      final nextPage = state.currentComboPage + 1;
      fetchCombos.setParams(ServiceParams(
        page: nextPage,
        limited: Constants.kComboPackageLimit,
        perPage: Constants.kComboPackageLimit,
      ));

      final comboResponse = await fetchCombos.exec();
      int comboTotal = comboResponse.totalElements;
      List<ComboListEntity> combos = comboResponse.items.map((e) {
        return e.toListEntity();
      }).toList();

      List<ComboListEntity> currentCombos = List.from(state.combos);
      currentCombos.addAll(combos);

      emit(state.copyWith(
        combos: currentCombos,
        isComboLoadingMore: false,
        currentComboPage: nextPage,
        hasComboReachedEnd: comboTotal == currentCombos.length,
      ));
    } catch (e) {
      emit(state.endComboPackageLoadingMore());
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
