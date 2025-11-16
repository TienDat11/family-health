import 'package:glasses/domain/entities/cart_entity.dart';

class CartPayloadAdapter {
  static Map<String, dynamic> buildOrderPayload({
    required String clientId,
    required String addressId,
    required bool isCashPayment,
    String note = "",
    bool isNumberLucky = false,
    double? currentLat,
    double? currentLon,
    required List<CartEntity> carts,
  }) {
    final List<Map<String, dynamic>> listOrderPackage = [];

    for (final cart in carts) {
      if (cart.type != CartType.package) continue;
      if (cart.items.isEmpty) continue;

      final Map<String, List<Map<String, dynamic>>> servicesByServiceId = {};

      for (final item in cart.items) {
        final selected =
            item.selectedOptions.where((o) => o.numOfOption > 0).toList();
        if (selected.isEmpty) continue;

        for (final opt in selected) {
          final String serviceId = opt.serviceId ?? item.id;
          servicesByServiceId.putIfAbsent(serviceId, () => []);
          servicesByServiceId[serviceId]!.add({
            "serviceTypeId": opt.id,
            "quantity": opt.numOfOption,
            "isAddSurcharge": false,
            "listOrderTechnician": [
              {
                "schedule": opt.date?.toIso8601String().split('T').first,
                "serveTime": opt.time,
                "current_lat": currentLat,
                "current_lon": currentLon,
                "isBookingNow": true,
                "technicianId":
                    (opt.technicians != null && opt.technicians!.isNotEmpty)
                        ? opt.technicians!.first.technician.id
                        : null,
              }
            ]
          });
        }
      }

      if (servicesByServiceId.isEmpty) continue;

      final listOrderService = servicesByServiceId.entries.map((e) {
        return {
          "serviceId": e.key,
          "listOrderServiceType": e.value,
        };
      }).toList();

       listOrderPackage.add({
         "packageId": cart.serviceId,
         "isNumberLucky": isNumberLucky,
         "listOrderService": listOrderService,
       });
    }

    return {
      "onWeb": false,
      "clientId": clientId,
      "addressId": addressId,
      "isCashPayment": isCashPayment,
      "note": note,
      "listOrderMonthCombo": [],
      "listOrderPackage": listOrderPackage,
    };
  }
}
