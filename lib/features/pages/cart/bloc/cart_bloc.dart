import 'dart:async';

import 'package:flutter/foundation.dart';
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
  final InitialCartUseCase cartUseCase;
  final AddToCartUseCase addToCart;
  final UpdateCartUseCase updateCart;
  final DeleteFromCartUseCase deleteFromCart;
  final DeleteItemFromCartUseCase deleteItemFromCart;
  final ClearCartBeforeDateUseCase clearCartBeforeDate;

  CartBloc({
    required this.addToCart,
    required this.updateCart,
    required this.cartUseCase,
    required this.deleteFromCart,
    required this.deleteItemFromCart,
    required this.clearCartBeforeDate,
  }) : super(CartState.initialize()) {
    on<InitializeCartEvent>(_onCartInitialize);
    on<AddToCartEvent>(_onAddToCart);
    on<UpdateCartItemEvent>(_onUpdateCartItem);
    on<UpdateCartEvent>(_onUpdateCart);
    on<DeleteFromCartEvent>(_onDeleteFromCart);
    on<DeleteItemFromCartEvent>(_onDeleteItemFromCart);
  }

  bool _checkPayEnabled(List<CartEntity> entities) {
    final selectedOptions = <CartItemOptionEntity>[];
    for (final e in entities) {
      if (e.type == CartType.package) {
        for (final i in e.items) {
          selectedOptions.addAll(i.selectedOptions.where((o) => o.isSelected));
        }
      } else {
        for (final i in e.items.where((i) => i.isSelected)) {
          selectedOptions.addAll(i.selectedOptions.where((o) => o.isSelected));
        }
      }
    }
    final technicianSlots = <String, List<DateTime>>{};
    for (final option in selectedOptions) {
      if (option.technicians != null) {
        for (final tech in option.technicians!) {
          final key = '${tech.technician.id}_${option.date}_${option.time}';
          technicianSlots.putIfAbsent(key, () => []).add(option.date ?? DateTime.now());
        }
      }
    }
    for (final slots in technicianSlots.values) {
      if (slots.length > 1) {
        return false;
      }
    }
    return true;
  }

  Future<void> _onCartInitialize(
    InitializeCartEvent event,
    Emitter<CartState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      clearCartBeforeDate.setParams(DateTime(2025, 10, 4));
      await clearCartBeforeDate.exec();
    } catch (e) {
      LogUtils.e(e.toString());
    }
    final List<CartEntity> entities = await cartUseCase.exec();
    LogUtils.e("msg: ${entities.length}");
    for (var entity in entities) {
      for (var item in entity.items) {
        for (var option in item.selectedOptions) {
          LogUtils.e("msg__option: ${option.toJson().toString()}");
        }
      }
    }
    entities.sort((a, b) => b.id.compareTo(a.id)); // Sort by id descending, newer first
    emit(state.copyWith(entities: entities, isPayEnabled: _checkPayEnabled(entities)));
    LogUtils.methodOut();
  }

  Future<void> _onAddToCart(
    AddToCartEvent event,
    Emitter<CartState> emit,
  ) async {
    LogUtils.methodIn();
    CartEntity entity = event.entity;
    entity.items = event.items;
    addToCart.setParams(entity);
    List<CartEntity> results = await addToCart.exec();
    emit(state.copyWith(entities: results, isPayEnabled: _checkPayEnabled(results)));
    event.onSuccess?.call();
    LogUtils.methodOut();
  }

  Future<void> _onUpdateCart(
    UpdateCartEvent event,
    Emitter<CartState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<CartEntity> entities = List.from(state.entities);
      final idx = entities.indexWhere((e) {
        return e.id == event.entity.id;
      });
      if (idx != -1) {
        updateCart.setParams(entities[idx]);
        List<CartEntity> results = await updateCart.exec();
        emit(state.copyWith(entities: results, isPayEnabled: _checkPayEnabled(results)));
      }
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
        updateCart.setParams(entities[idx]);
        List<CartEntity> results = await updateCart.exec();
        LogUtils.e("results:::: ${results.toString()}");
        emit(state.copyWith(entities: results, isPayEnabled: _checkPayEnabled(results)));
      }
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  Future<void> _onDeleteFromCart(
    DeleteFromCartEvent event,
    Emitter<CartState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      CartEntity entity = event.entity;
      deleteFromCart.setParams(entity);
      emit(state.loading());
      List<CartEntity> results = await deleteFromCart.exec();
      LogUtils.d("msg: ${results.length}");
      emit(state.copyWith(entities: List.unmodifiable(results), isPayEnabled: _checkPayEnabled(results)));
      event.onSuccess?.call();
    } catch (e) {
      LogUtils.e(e.toString());
      event.onFailure?.call();
    }
    emit(state.unloading());
    LogUtils.methodOut();
  }

  Future<void> _onDeleteItemFromCart(
    DeleteItemFromCartEvent event,
    Emitter<CartState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      CartEntity cartEntity = event.cartEntity;
      CartItemEntity cartItemEntity = event.cartItemEntity;
      deleteItemFromCart.setParams(cartEntity);
      deleteItemFromCart.setItemParams(cartItemEntity);
      deleteItemFromCart.setItemOptionParams(event.option);
      emit(state.loading());
      List<CartEntity> results = await deleteItemFromCart.exec();
      LogUtils.d("msg: ${results.length}");
      emit(state.copyWith(entities: List.unmodifiable(results), isPayEnabled: _checkPayEnabled(results)));
      event.onSuccess?.call();
    } catch (e) {
      LogUtils.e(e.toString());
      event.onFailure?.call();
    }
    emit(state.unloading());
    LogUtils.methodOut();
  }
}
