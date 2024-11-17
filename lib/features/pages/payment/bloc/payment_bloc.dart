import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/domain/usecases/cart_usecases.dart';
import 'package:glasses/domain/usecases/payment_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'payment_state.dart';
part 'payment_event.dart';

class PaymentBloc extends BaseBloc<PaymentEvent, PaymentState> {
  final FetchDefaultAddressUseCase fetchDefaultAddress;
  final FetchPaymentEntitiesUseCase fetchCart;
  final PostCheckoutUseCase postCheckout;
  final StorageRepository localStorage;

  PaymentBloc({
    required this.fetchDefaultAddress,
    required this.fetchCart,
    required this.postCheckout,
    required this.localStorage,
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
        for (var item in e.items) {
          totalBeforePrice += item.option!.price * item.numOfOption;
          promotionPrice += item.option!.price *
              item.numOfOption *
              (item.option!.discount) ~/
              100;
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
      final String? note = Constants.kEmpty;

      List<OrderServiceParams> orderServices = [];
      for (var cartEntity in state.cartEntities) {
        for (var item in cartEntity.items) {
          List<OrderTechnicianParams> orderTechnicians = [];

          if (item.technician?.id != null) {
            orderTechnicians.add(OrderTechnicianParams(
              technicianId: item.technician!.id,
            ));
          }

          List<OrderServiceTypeParams> orderServiceTypes = [];

          if (item.option != null) {
            orderServiceTypes.add(OrderServiceTypeParams(
              serviceTypeId: item.option!.id,
              comboPackageId: null,
              quantity: item.numOfOption,
            ));
          }

          orderServices.add(OrderServiceParams(
            serviceId: item.id,
            orderTechnicians: orderTechnicians,
            orderServiceTypes: orderServiceTypes,
          ));
        }
      }

      OrderParams params = OrderParams(
        schedule: DateTime.now(),
        serveTime: "10:00",
        clientId: profileId!,
        addressId: addressId!,
        userBankId: bankId,
        isCashPayment: (bankId == null),
        note: note,
        orderServices: orderServices,
      );
      postCheckout.setParams(params);
      await postCheckout.exec();
      emit(state.unloading());
      event.onSuccess?.call();
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
      emit(state.unloading());
      event.onFailure?.call();
    }
    LogUtils.methodOut();
  }
}
