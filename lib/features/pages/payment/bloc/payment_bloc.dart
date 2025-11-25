import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/month_combo_order_params.dart';
import 'package:glasses/data/requests/order_params.dart';
import 'package:glasses/data/responses/month_combo_order_response.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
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
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';

part 'payment_state.dart';
part 'payment_event.dart';

class PaymentBloc extends BaseBloc<PaymentEvent, PaymentState> {
  final GetDefaultAddressUseCase getDefaultAddress;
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
  final ForwardGeocodeAddressUseCase forwardGeocodeAddress;
  final PostCheckoutMonthComboUseCase postCheckoutMonthCombo;

  PaymentBloc({
    required this.getDefaultAddress,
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
    required this.forwardGeocodeAddress,
    required this.postCheckoutMonthCombo,
  }) : super(PaymentState.initialize()) {
    on<InitialPaymentEvent>(_onInitialPayment);
    on<SelectPaymentAddressEvent>(_onSelectPaymentAddress);
    on<SelectPaymentMethodEvent>(_onSelectPaymentMethod);
    on<SelectVoucherEvent>(_onSelectVoucher);
    on<RemoveVoucherEvent>(_onRemoveVoucher);
    on<CheckoutPaymentEvent>(_onCheckoutPayment);
    on<CheckoutMonthComboPaymentEvent>(_onCheckoutMonthComboPayment);
    on<ConfirmPaymentEvent>(_onConfirmPayment);
    on<FetchPaymentDetailsEvent>(_onFetchPaymentDetails);
    on<FetchLuckyWheelItemsEvent>(_fetchLuckyWheelItems);
    on<SpinLuckyWheelEvent>(_onSpinLuckyWheel);
    on<UpdateCartItemOptionAtIndexEvent>(_onUpdateCartItemOptionAtIndex);
    on<RefreshAddressAndLocationEvent>(_onRefreshAddressAndLocation);
    on<SetTechnicianDistanceValidityEvent>(_onSetTechDistanceValidity);
    on<UpdateCartItemFullOptionsEvent>(_onUpdateCartItemFullOptions);
  }

  bool _isValidCoord(double? lat, double? lon) {
    if (lat == null || lon == null) return false;
    if (lat == 0 || lon == 0) return false;
    return lat >= -90 && lat <= 90 && lon >= -180 && lon <= 180;
  }

  Future<(double?, double?)> _geocodeLatLonFromAddress(
      String? fullAddressText) async {
    if (fullAddressText == null || fullAddressText.trim().isEmpty) {
      return (null, null);
    }
    try {
      final geo = await forwardGeocodeAddress.exec(fullAddressText.trim());
      return (geo?.latitude, geo?.longitude);
    } catch (e) {
      LogUtils.e('Payment geocode error: $e');
      return (null, null);
    }
  }

  AddressEntity? _findAddressById(List<AddressEntity> list, String id) {
    for (final a in list) {
      if (a.id == id) return a;
    }
    return null;
  }

  MonthComboOrderParams _buildMonthComboParams({
    required String clientId,
    required String addressId,
    required String? note,
    required Map<String, VoucherEntity> cartVouchers,
  }) {
    final entries = <MonthComboEntryParams>[];
    for (final cart
        in state.cartEntities.where((e) => e.type == CartType.combo)) {
      final firstItem = cart.items.firstOrNull;
      final PackageComboEntity? firstPackage =
          firstItem is PackageComboEntity ? firstItem : null;

      final String? serviceId = firstPackage?.service?.id;
      final String? serviceTypeId = firstPackage?.serviceOption?.id;

      if (serviceId == null || serviceTypeId == null) {
        LogUtils.e(
            "Invalid Combo Cart ${cart.id}: Missing serviceId or serviceTypeId on PackageComboEntity");
        continue;
      }
      final pkgs = cart.items.map((it) {
        return MonthComboPackageItemParams(comboPackageId: it.id);
      }).toList();
      final monthId = cart.orderMonthComboId ?? cart.id;
      entries.add(
        MonthComboEntryParams(
          monthComboId: monthId,
          voucherId: cartVouchers[cart.id]?.id,
          listOrderComboPackage: pkgs,
          serviceId: serviceId,
          serviceTypeId: serviceTypeId,
        ),
      );
    }
    return MonthComboOrderParams(
      clientId: clientId,
      addressId: addressId,
      userBankId: null,
      isCashPayment: state.paymentMethod == PaymentMethod.cash,
      note: note,
      listOrderMonthCombo: entries,
      onWeb: kIsWeb,
    );
  }

