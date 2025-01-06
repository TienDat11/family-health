import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'technician_order_detail_event.dart';
part 'technician_order_detail_state.dart';

class TechnicianOrderDetailBloc
    extends BaseBloc<TechnicianOrderDetailEvent, TechnicianOrderDetailState> {
  final FetchOrderDetailUseCase fetchOrder;
  // final ConfirmTechnicianOrderUseCase confirmOrder;
  // final CancelTechnicianOrderUseCase cancelOrder;
  final StorageRepository storage;

  TechnicianOrderDetailBloc({
    required this.fetchOrder,
    // required this.confirmOrder,
    // required this.cancelOrder,
    required this.storage,
  }) : super(TechnicianOrderDetailState.initialize()) {
    on<InitializeOrderDetailEvent>(_onInitializeOrder);
    // on<RefreshOrderListEvent>(_onRefreshOrderList);
    // on<ChangedOrderStatusEvent>(_onChangedOrderStatus);
    on<OnConfirmOrderRequestEvent>(_onConfirmOrderRequest);
    on<OnCancelOrderRequestEvent>(_onCancelOrderRequest);
  }

  FutureOr<void> _onInitializeOrder(
    InitializeOrderDetailEvent event,
    Emitter<TechnicianOrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchOrder.setParams(event.id);
      final OrderEntity entity = await fetchOrder.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        entity: entity,
        client: entity.client,
      ));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onConfirmOrderRequest(
    OnConfirmOrderRequestEvent event,
    Emitter<TechnicianOrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    // try {
    //   emit(state.copyWith(isLoading: true));
    //   confirmOrder.setParams(event.entity);
    //   await confirmOrder.exec();
    //   await refreshing(emit: emit);
    // } catch (e) {
    //   LogUtils.e(e.toString());
    // }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }

  FutureOr<void> _onCancelOrderRequest(
    OnCancelOrderRequestEvent event,
    Emitter<TechnicianOrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    // try {
    //   emit(state.copyWith(isLoading: true));
    //   cancelOrder.setParams(event.entity);
    //   await cancelOrder.exec();
    //   await refreshing(emit: emit);
    // } catch (e) {
    //   LogUtils.e(e.toString());
    // }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }
}
