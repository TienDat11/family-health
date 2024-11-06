import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'expertise_technician_event.dart';
part 'expertise_technician_state.dart';

class ExpertiseTechnicianBloc
    extends BaseBloc<ExpertiseTechnicianEvent, ExpertiseTechnicianState> {
  final GetTechnicianListUseCase fetchTechnicians;

  ExpertiseTechnicianBloc({
    required this.fetchTechnicians,
  }) : super(ExpertiseTechnicianState.initialize()) {
    on<GetTechnicianListEvent>(_onGetTechnicianList);
  }

  FutureOr<void> _onGetTechnicianList(
    GetTechnicianListEvent event,
    Emitter<ExpertiseTechnicianState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<TechnicianEntity> technicians = await fetchTechnicians.exec();
      emit(state.hideInitialLoading());
      emit(state.copyWith(technicians: technicians));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
