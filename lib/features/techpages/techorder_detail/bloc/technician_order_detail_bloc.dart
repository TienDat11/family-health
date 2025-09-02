import 'dart:async';
import 'dart:ui';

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

part 'technician_order_detail_event.dart';
part 'technician_order_detail_state.dart';

class TechnicianOrderDetailBloc
    extends BaseBloc<TechnicianOrderDetailEvent, TechnicianOrderDetailState> {
  final FetchOrderDetailUseCase fetchOrder;
  final FetchTechnicianOrderDetailUseCase fetchTechnicianOrder;
  final UpdateTechnicianOrderUseCase updateOrder;
  final CancelTechnicianOrderUseCase cancelOrder;
  final StorageRepository storage;

  TechnicianOrderDetailBloc({
    required this.fetchOrder,
    required this.fetchTechnicianOrder,
    required this.updateOrder,
    required this.cancelOrder,
    required this.storage,
  }) : super(TechnicianOrderDetailState.initialize()) {
    on<InitializeOrderDetailEvent>(_onInitializeOrder);
    on<OnUpdateOrderDetailRequestEvent>(_onUpdateOrderRequest);
    on<OnCompletedOrderDetailRequestEvent>(_onCompletedOrderRequest);
    on<OnCancelOrderDetailRequestEvent>(_onCancelOrderRequest);
  }

  FutureOr<void> _onInitializeOrder(
    InitializeOrderDetailEvent event,
    Emitter<TechnicianOrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      OrderEntity? entity;
      TechnicianOrderEntity? technicianOrder;
      fetchOrder.setParams(event.orderId);
      entity = await fetchOrder.exec();
      fetchTechnicianOrder.setParams(event.techOrderId);
      technicianOrder = await fetchTechnicianOrder.exec();

      emit(state.copyWith(
        isInitialLoading: false,
        entity: entity,
        technicianOrder: technicianOrder,
        client: entity.client,
      ));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onCompletedOrderRequest(
    OnCompletedOrderDetailRequestEvent event,
    Emitter<TechnicianOrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      updateOrder.setParams(event.orderId);
      updateOrder.setTechnicianOrderId(event.techOrderId);
      updateOrder.setTechnicianOrderStatus(event.status);
      await updateOrder.exec();
      OrderEntity? entity;
      TechnicianOrderEntity? technicianOrder;
      fetchOrder.setParams(event.orderId);
      entity = await fetchOrder.exec();
      fetchTechnicianOrder.setParams(event.techOrderId);
      technicianOrder = await fetchTechnicianOrder.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        entity: entity,
        technicianOrder: technicianOrder,
        client: entity.client,
      ));
      event.onSuccess?.call();
    } catch (e) {
      event.onFailure?.call();
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }

  FutureOr<void> _onUpdateOrderRequest(
    OnUpdateOrderDetailRequestEvent event,
    Emitter<TechnicianOrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      updateOrder.setParams(event.orderId);
      updateOrder.setTechnicianOrderId(event.techOrderId);
      updateOrder.setTechnicianOrderStatus(event.status);
      await updateOrder.exec();
      OrderEntity? entity;
      TechnicianOrderEntity? technicianOrder;
      fetchOrder.setParams(event.orderId);
      entity = await fetchOrder.exec();
      fetchTechnicianOrder.setParams(event.techOrderId);
      technicianOrder = await fetchTechnicianOrder.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        entity: entity,
        technicianOrder: technicianOrder,
        client: entity.client,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }

  FutureOr<void> _onCancelOrderRequest(
    OnCancelOrderDetailRequestEvent event,
    Emitter<TechnicianOrderDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      cancelOrder.setParams(
        technicianOrderId: event.techOrderId,
        orderId: event.orderId,
        reason: event.reason,
        description: event.note,
        penaltyMoney: event.penaltyMoney,
      );
      await cancelOrder.exec();
      OrderEntity? entity;
      TechnicianOrderEntity? technicianOrder;
      fetchOrder.setParams(event.orderId);
      entity = await fetchOrder.exec();
      fetchTechnicianOrder.setParams(event.techOrderId);
      technicianOrder = await fetchTechnicianOrder.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        entity: entity,
        technicianOrder: technicianOrder,
        client: entity.client,
      ));
      event.onSuccess?.call();
    } catch (e) {
      event.onFailure?.call();
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }
}
