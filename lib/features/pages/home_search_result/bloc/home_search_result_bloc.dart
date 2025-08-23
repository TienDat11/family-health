import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'home_search_result_event.dart';
part 'home_search_result_state.dart';

class HomeSearchResultBloc
    extends BaseBloc<HomeSearchResultEvent, HomeSearchResultState> {
  final FetchComboListUseCase fetchCombos;

  HomeSearchResultBloc({required this.fetchCombos})
      : super(HomeSearchResultInitial()) {
    on<FetchCombosEvent>(_onFetchCombos);

    on<SearchCombosEvent>(
      _onSearchCombos,
      transformer: _debounce(const Duration(milliseconds: 350)),
    );
  }

  static EventTransformer<E> _debounce<E>(Duration duration) {
    return (events, mapper) =>
        events.debounceTime(duration).asyncExpand(mapper);
  }
}

extension DebounceExt<T> on Stream<T> {
  Stream<T> debounceTime(Duration duration) {
    late final StreamController<T> controller;
    StreamSubscription<T>? sub;
    Timer? timer;

    void onData(T data) {
      timer?.cancel();
      timer = Timer(duration, () => controller.add(data));
    }

    void onDone() {
      timer?.cancel();
      controller.close();
    }

    void onError(Object error, StackTrace st) {
      controller.addError(error, st);
    }

    controller = StreamController<T>(
      onListen: () {
        sub = this.listen(onData,
            onError: onError, onDone: onDone, cancelOnError: false);
      },
      onPause: () => sub?.pause(),
      onResume: () => sub?.resume(),
      onCancel: () async {
        timer?.cancel();
        await sub?.cancel();
      },
    );

    return controller.stream;
  }
}

extension _Impl on HomeSearchResultBloc {
  Future<void> _fetch({String query = ''}) async {
    try {
      emit(state.copyWith(isInitialLoading: true, searchQuery: query));

      fetchCombos.setParams(
        ServiceParams(page: 1, limited: 10, search: query),
      );

      final response = await fetchCombos.exec();
      final combos = response.items.map((e) => e.toListEntity()).toList();

      emit(state.copyWith(
        combos: combos,
        isInitialLoading: false,
      ));
    } catch (e) {
      LogUtils.e("HomeSearchResultBloc fetch error: $e");
      emit(state.copyWith(
        isInitialLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onFetchCombos(
      FetchCombosEvent event,
      Emitter<HomeSearchResultState> emit,
      ) async {
    await _fetch(query: '');
  }

  Future<void> _onSearchCombos(
      SearchCombosEvent event,
      Emitter<HomeSearchResultState> emit,
      ) async {
    if (event.query.trim() == state.searchQuery.trim()) return;
    await _fetch(query: event.query.trim());
  }
}
