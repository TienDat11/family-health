import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/usecases/complain_usecases.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';

part 'technician_complain_detail_event.dart';
part 'technician_complain_detail_state.dart';

class TechnicianComplainDetailBloc extends BaseBloc<TechnicianComplainDetailEvent, TechnicianComplainDetailState> {
  final GetDetailComplainUseCase getDetailComplainUseCase;

  TechnicianComplainDetailBloc({required this.getDetailComplainUseCase}) : super(TechnicianComplainDetailState()) {
    on<TechnicianComplainDetailStarted>(_onStarted);
  }

  Future<void> _onStarted(TechnicianComplainDetailStarted event, Emitter<TechnicianComplainDetailState> emit) async {
    emit(state.copyWith(isInitialLoading: true, errorMessage: null));
    try {
      getDetailComplainUseCase.setParams(event.complainId);
      final result = await getDetailComplainUseCase.exec();
      emit(state.copyWith(isInitialLoading: false, complain: result));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false, errorMessage: e.toString()));
    }
  }
} 