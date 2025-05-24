import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'wait_payment_detail_order_event.dart';
part 'wait_payment_detail_order_state.dart';

class WaitPaymentDetailOrderBloc
    extends BaseBloc<WaitPaymentDetailOrderEvent, WaitPaymentDetailOrderState> {
  final FetchTechnicianOrderDetailUseCase fetchOrder;

  WaitPaymentDetailOrderBloc({
    required this.fetchOrder,
  }) : super(WaitPaymentDetailOrderState.initialize()) {
    on<InitializeWaitPaymentDetailOrderEvent>(_onInitWaitPaymentDetailOrder);
  }

  FutureOr<void> _onInitWaitPaymentDetailOrder(
    InitializeWaitPaymentDetailOrderEvent event,
    Emitter<WaitPaymentDetailOrderState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchOrder.setParams(event.id);
      TechnicianOrderEntity entity = await fetchOrder.exec();
      emit(state.copyWith(entity: entity));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  // FutureOr<void> _onRefreshOrderList(
  //   RefreshWaitPaymentOrderListEvent event,
  //   Emitter<WaitPaymentOrderState> emit,
  // ) async {
  //   LogUtils.methodIn();
  //   try {
  //     emit(state.copyWith(isLoading: true));
  //     final String? technicianId = storage.getProfileId();
  //     if (technicianId.isNullOrEmpty) {
  //       emit(state.copyWith(isLoading: false));
  //       return;
  //     }
  //     fetchOrders.setParams(WaitPaymentOrderParams(
  //       technicianId: technicianId!,
  //       limited: 20,
  //       offset: 0,
  //       isCashPayment: true,
  //       isPayment: false,
  //     ));
  //     final List<TechnicianOrderEntity> orders = await fetchOrders.exec();
  //     emit(state.copyWith(entities: orders));
  //   } catch (e) {
  //     LogUtils.e(e.toString());
  //   } finally {
  //     emit(state.copyWith(isLoading: false));
  //   }
  //   LogUtils.methodOut();
  // }
}
