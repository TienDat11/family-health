import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_home_event.dart';
part 'technician_home_state.dart';

class TechnicianHomeBloc
    extends BaseBloc<TechnicianHomeEvent, TechnicianHomeState> {
  final ProfileGetUseCase fetchProfile;

  TechnicianHomeBloc({
    required this.fetchProfile,
  }) : super(TechnicianHomeState.initialize()) {
    on<InitialTechnicianHomeEvent>(_onInitialTechnicianHome);
  }

  FutureOr<void> _onInitialTechnicianHome(
    InitialTechnicianHomeEvent event,
    Emitter<TechnicianHomeState> emit,
  ) async {
    LogUtils.methodIn();

    try {
      UserModel profile = await fetchProfile.exec();
      emit(state.copyWith(
        profile: profile,
        isInitialLoading: false,
      ));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(
        isInitialLoading: false,
      ));
    }
    LogUtils.methodOut();
  }
}
