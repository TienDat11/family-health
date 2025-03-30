import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_list_event.dart';
part 'technician_list_state.dart';

class ExpertiseTechnicianListBloc extends BaseBloc<ExpertiseTechnicianListEvent,
    ExpertiseTechnicianListState> {
  final FetchExpertiseTechnicianListUseCase fetchExpertiseTechnicians;

  ExpertiseTechnicianListBloc({
    required this.fetchExpertiseTechnicians,
  }) : super(ExpertiseTechnicianListState.initial()) {
    on<InitialExpertiseTechnicianListEvent>(_onInitialExpertiseList);
  }

  FutureOr<void> _onInitialExpertiseList(
    InitialExpertiseTechnicianListEvent event,
    Emitter<ExpertiseTechnicianListState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(
        isInitialLoading: false,
        technicians: [],
      ));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
