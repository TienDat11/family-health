import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/usecases/complain_usecases.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';

part 'complain_detail_event.dart';
part 'complain_detail_state.dart';

class ComplainDetailBloc extends BaseBloc<ComplainDetailEvent, ComplainDetailState> {
  final GetDetailComplainUseCase getDetailComplainUseCase;

  ComplainDetailBloc({required this.getDetailComplainUseCase}) : super(ComplainDetailState()) {
    on<ComplainDetailStarted>(_onStarted);
  }

  Future<void> _onStarted(ComplainDetailStarted event, Emitter<ComplainDetailState> emit) async {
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