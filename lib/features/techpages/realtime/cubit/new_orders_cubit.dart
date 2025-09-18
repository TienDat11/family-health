import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';

class _NewOrdersState {
  final bool isLoading;
  final String? errorMessage;
  final List<OrderEntity> orders;
  const _NewOrdersState({
    this.isLoading = false,
    this.errorMessage,
    this.orders = const [],
  });

  _NewOrdersState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<OrderEntity>? orders,
  }) =>
      _NewOrdersState(
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage,
        orders: orders ?? this.orders,
      );
}

class _NewOrdersCubit extends Cubit<_NewOrdersState> {
  final Future<OrderEntity> Function(String id) loadOrderById;
  _NewOrdersCubit({required this.loadOrderById})
      : super(const _NewOrdersState());

  Future<void> load(List<String> ids) async {
    if (ids.isEmpty) {
      emit(state.copyWith(isLoading: false, orders: []));
      return;
    }
    emit(state.copyWith(isLoading: true, errorMessage: null, orders: []));
    try {
      final result =
          await Future.wait(ids.map(loadOrderById), eagerError: false);

      final map = <String, OrderEntity>{};
      for (final o in result) map[o.id] = o;

      final list = map.values.toList()
        ..sort((a, b) => b.orderDate.compareTo(a.orderDate));

      emit(state.copyWith(isLoading: false, orders: list));
    } catch (_) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'Không thể tải đơn mới. Vui lòng thử lại.',
      ));
    }
  }
}
