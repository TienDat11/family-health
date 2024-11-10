import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/check_otp_credentials.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'enter_otp_state.dart';
part 'enter_otp_event.dart';

class EnterOtpBloc extends BaseBloc<EnterOtpEvent, EnterOtpState> {
  final CheckOtpUseCase checkOtpUseCase;

  EnterOtpBloc({required this.checkOtpUseCase})
      : super(EnterOtpState.initialize()) {
    on<OtpChanged>(_onOtpChanged);
    on<EnterOtpForgotRequest>(_onEnterOtpForgotSubmitted);
  }

  FutureOr<void> _onOtpChanged(OtpChanged event, Emitter<EnterOtpState> emit) {
    emit(state.copyWith(isEnabled: event.isEnabled, otpCode: event.code));
  }

  FutureOr<void> _onEnterOtpForgotSubmitted(
      EnterOtpForgotRequest event, Emitter<EnterOtpState> emit) async {
    String? otp = event.otp;
    String? email = event.email;

    if (email.isValidEmail && !otp.isNullOrEmpty) {
      try {
        emit(state.load());
        checkOtpUseCase.setParams(CheckOtpCredentials(otp: otp, email: email));
        await checkOtpUseCase.exec();
        event.onCheckOtpSuccess?.call();
      } on Exception catch (_) {
        event.onCheckOtpFailure?.call();
      } finally {
        emit(state.unload());
      }
    }
  }
}
