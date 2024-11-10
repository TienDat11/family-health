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
    on<PaymentAddressInitialize>(_onPaymentAddressInitialize);
  }

  FutureOr<void> _onPaymentAddressInitialize(
    PaymentAddressInitialize event,
    Emitter<PaymentAddressState> emit,
  ) {
    LogUtils.methodIn();

    LogUtils.methodOut();
  }
}
