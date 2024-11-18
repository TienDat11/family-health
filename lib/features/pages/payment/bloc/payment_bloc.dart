import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_created_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/domain/usecases/cart_usecases.dart';
import 'package:glasses/domain/usecases/payment_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'payment_state.dart';
part 'payment_event.dart';

class PaymentBloc extends BaseBloc<PaymentEvent, PaymentState> {
  final FetchDefaultAddressUseCase fetchDefaultAddress;
  final FetchPaymentEntitiesUseCase fetchCart;
  final PostCheckoutUseCase postCheckout;
  final StorageRepository localStorage;
  final DeleteItemFromCartUseCase deleteItemFromCart;

  PaymentBloc({
    required this.fetchDefaultAddress,
    required this.fetchCart,
    required this.postCheckout,
    required this.localStorage,
    required this.deleteItemFromCart,
  }) : super(PaymentState.initialize()) {
    on<InitialPaymentEvent>(_onInitialPayment);
    on<SelectPaymentAddressEvent>(_onSelectPaymentAddress);
    on<CheckoutPaymentEvent>(_onCheckoutPayment);
  }

  FutureOr<void> _onInitialPayment(
    InitialPaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final List<CartEntity> cartEntities = await fetchCart.exec();
      final AddressEntity? address = await fetchDefaultAddress.exec();

      int totalBeforePrice = 0;
      int promotionPrice = 0;
      int surchargePrice = 0;
      int depositPrice = 0;
      int totalPrice = 0;

      for (var e in cartEntities) {
        if (e.type == CartType.package) {
          for (var item in e.items) {
            totalBeforePrice += item.option!.price * item.numOfOption;
            promotionPrice += item.option!.price *
                item.numOfOption *
                (item.option!.discount) ~/
                100;
          }
        } else if (e.type == CartType.combo) {
          for (var item in e.items) {
            totalBeforePrice += item.price;
            promotionPrice += item.price * (item.discount) ~/ 100;
          }
        }
      }
      totalPrice =
          totalBeforePrice - promotionPrice + surchargePrice - depositPrice;

      emit(state.copyWith(
        address: address,
        isInitialLoading: false,
        cartEntities: cartEntities,
        totalBeforePrice: totalBeforePrice,
        promotionPrice: promotionPrice,
        surchargePrice: surchargePrice,
        depositPrice: depositPrice,
        totalPrice: totalPrice,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectPaymentAddress(
    SelectPaymentAddressEvent event,
    Emitter<PaymentState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(address: event.entity));
    LogUtils.methodOut();
  }

  FutureOr<void> _onCheckoutPayment(
    CheckoutPaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final String? profileId = localStorage.getProfileId();
      final String? addressId = state.address?.id;
      if (profileId.isNullOrEmpty || addressId.isNullOrEmpty) {
        event.onFailure?.call();
        return;
      }

      emit(state.loading());

      final String? bankId = state.bank?.id;
      const String note = Constants.kEmpty;

      List<OrderPackageParams> orderPackages = [];
      List<OrderMonthComboParams> orderMonthCombos = [];

      for (var cartEntity in state.cartEntities) {
        List<OrderServiceParams> orderServices = [];

        if (cartEntity.type == CartType.package) {
          for (var item in cartEntity.items) {
            List<OrderServiceTypeParams> orderServiceTypes = [];

            if (item.option != null) {
              orderServiceTypes.add(OrderServiceTypeParams(
                serviceTypeId: item.option!.id,
                comboPackageId: null,
                quantity: item.numOfOption,
              ));
            }

            OrderServiceParams orderServiceParams = OrderServiceParams(
              serviceId: item.id,
              schedule: item.bookingTime!,
              serveTime: DatetimeUtils.toTime(item.bookingTime!),
              technicianId: item.technician!.id,
              isAddSurcharge: false,
              orderServiceTypes: orderServiceTypes,
            );

            orderServices.add(orderServiceParams);
          }

          OrderPackageParams orderPackageParams = OrderPackageParams(
            packageId: cartEntity.id,
            voucherId: null,
            orderServices: orderServices,
          );

          orderPackages.add(orderPackageParams);
        } else if (cartEntity.type == CartType.combo) {
          List<OrderComboPackageParams> orderComboPackages = [];
          for (var item in cartEntity.items) {
            orderComboPackages.add(OrderComboPackageParams(
              comboPackageId: item.id,
              quantity: item.numberUse + item.giveMore,
            ));
          }
          orderMonthCombos.add(OrderMonthComboParams(
            monthComboId: cartEntity.id,
            orderComboPackages: orderComboPackages,
          ));
        }
      }

      OrderParams params = OrderParams(
        clientId: profileId!,
        addressId: addressId!,
        userBankId: bankId,
        isCashPayment: (bankId == null),
        note: note,
        orderPackages: orderPackages,
        orderMonthCombos: orderMonthCombos,
      );

      postCheckout.setParams(params);
      final OrderCreatedEntity result = await postCheckout.exec();

      for (var cartEntity in state.cartEntities) {
        for (var item in cartEntity.items) {
          deleteItemFromCart.setParams(cartEntity);
          deleteItemFromCart.setItemParams(item);
          await deleteItemFromCart.exec();
        }
      }
      emit(state.unloading());
      event.onSuccess?.call(result);
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
      emit(state.unloading());
      event.onFailure?.call();
    }
    LogUtils.methodOut();
  }
}
