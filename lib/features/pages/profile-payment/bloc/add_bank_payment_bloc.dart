import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/create_user_bank_params.dart';
import 'package:glasses/domain/usecases/bank_usecases.dart';
import 'package:glasses/features/pages/profile-payment/add_bank_payment_screen.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'add_bank_payment_event.dart';
part 'add_bank_payment_state.dart';

class AddBankPaymentBloc
    extends BaseBloc<AddBankPaymentEvent, AddBankPaymentState> {
  final CreateUserBankUseCase createUserBank;

  AddBankPaymentBloc({
    required this.createUserBank,
  }) : super(AddBankPaymentState.initialize()) {
    on<CreateNewBankPaymentEvent>(_onCreateNewBankPayment);
    on<SelectBankItemEvent>(_onSelectBankItem);
    on<SelectBankDefaultEvent>(_onSelectBankDefault);
  }

  FutureOr<void> _onCreateNewBankPayment(
    CreateNewBankPaymentEvent event,
    Emitter<AddBankPaymentState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      createUserBank.setParams(CreateUserBankParams(
        bankName: event.bankItem.title.toUpperCase(),
        ownerName: event.name,
        bankAccount: event.account,
        isDefault: event.isDefault,
      ));
      await createUserBank.exec();
      event.onSuccess?.call();
    } catch (e) {
      event.onFailure?.call();
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectBankItem(
    SelectBankItemEvent event,
    Emitter<AddBankPaymentState> emit,
  ) {
    emit(state.copyWith(bankItem: event.bankItem));
  }

  FutureOr<void> _onSelectBankDefault(
    SelectBankDefaultEvent event,
    Emitter<AddBankPaymentState> emit,
  ) {
    emit(state.copyWith(isDefault: event.isDefault));
  }
}
