import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/wait_payment_order_params.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'wait_payment_order_event.dart';
part 'wait_payment_order_state.dart';

class WaitPaymentOrderBloc
    extends BaseBloc<WaitPaymentOrderEvent, WaitPaymentOrderState> {
  final GetWaitPaymentTechnicianOrderUseCase fetchOrders;
  final StorageRepository storage;

  WaitPaymentOrderBloc({
    required this.fetchOrders,
    required this.storage,
  }) : super(WaitPaymentOrderState.initialize()) {
    on<InitializeWaitPaymentOrderEvent>(_onInitializeOrder);
    on<RefreshWaitPaymentOrderListEvent>(_onRefreshOrderList);
  }

  FutureOr<void> _onInitializeOrder(
    InitializeWaitPaymentOrderEvent event,
    Emitter<WaitPaymentOrderState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final String? technicianId = storage.getProfileId();
      if (technicianId.isNullOrEmpty) {
        emit(state.copyWith(isInitialLoading: false));
        return;
      }
      fetchOrders.setParams(WaitPaymentOrderParams(
        technicianId: technicianId!,
        limited: 20,
        offset: 0,
        isCashPayment: true,
        isPayment: false,
      ));
      final List<TechnicianOrderEntity> orders = await fetchOrders.exec();
      emit(state.copyWith(entities: orders));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onRefreshOrderList(
    RefreshWaitPaymentOrderListEvent event,
    Emitter<WaitPaymentOrderState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      final String? technicianId = storage.getProfileId();
      if (technicianId.isNullOrEmpty) {
        emit(state.copyWith(isLoading: false));
        return;
      }
      fetchOrders.setParams(WaitPaymentOrderParams(
        technicianId: technicianId!,
        limited: 20,
        offset: 0,
        isCashPayment: true,
        isPayment: false,
      ));
      final List<TechnicianOrderEntity> orders = await fetchOrders.exec();
      emit(state.copyWith(entities: orders));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isLoading: false));
    }
    LogUtils.methodOut();
  }
}
