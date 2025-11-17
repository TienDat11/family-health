import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';

extension on OrderEntity {
  CartEntity toBaseCartForUsing() {
    String pkgId, svcId, title;
    String? thumbnail;
    List<SurchargeEntity> surcharges;
    String? comboPkgId;

    final time = this.usageTimeMinutes ?? this.combo?.usageTime ?? 0;

    if (this.comboVariant == OrderComboVariant.v2_flat) {
      final PackageServiceEntity? baseService = this.service;

      pkgId = this.combo?.rawPackageId ?? baseService?.packageId ?? this.id;
      svcId = baseService?.id ?? this.id;
      title = this.combo?.title ?? baseService?.title ?? this.title;
      thumbnail = this.combo?.thumbnail ?? baseService?.thumbnail;
      surcharges = this.combo?.service?.surcharges ?? const [];
      comboPkgId = this.comboPackage?.id;
    } else {
      final ServiceEntity? basePackage = this.combo?.service;

      pkgId = basePackage?.id ?? this.id;
      svcId = basePackage?.id ?? this.id;
      title = basePackage?.title ?? this.title;
      thumbnail = this.combo?.thumbnail ?? basePackage?.thumbnail;
      surcharges = basePackage?.surcharges ?? const [];
      comboPkgId = this.comboPackage?.id;
    }

    return CartEntity(
      id: pkgId,
      serviceId: svcId,
      title: title,
      thumbnail: thumbnail,
      type: CartType.package,
      usageTime: time,
      surcharges: surcharges,
      orderMonthComboId: this.id,
      comboPackageId: comboPkgId,
      items: const [],
    );
  }
}

class UseComboMapped {
  final CartEntity cart;
  final List<CartItemEntity> items;
  UseComboMapped({required this.cart, required this.items});
}

class UseComboMapper {
  static UseComboMapped fromOrder(OrderEntity order) {
    final remaining = order.numberUsageRemaining ?? 0;

    final baseCart = order.toBaseCartForUsing();

    if (remaining <= 0) {
      return UseComboMapped(cart: baseCart, items: const []);
    }

    final List<PackageServiceEntity> availableServices;
    final List<CartItemOptionEntity> preSelectedOptions = [];

    if (order.comboVariant == OrderComboVariant.v2_flat) {
      if (order.service != null) {
        availableServices = [order.service!];

        if (order.serviceOption != null) {
          final option = order.serviceOption!;
          preSelectedOptions.add(
            CartItemOptionEntity(
              id: option.id,
              serviceId: option.serviceId,
              title: option.title,
              price: option.price,
              discount: option.discount,
              percent: option.percent,
              numOfOption: 1,
            ),
          );
        }
      } else {
        availableServices = [];
      }
    } else {
      availableServices = order.combo?.comboServices ?? const [];
    }

    if (availableServices.isEmpty) {
      return UseComboMapped(cart: baseCart, items: const []);
    }

    final svc = availableServices.first;

    final item = CartItemEntity(
      id: svc.id,
      thumbnail: svc.thumbnail ?? baseCart.thumbnail,
      title: svc.title,
      price: 0,
      discount: 0,
      percent: 0,
      numberUse: remaining,
      giveMore: 0,
      isSelected: false,
      selectedOptions: preSelectedOptions,
    );

    final capped = {for (final o in svc.options) o.id: remaining};

    final cart = baseCart.copyWith(
      id: baseCart.id,
      comboOptionMaxById: capped,
      items: const [],
    );

    return UseComboMapped(cart: cart, items: [item]);
  }

  static PackageServiceEntity? prebuiltForService(
    OrderEntity order,
    String preferredServiceId,
  ) {
    if (order.comboVariant == OrderComboVariant.v2_flat) {
      final PackageServiceEntity? service = order.service;
      final PackageServiceOptionEntity? option = order.serviceOption;

      if (service != null && option != null) {
        return PackageServiceEntity(
          id: service.id,
          title: service.title,
          packageId: service.packageId,
          thumbnail: service.thumbnail,
          options: [option],
          averageStar: service.averageStar,
          numberUsed: service.numberUsed,
          isActivate: service.isActivate,
        );
      }
      return order.service;
    }

    final list = order.combo?.comboServices ?? const <PackageServiceEntity>[];
    if (list.isEmpty) return null;

    for (final s in list) {
      if (s.id == preferredServiceId) return s;
    }

    return list.first;
  }
}

class OrderPayloadBuilder {
  static Map<String, dynamic> build({
    required String clientId,
    required String addressId,
    required bool isCashPayment,
    required CartEntity cart,
  }) {
    final packageId = cart.id;
    final servicesMap = <String, List<CartItemOptionEntity>>{};

    for (final item in cart.items) {
      for (final opt in item.selectedOptions) {
        final sid = opt.serviceId ?? item.id;
        servicesMap.putIfAbsent(sid, () => []);
        servicesMap[sid]!.add(opt);
      }
    }

    final listOrderService = servicesMap.entries.map((e) {
      final serviceType = e.value.map((opt) {
        final Map<String, dynamic> serviceTypePayload = {
          "serviceTypeId": opt.id,
          "quantity": opt.numOfOption,
          "isAddSurcharge": false,
          "listOrderTechnician": (opt.technicians ?? [])
              .map((t) => {
                    "schedule": opt.date?.toIso8601String().substring(0, 10),
                    "serveTime": opt.time,
                    "current_lat": t.technician.latitude,
                    "current_lon": t.technician.longitude,
                    "isBookingNow": true,
                    "technicianId": t.technician.id,
                  })
              .toList(),
        };

        if (cart.orderMonthComboId != null &&
            cart.orderMonthComboId!.isNotEmpty) {
          serviceTypePayload['comboPackageId'] = cart.comboPackageId;
        }

        return serviceTypePayload;
      }).toList();

      return {
        "serviceId": e.key,
        "listOrderServiceType": serviceType,
      };
    }).toList();

    final orderPackagePayload = <String, dynamic>{
      "packageId": packageId,
      "isNumberLucky": false,
      "listOrderService": listOrderService,
    };

    if (cart.orderMonthComboId != null && cart.orderMonthComboId!.isNotEmpty) {
      orderPackagePayload["orderMonthComboId"] = cart.orderMonthComboId;
    }

    return {
      "onWeb": false,
      "clientId": clientId,
      "addressId": addressId,
      "isCashPayment": isCashPayment,
      "note": "",
      "listOrderMonthCombo": [],
      "listOrderPackage": [
        orderPackagePayload,
      ],
    };
  }
}
