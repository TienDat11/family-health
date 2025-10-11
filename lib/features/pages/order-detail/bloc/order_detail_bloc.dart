import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'order_detail_event.dart';
part 'order_detail_state.dart';

class OrderDetailBloc extends BaseBloc<OrderDetailEvent, OrderDetailState> {
  final FetchOrderDetailUseCase fetchOrderDetail;

  OrderDetailBloc({
    required this.fetchOrderDetail,
  }) : super(OrderDetailState.initialize()) {
    on<InitialOrderDetailEvent>(_onInitialOrderDetail);
    on<RefreshOrderDetailEvent>(_onRefreshOrderDetail);
  }

  FutureOr<void> _onInitialOrderDetail(
    InitialOrderDetailEvent event,
    Emitter<OrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchOrderDetail.setParams(event.id);
      OrderEntity result = await fetchOrderDetail.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        entity: result,
        address: result.address,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onRefreshOrderDetail(
    RefreshOrderDetailEvent event,
    Emitter<OrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(isLoading: true));
    try {
      fetchOrderDetail.setParams(event.id);
      final result = await fetchOrderDetail.exec();
      emit(state.copyWith(
        isLoading: false,
        entity: result,
        address: result.address,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isLoading: false));
    }
    LogUtils.methodOut();
  }
}
