import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'payment_address_event.dart';
part 'payment_address_state.dart';

class PaymentAddressBloc
    extends BaseBloc<PaymentAddressEvent, PaymentAddressState> {
  final FetchPaymentAddressUseCase fetchAddresses;

  PaymentAddressBloc({
    required this.fetchAddresses,
  }) : super(PaymentAddressState.initialize()) {
    on<InitializePaymentAddressEvent>(_onPaymentAddressInitialize);
    on<SelectPaymentAddressEvent>(_onSelectPaymentAddress);
  }

  FutureOr<void> _onPaymentAddressInitialize(
    InitializePaymentAddressEvent event,
    Emitter<PaymentAddressState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<AddressEntity> addresses = await fetchAddresses.exec();
      emit(state.copyWith(entities: addresses, isInitialLoading: false));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectPaymentAddress(
    SelectPaymentAddressEvent event,
    Emitter<PaymentAddressState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(selected: event.entity));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
