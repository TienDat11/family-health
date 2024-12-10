import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/usecases/voucher_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'voucher_list_event.dart';
part 'voucher_list_state.dart';

class VoucherListBloc extends BaseBloc<VoucherListEvent, VoucherListState> {
  final FetchVoucherListUseCase fetchVouchers;

  VoucherListBloc({
    required this.fetchVouchers,
  }) : super(VoucherListState.initialize()) {
    on<InitializeVoucherListEvent>(_onInitialVoucherList);
  }

  FutureOr<void> _onInitialVoucherList(
    InitializeVoucherListEvent event,
    Emitter<VoucherListState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<VoucherEntity> entities = await fetchVouchers.exec();
      emit(state.copyWith(entities: entities, isInitialLoading: false));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
