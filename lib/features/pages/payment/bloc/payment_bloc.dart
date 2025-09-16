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
import 'package:glasses/domain/entities/payment_details_confirm_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/domain/usecases/cart_usecases.dart';
import 'package:glasses/domain/usecases/confirm_payment_users_usecases.dart';
import 'package:glasses/domain/usecases/payment_details_confirm_usecases.dart';
import 'package:glasses/domain/usecases/payment_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:glasses/domain/usecases/get_lucky_wheel_items_usecases.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/domain/usecases/get_lucky_number_usecases.dart';
import 'package:collection/collection.dart';

part 'payment_state.dart';
part 'payment_event.dart';

class PaymentBloc extends BaseBloc<PaymentEvent, PaymentState> {
  final FetchDefaultAddressUseCase fetchDefaultAddress;
  final FetchPaymentEntitiesUseCase fetchCart;
  final PostCheckoutUseCase postCheckout;
  final StorageRepository localStorage;
  final DeleteItemFromCartUseCase deleteItemFromCart;
  final DeleteComboFromCartUseCase deleteComboFromCart;
  final ConfirmPaymentUsersUsecases confirmPayment;
  final PaymentDetailsConfirmUsecases fetchPaymentDetails;
  final GetLuckyWheelItemsUseCase getLuckyWheelItems;
  final GetLuckyNumberUseCase getLuckyNumberUseCase;
  final FetchPackageDetailUseCase fetchPackageItem;

  PaymentBloc({
    required this.fetchDefaultAddress,
    required this.fetchCart,
    required this.postCheckout,
    required this.localStorage,
    required this.deleteItemFromCart,
    required this.deleteComboFromCart,
    required this.confirmPayment,
    required this.fetchPaymentDetails,
    required this.getLuckyWheelItems,
    required this.getLuckyNumberUseCase,
    required this.fetchPackageItem,
  }) : super(PaymentState.initialize()) {
    on<InitialPaymentEvent>(_onInitialPayment);
    on<SelectPaymentAddressEvent>(_onSelectPaymentAddress);
    on<SelectPaymentMethodEvent>(_onSelectPaymentMethod);
    on<SelectVoucherEvent>(_onSelectVoucher);
    on<RemoveVoucherEvent>(_onRemoveVoucher);
    on<CheckoutPaymentEvent>(_onCheckoutPayment);
    on<ConfirmPaymentEvent>(_onConfirmPayment);
    on<FetchPaymentDetailsEvent>(_onFetchPaymentDetails);
    on<FetchLuckyWheelItemsEvent>(_fetchLuckyWheelItems);
    on<SpinLuckyWheelEvent>(_onSpinLuckyWheel);
  }

