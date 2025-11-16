import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';

class UseComboMapped {
  final CartEntity cart;
  final List<CartItemEntity> items;
  UseComboMapped({required this.cart, required this.items});
}

class UseComboMapper {
  static UseComboMapped fromOrder(OrderEntity order) {
    final combo = order.combo;
    final remaining = order.numberUsageRemaining ?? 0;
    final usageTime = order.usageTimeMinutes ?? combo?.usageTime ?? 0;

    final baseCart = CartEntity(
      id: combo?.service?.id ?? order.id,
      serviceId: combo?.service?.id ?? order.id,
      title: combo?.service?.title ?? order.title,
      thumbnail: combo?.service?.thumbnail ?? combo?.thumbnail,
      type: CartType.package,
      usageTime: usageTime,
      surcharges: combo?.surcharges ?? const [],
      orderMonthComboId: order.id,
      items: const [],
    );

    if (combo == null || remaining <= 0) {
      return UseComboMapped(cart: baseCart, items: const []);
    }

    final services = combo.comboServices;
    if (services.isEmpty) {
      return UseComboMapped(cart: baseCart, items: const []);
    }

    final svc = services.first;
    final item = CartItemEntity(
      id: svc.id,
      thumbnail: svc.thumbnail ?? baseCart.thumbnail,
      title: svc.title,
      price: 0,
      discount: 0,
      numberUse: remaining,
      giveMore: 0,
      isSelected: false,
    );

    final capped = {for (final o in svc.options) o.id: remaining};

    final cart = CartEntity(
      id: svc.packageId ?? baseCart.id,
      serviceId: baseCart.serviceId,
      title: baseCart.title,
      thumbnail: baseCart.thumbnail,
      type: CartType.package,
      usageTime: usageTime,
      surcharges: baseCart.surcharges,
      orderMonthComboId: order.id,
      comboOptionMaxById: capped,
      items: const [],
    );

    return UseComboMapped(cart: cart, items: [item]);
  }

  static PackageServiceEntity? prebuiltForService(
    OrderEntity order,
    String preferredServiceId,
  ) {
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
        return {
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
      }).toList();

      return {
        "serviceId": e.key,
        "listOrderServiceType": serviceType,
      };
    }).toList();

    return {
      "onWeb": false,
      "clientId": clientId,
      "addressId": addressId,
      "isCashPayment": isCashPayment,
      "note": "",
      "listOrderMonthCombo": [],
      "listOrderPackage": [
        {
          "packageId": packageId,
          "isNumberLucky": false,
          "listOrderService": listOrderService,
        }
      ],
    };
  }
}
