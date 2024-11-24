import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'technician_sign_up_event.dart';
part 'technician_sign_up_state.dart';

class TechnicianSignUpBloc
    extends BaseBloc<TechnicianSignUpEvent, TechnicianSignUpState> {
  final GetTechnicianListUseCase fetchTechnicians;

  TechnicianSignUpBloc({
    required this.fetchTechnicians,
  }) : super(TechnicianSignUpState.initialize()) {
    // on<GetTechnicianListEvent>(_onGetTechnicianList);
  }

  // FutureOr<void> _onGetTechnicianList(
  //   GetTechnicianListEvent event,
  //   Emitter<TechnicianSignUpState> emit,
  // ) async {
  //   LogUtils.methodIn();
  //   try {
  //     List<TechnicianEntity> technicians = await fetchTechnicians.exec();
  //     emit(state.hideInitialLoading());
  //     emit(state.copyWith(technicians: technicians));
  //   } catch (e) {
  //     LogUtils.e(e.toString());
  //   }
  //   LogUtils.methodOut();
  // }
}
