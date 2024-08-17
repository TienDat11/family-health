import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'enter_otp_state.dart';
part 'enter_otp_event.dart';

class EnterOtpBloc extends Bloc<EnterOtpEvent, EnterOtpState> {
  EnterOtpBloc() : super(EnterOtpState.initialize()) {
    on<OtpChanged>(_onOtpChanged);
  }

  FutureOr<void> _onOtpChanged(OtpChanged event, Emitter<EnterOtpState> emit) {
    emit(state.copyWith(isEnabled: event.isEnabled, otpCode: event.code));
  }
}
