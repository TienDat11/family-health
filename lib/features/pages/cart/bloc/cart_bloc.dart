import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/usecases/cart_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends BaseBloc<CartEvent, CartState> {
  final AddToCartUseCase addToCart;

  CartBloc({
    required this.addToCart,
  }) : super(CartState.initialize()) {
    on<AddToCartEvent>(_onAddToCart);
    on<UpdateCartItemEvent>(_onUpdateCartItem);
  }

  Future<void> _onAddToCart(
    AddToCartEvent event,
    Emitter<CartState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      CartEntity entity = event.entity;
      entity.items = event.items;
      addToCart.setParams(entity);
      List<CartEntity> results = await addToCart.exec();
      emit(state.copyWith(entities: results));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  Future<void> _onUpdateCartItem(
    UpdateCartItemEvent event,
    Emitter<CartState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<CartEntity> entities = List.from(state.entities);
      final idx = entities
          .indexWhere((e) => e.items.any((s) => s.id == event.entity.id));
      if (idx != -1) {
        final jdx = entities
            .elementAt(idx)
            .items
            .indexWhere((s) => s.id == event.entity.id);
        if (jdx != -1) {
          entities[idx].items[jdx] = event.entity;
        }
      }
      emit(state.copyWith(entities: entities));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
