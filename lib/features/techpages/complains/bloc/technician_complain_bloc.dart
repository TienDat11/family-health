import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/usecases/technician_complain_usecases.dart';

part 'technician_complain_event.dart';
part 'technician_complain_state.dart';

class TechnicianComplainBloc
    extends BaseBloc<TechnicianComplainEvent, TechnicianComplainState> {
  final GetTechnicianComplainsUseCase _getTechnicianComplainsUseCase;

  TechnicianComplainBloc({
    required GetTechnicianComplainsUseCase getTechnicianComplainsUseCase,
  })  : _getTechnicianComplainsUseCase = getTechnicianComplainsUseCase,
        super(TechnicianComplainState.initialize()) {
    on<OnInitializeTechnicianComplains>(_onInitializeTechnicianComplains);
    on<FetchTechnicianComplains>(_onFetchTechnicianComplains);
    on<TechnicianComplainSearchEvent>(_onTechnicianSearchComplains);
    on<TechnicianComplainFilterEvent>(_onTechnicianFilterComplains);
  }

  Future<void> _onInitializeTechnicianComplains(
    OnInitializeTechnicianComplains event,
    Emitter<TechnicianComplainState> emit,
  ) async {
    emit(state.copyWith(isInitialLoading: true));
    _getTechnicianComplainsUseCase.setSearch(null);
    await _fetchTechnicianComplains(emit);
  }

  Future<void> _onFetchTechnicianComplains(
    FetchTechnicianComplains event,
    Emitter<TechnicianComplainState> emit,
  ) async {
    await _fetchTechnicianComplains(emit);
  }

  Future<void> _fetchTechnicianComplains(
      Emitter<TechnicianComplainState> emit) async {
    try {
      emit(state.copyWith(isLoading: true, hasError: false));
      final complains = await _getTechnicianComplainsUseCase.exec();

      emit(state.copyWith(
        complains: complains,
        isLoading: false,
        isInitialLoading: false,
        hasError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: e.toString(),
        isLoading: false,
        isInitialLoading: false,
        hasError: true,
      ));
    }
  }

  Future<void> _onTechnicianSearchComplains(
    TechnicianComplainSearchEvent event,
    Emitter<TechnicianComplainState> emit,
  ) async {
    final String keyword = (event.search ?? '').trim();
    _getTechnicianComplainsUseCase.setSearch(
      keyword.isEmpty ? null : keyword,
    );
    emit(state.copyWith(
      isLoading: true,
      hasError: false,
      search: keyword.isEmpty ? null : keyword,
    ));

    try {
      final results = await _getTechnicianComplainsUseCase.exec();

      emit(state.copyWith(
        complains: results,
        isLoading: false,
        hasError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: e.toString(),
        isLoading: false,
        hasError: true,
      ));
    }
  }

  Future<void> _onTechnicianFilterComplains(
    TechnicianComplainFilterEvent event,
    Emitter<TechnicianComplainState> emit,
  ) async {
    _getTechnicianComplainsUseCase.setFilters(
      dateRequest: event.dateRequest,
      responseStatus: event.responseStatus,
    );
    emit(state.copyWith(
      isLoading: true,
      hasError: false,
      dateRequest: event.dateRequest,
      responseStatus: event.responseStatus,
    ));

    try {
      final results = await _getTechnicianComplainsUseCase.exec();

      emit(state.copyWith(
        complains: results,
        isLoading: false,
        hasError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        errorMessage: e.toString(),
        isLoading: false,
        hasError: true,
      ));
    }
  }
}
