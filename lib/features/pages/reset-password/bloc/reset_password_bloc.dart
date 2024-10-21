import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';

class ResetPasswordBloc
    extends BaseBloc<ResetPasswordEvent, ResetPasswordState> {
  ResetPasswordBloc() : super(ResetPasswordState.initialize()) {
    on<ValidateChanged>(_onValidateChanged);
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<ResetPasswordState> emit,
  ) {
    emit(state.copyWith(
      passwordMessage: event.passwordMessage,
      confirmPasswordMessage: event.confirmPasswordMessage,
    ));
  }
}