  FutureOr<void> _onInitialPayment(
    InitialPaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final List<CartEntity> cartEntities =
          event.cartEntities ?? await fetchCart.exec();
      final AddressEntity? address = await fetchDefaultAddress.exec();

      List<ServiceEntity> services = await Future.wait([
        ...cartEntities.where((e) => e.type == CartType.package).map((e) {
          fetchPackageItem.setParams(e.id);
          return fetchPackageItem.exec();
        }),
      ]);

      Map<String, List<VoucherEntity>> voucherMap = Map.fromEntries(
        services.map((service) {
          return MapEntry(
            service.id,
            service.listVouchers ?? [],
          );
        }),
      );

      emit(state.copyWith(
        address: address,
        voucherMap: voucherMap,
        isInitialLoading: false,
      ));
      _calculatePrice(cartEntities: cartEntities, cartVouchers: {}, emit: emit);
      for (var cart in cartEntities) {
        LogUtils.d("ID của cart: ${cart.id}");
      }
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  void _calculatePrice({
    required List<CartEntity> cartEntities,
    required Map<String, VoucherEntity> cartVouchers,
    required Emitter<PaymentState> emit,
  }) {
    LogUtils.methodIn();
    int totalBeforePrice = 0;
    int promotionPrice = 0;
    int surchargePrice = 0;
    int depositPrice = 0;
    int totalPrice = 0;

    for (var e in cartEntities) {
      if (e.type == CartType.package) {
        final List<CartItemOptionEntity> options =
            e.items.expand((e) => e.selectedOptions).toList();
        int promotionEntityPrice = 0;
        int totalEntityBeforePrice = 0;
        for (var option in options) {
          totalEntityBeforePrice += option.price * option.numOfOption;
          promotionEntityPrice +=
              option.price * option.numOfOption * (option.discount) ~/ 100;
          if (option.timeSurcharge != -1) {
            surchargePrice += option.timeSurcharge;
          }
          if (option.distanceSurcharge != -1) {
            surchargePrice += option.distanceSurcharge;
          }
        }
        promotionPrice += promotionEntityPrice;
        if (cartVouchers[e.id] != null) {
          promotionPrice += (totalEntityBeforePrice - promotionPrice) *
              (cartVouchers[e.id]!).percent ~/
              100;
        }
        totalBeforePrice += totalEntityBeforePrice;
      } else if (e.type == CartType.combo) {
        int promotionEntityPrice = 0;
        int totalEntityBeforePrice = 0;
        for (var item in e.items) {
          totalEntityBeforePrice += item.price;
          promotionEntityPrice += item.price * (item.discount) ~/ 100;
        }
        promotionPrice += promotionEntityPrice;
        if (cartVouchers[e.id] != null) {
          promotionPrice += (totalEntityBeforePrice - promotionPrice) *
              (cartVouchers[e.id]!).percent ~/
              100;
        }
        totalBeforePrice += totalEntityBeforePrice;
      }
    }

    totalPrice =
        totalBeforePrice - promotionPrice + surchargePrice - depositPrice;

    emit(state.copyWith(
      cartEntities: cartEntities,
      totalBeforePrice: totalBeforePrice,
      promotionPrice: promotionPrice,
      surchargePrice: surchargePrice,
      depositPrice: depositPrice,
      totalPrice: totalPrice,
    ));
  }

  FutureOr<void> _onSelectPaymentAddress(
    SelectPaymentAddressEvent event,
    Emitter<PaymentState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(address: event.entity));
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectPaymentMethod(
    SelectPaymentMethodEvent event,
    Emitter<PaymentState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(paymentMethod: event.method));
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectVoucher(
    SelectVoucherEvent event,
    Emitter<PaymentState> emit,
  ) {
    LogUtils.methodIn();
    final Map<String, VoucherEntity> vouchers = Map.from(state.cartVouchers);

    vouchers[event.entityId] = event.voucher;

    emit(state.copyWith(
      cartVouchers: vouchers,
    ));

    _calculatePrice(
      cartEntities: state.cartEntities,
      cartVouchers: vouchers,
      emit: emit,
    );

    LogUtils.methodOut();
  }

  FutureOr<void> _onRemoveVoucher(
    RemoveVoucherEvent event,
    Emitter<PaymentState> emit,
  ) {
    LogUtils.methodIn();
    final Map<String, VoucherEntity> vouchers = Map.from(state.cartVouchers);

    vouchers.remove(event.entityId);

    emit(state.copyWith(
      cartVouchers: vouchers,
    ));

    _calculatePrice(
      cartEntities: state.cartEntities,
      cartVouchers: vouchers,
      emit: emit,
    );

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

      final PaymentMethod? method = state.paymentMethod;
      const String note = Constants.kEmpty;

      List<OrderPackageParams> orderPackages = [];
      List<OrderMonthComboParams> orderMonthCombos = [];
      Map<String, VoucherEntity> cartVouchers = Map.from(state.cartVouchers);

      for (var cartEntity in state.cartEntities) {
        List<OrderServiceParams> orderServices = [];

        if (cartEntity.type == CartType.package) {
          for (var item in cartEntity.items) {
            List<OrderServiceTypeParams> orderServiceTypes = [];

            for (var option in item.selectedOptions) {
              List<OrderServiceTechnicianParams> listOrderTechnicians = [];

              for (var technician in (option.technicians ?? [])) {
                final orderTechnicianParams = OrderServiceTechnicianParams(
                  serveTime: option.time!,
                  schedule: option.date!,
                  technicianId: technician.id,
                );

                listOrderTechnicians.add(orderTechnicianParams);
              }

              orderServiceTypes.add(OrderServiceTypeParams(
                serviceTypeId: option.id,
                comboPackageId: null,
                quantity: option.numOfOption ?? 0,
                isAddSurcharge: false,
                listOrderTechnician: listOrderTechnicians,
              ));
            }

            OrderServiceParams orderServiceParams = OrderServiceParams(
              serviceId: item.id,
              orderServiceTypes: orderServiceTypes,
            );

            orderServices.add(orderServiceParams);
          }

          final isNumberLucky =
              (cartVouchers[cartEntity.id]?.type == 'voucherSoMayMan');
          OrderPackageParams orderPackageParams = OrderPackageParams(
            packageId: cartEntity.id,
            voucherId: isNumberLucky ? null : cartVouchers[cartEntity.id]?.id,
            isNumberLucky: isNumberLucky,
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
        userBankId: null,
        isCashPayment: (method == PaymentMethod.cash),
        note: note,
        orderPackages: orderPackages,
        orderMonthCombos: orderMonthCombos,
      );

      postCheckout.setParams(params);
      final OrderCreatedEntity result = await postCheckout.exec();

      for (var cartEntity in state.cartEntities) {
        if (cartEntity.type == CartType.package) {
          for (var item in cartEntity.items) {
            for (var option
                in item.selectedOptions.where((e) => e.isSelected)) {
              deleteItemFromCart.setParams(cartEntity);
              deleteItemFromCart.setItemParams(item);
              deleteItemFromCart.setItemOptionParams(option);
              await deleteItemFromCart.exec();
            }
          }
        } else if (cartEntity.type == CartType.combo) {
          deleteComboFromCart.setParams(cartEntity);
          await deleteComboFromCart.exec();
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

  FutureOr<void> _onConfirmPayment(
    ConfirmPaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    try {
      confirmPayment.setParams(event.orderId);
      await confirmPayment.exec();
      event.onSuccess?.call();
    } catch (e) {
      LogUtils.e("Xác nhận thanh toán thất bại: ${e.toString()}");
      event.onFailure?.call();
    }
  }

  FutureOr<void> _onFetchPaymentDetails(
    FetchPaymentDetailsEvent event,
    Emitter<PaymentState> emit,
  ) async {
    try {
      fetchPaymentDetails.setParams(event.orderId);
      final PaymentDetailsConfirmEntity details =
          await fetchPaymentDetails.exec();
      emit(state.copyWith(paymentDetails: details));
    } catch (e) {
      LogUtils.e(e.toString());
      event.onFailure?.call();
    }
  }

  FutureOr<void> _fetchLuckyWheelItems(
    FetchLuckyWheelItemsEvent event,
    Emitter<PaymentState> emit,
  ) async {
    try {
      emit(state.copyWith(isLuckyWheelLoading: true));
      getLuckyWheelItems.setParams(event.packageId);
      final List<PrizeEntity> prizes = await getLuckyWheelItems.exec();
      emit(state.copyWith(
        luckyWheelItems: prizes,
        isLuckyWheelLoading: false,
        luckyWheelErrorMessage: null,
      ));
      event.onSuccess?.call();
    } catch (e) {
      emit(state.copyWith(
        isLuckyWheelLoading: false,
        luckyWheelErrorMessage: 'Không thể tải danh sách phần thưởng',
      ));
      event.onFailure?.call();
    }
  }

  FutureOr<void> _onSpinLuckyWheel(
    SpinLuckyWheelEvent event,
    Emitter<PaymentState> emit,
  ) async {
    if (state.isSpinning ||
        state.luckyNumberIds.isEmpty ||
        state.spinsLeft <= 0) {
      return;
    }
    emit(state.copyWith(isSpinning: true, spinError: null, currentPrize: null));
    final start = DateTime.now();
    try {
      final List<String> remainingIds = List.from(state.luckyNumberIds);
      final String luckyNumberId = remainingIds.removeAt(0);
      getLuckyNumberUseCase.setParams(luckyNumberId);
      final luckyNumber = await getLuckyNumberUseCase.exec();
      if (luckyNumber == null) {
        emit(state.copyWith(
          luckyNumberIds: remainingIds,
          spinsLeft: state.spinsLeft - 1,
          isSpinning: false,
          spinError: 'Lượt quay không hợp lệ',
        ));
        return;
      }
      final packageId = luckyNumber.packageId;
      final luckyNumberCode = luckyNumber.luckyNumberCode;
      getLuckyWheelItems.setParams(packageId);
      final List<PrizeEntity> prizes = await getLuckyWheelItems.exec();
      final PrizeEntity? prize = prizes.firstWhereOrNull(
        (item) => item.codeSetting == luckyNumberCode,
      );
      final duration = DateTime.now().difference(start);
      final minDuration = Duration(seconds: 3);
      if (duration < minDuration) {
        await Future.delayed(minDuration - duration);
      }
      emit(state.copyWith(
        currentPrize: prize,
        luckyNumberIds: remainingIds,
        spinsLeft: state.spinsLeft - 1,
        isSpinning: false,
        spinError: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isSpinning: false,
        spinError: 'Có lỗi xảy ra khi quay: ${e.toString()}',
      ));
    }
  }
}