  FutureOr<void> _onInitialPayment(
      InitialPaymentEvent event, Emitter<PaymentState> emit) async {
    LogUtils.methodIn();
    try {
      final List<CartEntity> cartEntities =
          event.cartEntities ?? await fetchCart.exec();
      AddressEntity? address = event.address ?? await getDefaultAddress.exec();
      String? fullAddressText = address?.address;
      double? currentLat = address?.latitude;
      double? currentLon = address?.longitude;
      if (!_isValidCoord(currentLat, currentLon) &&
          (fullAddressText?.isNotEmpty ?? false)) {
        final res = await _geocodeLatLonFromAddress(fullAddressText);
        currentLat = res.$1;
        currentLon = res.$2;
      }
      final List<ServiceEntity> services = await Future.wait([
        ...cartEntities.where((e) => e.type == CartType.package).map((e) async {
          try {
            fetchPackageItem.setParams(e.serviceId);
            return await fetchPackageItem.exec();
          } catch (error) {
            LogUtils.e('Failed to fetch package ${e.serviceId}: $error');
            return ServiceEntity(
                id: e.serviceId,
                title: '',
                description: '',
                price: '0',
                numOfUsed: 0,
                rating: 0.0,
                listVouchers: []);
          }
        }),
      ]);
      final Map<String, List<VoucherEntity>> voucherMap = Map.fromEntries(
        services
            .map((service) => MapEntry(service.id, service.listVouchers ?? [])),
      );
      PaymentMethod paymentMethod = PaymentMethod.cash;
      CartType type = CartType.package;
      if (cartEntities.every((e) => e.type == CartType.combo)) {
        paymentMethod = PaymentMethod.credit;
        type = CartType.combo;
      }
      emit(state.copyWith(
        paymentMethod: paymentMethod,
        type: type,
        address: address,
        voucherMap: voucherMap,
        currentLat: currentLat,
        currentLon: currentLon,
        isInitialLoading: false,
      ));
      _calculatePrice(cartEntities: cartEntities, cartVouchers: {}, emit: emit);
      for (var cart in cartEntities) {
        LogUtils.d("ID của cart: ${cart.id}");
      }
      final invalidSet = _computeInvalidTimeUuids(cartEntities);
      emit(state.copyWith(invalidTimeOptionUuids: invalidSet));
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
        if (cartVouchers[e.serviceId] != null) {
          promotionPrice += (totalEntityBeforePrice - promotionPrice) *
              (cartVouchers[e.serviceId]!).percent ~/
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
      SelectPaymentAddressEvent event, Emitter<PaymentState> emit) async {
    LogUtils.methodIn();
    try {
      final chosen = event.entity;
      double? lat = chosen.latitude;
      double? lon = chosen.longitude;
      if (!_isValidCoord(lat, lon)) {
        final res = await _geocodeLatLonFromAddress(chosen.address);
        lat = res.$1;
        lon = res.$2;
      }
      emit(state.copyWith(address: chosen, currentLat: lat, currentLon: lon));
    } catch (_) {
      emit(state.copyWith(address: event.entity));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectPaymentMethod(
      SelectPaymentMethodEvent event, Emitter<PaymentState> emit) {
    LogUtils.methodIn();
    if (state.type == CartType.combo && event.method != PaymentMethod.credit) {
      LogUtils.d('[Payment] combo-only -> force credit method');
      emit(state.copyWith(paymentMethod: PaymentMethod.credit));
      LogUtils.methodOut();
    }
    emit(state.copyWith(paymentMethod: event.method));
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectVoucher(
      SelectVoucherEvent event, Emitter<PaymentState> emit) {
    LogUtils.methodIn();
    final Map<String, VoucherEntity> vouchers = Map.from(state.cartVouchers);
    vouchers[event.entityId] = event.voucher;
    emit(state.copyWith(cartVouchers: vouchers));
    _calculatePrice(
        cartEntities: state.cartEntities, cartVouchers: vouchers, emit: emit);
    LogUtils.methodOut();
  }

  FutureOr<void> _onRemoveVoucher(
      RemoveVoucherEvent event, Emitter<PaymentState> emit) {
    LogUtils.methodIn();
    final Map<String, VoucherEntity> vouchers = Map.from(state.cartVouchers);
    vouchers.remove(event.entityId);
    emit(state.copyWith(cartVouchers: vouchers));
    _calculatePrice(
        cartEntities: state.cartEntities, cartVouchers: vouchers, emit: emit);
    LogUtils.methodOut();
  }

  String _techId(dynamic t) {
    if (t is ExpertiseTechnicianDistanceEntity) return t.technician.id;
    if (t is TechnicianEntity) return t.id;
    try {
      if (t.technician?.id is String) return t.technician.id as String;
      if (t.id is String) return t.id as String;
    } catch (_) {}
    return '';
  }

  bool _optionIsBookingNow(dynamic option) {
    try {
      final DateTime d = _optionDateOrNow(option);
      final String t = _optionTimeOrNow(option);
      final parts = t.split(':');
      final h = int.tryParse(parts.elementAt(0)) ?? 0;
      final m = int.tryParse(parts.elementAt(1)) ?? 0;
      final scheduled = DateTime(d.year, d.month, d.day, h, m);
      final now = DateTime.now();
      final sameDay = scheduled.year == now.year &&
          scheduled.month == now.month &&
          scheduled.day == now.day;
      if (!sameDay) return false;
      final diff = scheduled.difference(now).inMinutes.abs();
      return diff <= 10;
    } catch (_) {
      return false;
    }
  }

  DateTime _optionDateOrNow(dynamic option) {
    try {
      final d = option.date;
      if (d is DateTime) return d;
    } catch (_) {}
    return DateTime.now();
  }

  String _optionTimeOrNow(dynamic option) {
    try {
      final t = option.time;
      if (t is String && t.isNotEmpty) return t;
    } catch (_) {}
    final now = DateTime.now();
    return "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
  }

  String _serviceIdFromOption(
      CartItemEntity item, CartItemOptionEntity option) {
    final s = option.serviceId?.trim();
    if (s != null && s.isNotEmpty) return s;
    return item.id;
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

      AddressEntity? chosenAddress =
          state.address ?? await getDefaultAddress.exec();
      String? fullAddressText = chosenAddress?.address;
      double? currentLat = chosenAddress?.latitude;
      double? currentLon = chosenAddress?.longitude;
      if (!_isValidCoord(currentLat, currentLon) &&
          (fullAddressText?.isNotEmpty ?? false)) {
        final res = await _geocodeLatLonFromAddress(fullAddressText);
        currentLat = res.$1;
        currentLon = res.$2;
      }
      emit(state.copyWith(currentLat: currentLat, currentLon: currentLon));

      final onlyCombo = state.cartEntities.isNotEmpty &&
          state.cartEntities.every((e) => e.type == CartType.combo);

      if (onlyCombo) {
        final params = _buildMonthComboParams(
          clientId: profileId!,
          addressId: addressId!,
          note: note,
          cartVouchers: state.cartVouchers,
        );
        postCheckoutMonthCombo.setParams(params);
        final resp = await postCheckoutMonthCombo.exec();
        emit(state.unloading());
        event.onComboSuccess?.call(resp);
        unawaited(_cleanupCartSilently());
        return;
      }

      final List<OrderPackageParams> orderPackages = [];
      final List<OrderMonthComboParams> orderMonthCombos = [];
      final Map<String, VoucherEntity> cartVouchers =
          Map.from(state.cartVouchers);

      for (final cartEntity in state.cartEntities) {
        final List<OrderServiceParams> orderServices = [];

        if (cartEntity.type == CartType.package) {
          for (final item in cartEntity.items) {
            final Map<String, List<OrderServiceTypeParams>> byServiceId = {};

            for (final option in item.selectedOptions) {
              if (option.numOfOption <= 0) continue;

              final String sid = _serviceIdFromOption(item, option);

              final List<OrderServiceTechnicianParams> listOrderTechnicians =
                  [];
              final List<dynamic> selectedTechs =
                  (option.technicians ?? <dynamic>[]);

              for (final tech in selectedTechs) {
                final techId = _techId(tech);
                if (techId.isEmpty) continue;
                final isNow = _optionIsBookingNow(option);
                listOrderTechnicians.add(
                  OrderServiceTechnicianParams(
                    schedule: _optionDateOrNow(option),
                    serveTime: _optionTimeOrNow(option),
                    isBookingNow: isNow,
                    currentLat: currentLat,
                    currentLon: currentLon,
                    technicianId: techId,
                  ),
                );
              }

              final String? comboPkgId =
                  (cartEntity.orderMonthComboId != null &&
                          cartEntity.orderMonthComboId!.isNotEmpty)
                      ? cartEntity.comboPackageId
                      : null;

              final st = OrderServiceTypeParams(
                serviceTypeId: option.id,
                comboPackageId: comboPkgId,
                quantity: option.numOfOption,
                isAddSurcharge: false,
                listOrderTechnician: listOrderTechnicians,
              );

              byServiceId
                  .putIfAbsent(sid, () => <OrderServiceTypeParams>[])
                  .add(st);
            }

            for (final entry in byServiceId.entries) {
              orderServices.add(
                OrderServiceParams(
                  serviceId: entry.key,
                  orderServiceTypes: entry.value,
                ),
              );
            }
          }

          final isNumberLucky =
              (cartVouchers[cartEntity.serviceId]?.type == 'voucherSoMayMan');

          orderPackages.add(
            OrderPackageParams(
              packageId: cartEntity.id,
              voucherId:
                  isNumberLucky ? null : cartVouchers[cartEntity.serviceId]?.id,
              orderMonthComboId: cartEntity.orderMonthComboId,
              isNumberLucky: isNumberLucky,
              orderServices: orderServices,
            ),
          );
        } else if (cartEntity.type == CartType.combo) {
          final List<OrderComboPackageParams> orderComboPackages = [];
          for (final item in cartEntity.items) {
            final int selectedCount = item.selectedOptions.isNotEmpty
                ? item.selectedOptions.length
                : 0;
            final int qty = selectedCount > 0
                ? selectedCount
                : (item.numberUse + item.giveMore);
            orderComboPackages.add(
              OrderComboPackageParams(
                comboPackageId: item.id,
                quantity: qty,
              ),
            );
          }
          final monthId = cartEntity.orderMonthComboId ?? cartEntity.id;
          orderMonthCombos.add(
            OrderMonthComboParams(
              monthComboId: monthId,
              orderComboPackages: orderComboPackages,
            ),
          );
        }
      }

      final params = OrderParams(
        clientId: profileId!,
        addressId: addressId!,
        userBankId: null,
        isCashPayment: (method == PaymentMethod.cash),
        note: note,
        orderPackages: orderPackages,
        orderMonthCombos: orderMonthCombos,
      );

      for (final cart in state.cartEntities) {
        cart.log(prefix: "[Payment] Cart");
      }
      final checkoutPayload = params.toJson();
      LogUtils.d(
          "[Payment] Checkout OrderParams: ${jsonEncode(checkoutPayload)}");
      for (final c in orderMonthCombos) {
        LogUtils.d(
            "[Payment] Combo monthId=${c.monthComboId} packages=${c.orderComboPackages.map((e) => {
                  'comboPackageId': e.comboPackageId,
                  'quantity': e.quantity
                }).toList()}");
      }

      for (final p in orderPackages) {
        for (final s in p.orderServices) {
          LogUtils.d(
              "[Payment] packageId=${p.packageId} serviceId=${s.serviceId} types=${s.orderServiceTypes.map((t) => t.serviceTypeId).toList()}");
        }
      }

      postCheckout.setParams(params);
      final OrderCreatedEntity result = await postCheckout.exec();

      emit(state.unloading());
      event.onPackageSuccess?.call(result);
      unawaited(_cleanupCartSilently());
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
      final refreshedCarts = _refreshBookingNowTimes(state.cartEntities);
      final invalidSet = _computeInvalidTimeUuids(refreshedCarts);
      emit(state.copyWith(
        cartEntities: refreshedCarts,
        invalidTimeOptionUuids: invalidSet,
      ));
      emit(state.unloading());
      event.onFailure?.call();
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onCheckoutMonthComboPayment(
      CheckoutMonthComboPaymentEvent event, Emitter<PaymentState> emit) async {
    LogUtils.methodIn();
    try {
      final String? profileId = localStorage.getProfileId();
      final String? addressId = state.address?.id;
      if (profileId.isNullOrEmpty || addressId.isNullOrEmpty) {
        event.onFailure?.call();
        return;
      }
      final hasCombo = state.cartEntities.any((e) => e.type == CartType.combo);
      if (!hasCombo) {
        LogUtils.e('[Payment] No combo carts to checkout.');
        event.onFailure?.call();
        return;
      }
      emit(state.loading());
      const String note = Constants.kEmpty;

      AddressEntity? chosenAddress =
          state.address ?? await getDefaultAddress.exec();
      String? fullAddressText = chosenAddress?.address;
      double? currentLat = chosenAddress?.latitude;
      double? currentLon = chosenAddress?.longitude;
      if (!_isValidCoord(currentLat, currentLon) &&
          (fullAddressText?.isNotEmpty ?? false)) {
        final res = await _geocodeLatLonFromAddress(fullAddressText);
        currentLat = res.$1;
        currentLon = res.$2;
      }
      emit(state.copyWith(currentLat: currentLat, currentLon: currentLon));

      final params = _buildMonthComboParams(
        clientId: profileId!,
        addressId: addressId!,
        note: note,
        cartVouchers: state.cartVouchers,
      );

      LogUtils.d("[Payment] MonthCombo params: ${jsonEncode(params.toJson())}");

      postCheckoutMonthCombo.setParams(params);
      final MonthComboOrderResponse res = await postCheckoutMonthCombo.exec();

      emit(state.unloading());
      event.onSuccess?.call(res);
      unawaited(_cleanupCartSilently());
    } catch (e) {
      LogUtils.e("[Payment] MonthCombo checkout error: $e");
      emit(state.unloading());
      event.onFailure?.call();
    }
    LogUtils.methodOut();
  }

  Future<void> _cleanupCartSilently() async {
    LogUtils.d("[Payment] Cleanup cart started");
    try {
      for (final cartEntity in state.cartEntities) {
        if (cartEntity.type == CartType.package) {
          for (final item in cartEntity.items) {
            for (final option
                in item.selectedOptions.where((e) => e.isSelected)) {
              try {
                deleteItemFromCart.setParams(cartEntity);
                deleteItemFromCart.setItemParams(item);
                deleteItemFromCart.setItemOptionParams(option);
                await deleteItemFromCart.exec();
                LogUtils.d(
                    "[Payment] Deleted item option uuid=${option.uuid} from cart=${cartEntity.id}");
              } catch (e) {
                LogUtils.e(
                    "[Payment] Delete item failed cart=${cartEntity.id} item=${item.id} uuid=${option.uuid} err=$e");
              }
            }
          }
        } else if (cartEntity.type == CartType.combo) {
          try {
            deleteComboFromCart.setParams(cartEntity);
            await deleteComboFromCart.exec();
            LogUtils.d("[Payment] Deleted combo cart=${cartEntity.id}");
          } catch (e) {
            LogUtils.e(
                "[Payment] Delete combo failed cart=${cartEntity.id} err=$e");
          }
        }
      }
    } catch (e) {
      LogUtils.e("[Payment] Cleanup unexpected error=$e");
    }
    LogUtils.d("[Payment] Cleanup cart done");
  }

  FutureOr<void> _onConfirmPayment(
    ConfirmPaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    try {
      emit(state.loading());
      confirmPayment.setParams(
        ConfirmComboPaymentParams(
          clientId: event.clientId,
          paymentContent: event.paymentContent,
        ),
      );
      await confirmPayment.exec();
      emit(state.unloading());
      event.onSuccess?.call();
    } catch (e) {
      LogUtils.e("Xác nhận thanh toán thất bại: ${e.toString()}");
      emit(state.unloading());
      event.onFailure?.call();
    }
  }

  FutureOr<void> _onFetchPaymentDetails(
      FetchPaymentDetailsEvent event, Emitter<PaymentState> emit) async {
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
      FetchLuckyWheelItemsEvent event, Emitter<PaymentState> emit) async {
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
      SpinLuckyWheelEvent event, Emitter<PaymentState> emit) async {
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
      final PrizeEntity? prize = prizes
          .firstWhereOrNull((item) => item.codeSetting == luckyNumberCode);
      final duration = DateTime.now().difference(start);
      final minDuration = const Duration(seconds: 3);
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

  FutureOr<void> _onUpdateCartItemOptionAtIndex(
      UpdateCartItemOptionAtIndexEvent event, Emitter<PaymentState> emit) {
    final updatedCarts = state.cartEntities.map((c) {
      if (c.id != event.cartId) return c;
      final newItems = c.items.map((it) {
        if (it.id != event.itemId) return it;
        final newOptions = List<CartItemOptionEntity>.from(it.selectedOptions);
        if (event.optionIndex >= 0 && event.optionIndex < newOptions.length) {
          newOptions[event.optionIndex] = event.option;
        }
        return CartItemEntity(
          id: it.id,
          thumbnail: it.thumbnail,
          title: it.title,
          selectedOptions: newOptions,
          price: it.price,
          discount: it.discount,
          numberUse: it.numberUse,
          giveMore: it.giveMore,
          isSelected: it.isSelected,
        );
      }).toList();
      return CartEntity(
        id: c.id,
        serviceId: c.serviceId,
        title: c.title,
        thumbnail: c.thumbnail,
        type: c.type,
        usageTime: c.usageTime,
        surcharges: c.surcharges,
        items: newItems,
        orderMonthComboId: c.orderMonthComboId,
        comboOptionMaxById: c.comboOptionMaxById,
      );
    }).toList();

    _calculatePrice(
      cartEntities: updatedCarts,
      cartVouchers: state.cartVouchers,
      emit: emit,
    );
    final invalidSet = _computeInvalidTimeUuids(updatedCarts);
    emit(state.copyWith(invalidTimeOptionUuids: invalidSet));
  }

  FutureOr<void> _onRefreshAddressAndLocation(
      RefreshAddressAndLocationEvent event, Emitter<PaymentState> emit) async {
    emit(state.copyWith(isLoading: true));
    LogUtils.d(
        "[Payment] RefreshAddressAndLocation started; id=${event.addressId}");
    try {
      AddressEntity? address = state.address;
      if (event.addressId != null &&
          (address == null || address.id != event.addressId)) {
        address = await getDefaultAddress.exec();
      } else {
        address ??= await getDefaultAddress.exec();
      }
      final String? fullAddress = address?.address;
      double? currentLat = address?.latitude;
      double? currentLon = address?.longitude;
      if (!_isValidCoord(currentLat, currentLon) &&
          (fullAddress?.isNotEmpty ?? false)) {
        final res = await _geocodeLatLonFromAddress(fullAddress);
        currentLat = res.$1;
        currentLon = res.$2;
      }

      emit(state.copyWith(
        isLoading: false,
        address: address,
        currentLat: currentLat,
        currentLon: currentLon,
      ));
      LogUtils.d(
          "[Payment] Refresh done: addrId=${address?.id}, lat=$currentLat, lon=$currentLon");
    } catch (e) {
      LogUtils.e("[Payment] RefreshAddressAndLocation error: $e");
      emit(state.copyWith(isLoading: false));
    }
  }

  FutureOr<void> _onSetTechDistanceValidity(
      SetTechnicianDistanceValidityEvent event, Emitter<PaymentState> emit) {
    if (state.isTechDistanceValid != event.isValid) {
      emit(state.copyWith(isTechDistanceValid: event.isValid));
    }
  }

  FutureOr<void> _onUpdateCartItemFullOptions(
      UpdateCartItemFullOptionsEvent event, Emitter<PaymentState> emit) {
    final updatedCarts = state.cartEntities.map((c) {
      if (c.id != event.cartId) return c;
      final newItems = c.items.map((it) {
        if (it.id != event.itemId) return it;
        return CartItemEntity(
          id: it.id,
          thumbnail: it.thumbnail,
          title: it.title,
          selectedOptions: List<CartItemOptionEntity>.from(event.options),
          price: it.price,
          discount: it.discount,
          numberUse: it.numberUse,
          giveMore: it.giveMore,
          isSelected: it.isSelected,
        );
      }).toList();
      return CartEntity(
        id: c.id,
        serviceId: c.serviceId,
        title: c.title,
        thumbnail: c.thumbnail,
        type: c.type,
        usageTime: c.usageTime,
        surcharges: c.surcharges,
        items: newItems,
        orderMonthComboId: c.orderMonthComboId,
        comboOptionMaxById: c.comboOptionMaxById,
      );
    }).toList();

    _calculatePrice(
      cartEntities: updatedCarts,
      cartVouchers: state.cartVouchers,
      emit: emit,
    );
    final invalidSet = _computeInvalidTimeUuids(updatedCarts);
    emit(state.copyWith(invalidTimeOptionUuids: invalidSet));
  }
}

extension on PaymentBloc {
  DateTime? _scheduledOf(CartItemOptionEntity o) {
    if (o.date == null || o.time == null || o.time!.isEmpty) return null;
    final parts = o.time!.split(':');
    final h = int.tryParse(parts.elementAt(0)) ?? 0;
    final m = int.tryParse(parts.elementAt(1)) ?? 0;
    final d = o.date!;
    return DateTime(d.year, d.month, d.day, h, m);
  }

  Set<String> _computeInvalidTimeUuids(List<CartEntity> carts) {
    final now = DateTime.now();
    final out = <String>{};
    for (final c in carts) {
      if (c.type != CartType.package) continue;
      for (final it in c.items) {
        for (final opt in it.selectedOptions) {
          if (opt.uuid == null) continue;
          final isNow = _optionIsBookingNow(opt);
          if (isNow) continue;
          final scheduled = _scheduledOf(opt);
          if (scheduled == null || scheduled.isBefore(now)) {
            out.add(opt.uuid!);
          }
        }
      }
    }
    return out;
  }

  List<CartEntity> _refreshBookingNowTimes(List<CartEntity> carts) {
    final now = DateTime.now();
    final dn = DateTime(now.year, now.month, now.day);
    final hh = now.hour;
    final mm = now.minute;
    return carts.map((c) {
      if (c.type != CartType.package) return c;
      final newItems = c.items.map((it) {
        final newOpts = it.selectedOptions.map((opt) {
          if (_optionIsBookingNow(opt)) {
            final cloned = opt.clone();
            cloned.date = dn;
            cloned.time =
                "${hh.toString().padLeft(2, '0')}:${mm.toString().padLeft(2, '0')}";
            return cloned;
          }
          return opt;
        }).toList();
        return CartItemEntity(
          id: it.id,
          thumbnail: it.thumbnail,
          title: it.title,
          selectedOptions: newOpts,
          price: it.price,
          discount: it.discount,
          numberUse: it.numberUse,
          giveMore: it.giveMore,
          isSelected: it.isSelected,
        );
      }).toList();
      return CartEntity(
        id: c.id,
        serviceId: c.serviceId,
        title: c.title,
        thumbnail: c.thumbnail,
        type: c.type,
        usageTime: c.usageTime,
        surcharges: c.surcharges,
        items: newItems,
        orderMonthComboId: c.orderMonthComboId,
        comboOptionMaxById: c.comboOptionMaxById,
      );
    }).toList();
  }
}
