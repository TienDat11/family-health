import 'dart:convert';

import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/shared/utils/log_utils.dart';

enum CartType {
  combo("combo"),
  package("package");

  const CartType(this.value);
  final String value;
}

class CartEntity {
  final String id;
  final String serviceId;
  final String title;
  final String? thumbnail;
  final CartType type;
  List<CartItemEntity> items;
  List<SurchargeEntity> surcharges;
  final int usageTime;
  final String? orderMonthComboId;
  final String? comboPackageId;
  final Map<String, int>? comboOptionMaxById;

  CartEntity({
    required this.id,
    required this.serviceId,
    required this.title,
    this.thumbnail,
    required this.type,
    this.items = const [],
    this.surcharges = const [],
    this.usageTime = 0,
    this.orderMonthComboId,
    this.comboPackageId,
    this.comboOptionMaxById,
  });

  CartEntity copyWith({
    String? id,
    String? serviceId,
    String? title,
    String? thumbnail,
    CartType? type,
    int? usageTime,
    List<SurchargeEntity>? surcharges,
    String? orderMonthComboId,
    String? comboPackageId,
    Map<String, int>? comboOptionMaxById,
    List<CartItemEntity>? items,
  }) {
    return CartEntity(
      id: id ?? this.id,
      serviceId: serviceId ?? this.serviceId,
      title: title ?? this.title,
      thumbnail: thumbnail ?? this.thumbnail,
      type: type ?? this.type,
      usageTime: usageTime ?? this.usageTime,
      surcharges: surcharges ?? this.surcharges,
      orderMonthComboId: orderMonthComboId ?? this.orderMonthComboId,
      comboPackageId: comboPackageId ?? this.comboPackageId,
      comboOptionMaxById: comboOptionMaxById ?? this.comboOptionMaxById,
      items: items ?? this.items,
    );
  }

  @override
  String toString() {
    return "{id: $id, serviceId: $serviceId, type: $type, items: $items}";
  }
}

enum SurchargeType {
  time("byTime"),
  distance("byDistance");

  const SurchargeType(this.value);
  final String value;

  static SurchargeType? tryParse(String? s) {
    if (s == SurchargeType.time.value) return SurchargeType.time;
    if (s == SurchargeType.distance.value) return SurchargeType.distance;
    return null;
  }
}

class SurchargeEntity {
  final String id;
  final SurchargeType? type;
  final String from;
  final String to;
  final int price;

  SurchargeEntity({
    required this.id,
    this.type,
    required this.from,
    required this.to,
    required this.price,
  });
}

class CartItemEntity {
  final String id;
  final String? thumbnail;
  final String title;
  List<CartItemOptionEntity> selectedOptions;
  int price;
  int discount;
  int numberUse;
  int giveMore;
  bool isSelected;
  int percent;
  CartItemEntity({
    required this.id,
    this.thumbnail,
    required this.title,
    this.selectedOptions = const [],
    this.price = 0,
    this.discount = 0,
    this.numberUse = 0,
    this.giveMore = 0,
    this.isSelected = false,
    this.percent = 0,
  });

  @override
  String toString() => "[id: $id]";
}

class CartItemOptionEntity {
  String? uuid;
  final String id;
  final String title;
  final int price;
  final int discount;
  final String? serviceId;
  final int? percent;
  int numOfOption;
  DateTime? date;
  String? time;
  int timeSurcharge;
  int distanceSurcharge;

  List<ExpertiseTechnicianDistanceEntity>? technicians;

  bool isSelected;

  bool get isEnabled {
    return (date != null) && (time != null);
  }

  CartItemOptionEntity({
    this.uuid,
    required this.id,
    required this.title,
    required this.price,
    required this.discount,
    this.percent = 0,
    this.serviceId,
    this.isSelected = false,
    this.numOfOption = 0,
    this.date,
    this.time,
    this.timeSurcharge = 0,
    this.distanceSurcharge = 0,
    this.technicians,
  });

  CartItemOptionEntity clone() {
    return CartItemOptionEntity(
      uuid: uuid,
      id: id,
      title: title,
      price: price,
      discount: discount,
      serviceId: serviceId,
      isSelected: isSelected,
      numOfOption: numOfOption,
      date: date,
      time: time,
      timeSurcharge: timeSurcharge,
      distanceSurcharge: distanceSurcharge,
      technicians: technicians == null
          ? null
          : List<ExpertiseTechnicianDistanceEntity>.from(technicians!),
      percent: percent,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "uuid": uuid,
      "id": id,
      "title": title,
      "price": price,
      "isSelected": isSelected,
      "discount": discount,
      "numOfOption": numOfOption,
      "date": date,
      "time": time,
      "serviceId": serviceId,
    };
  }
}

extension CartEntityLogExt on CartEntity {
  Map<String, dynamic> toLogMap() {
    return {
      "id": id,
      "serviceId": serviceId,
      "title": title,
      "thumbnail": thumbnail,
      "type": type.value,
      "usageTime": usageTime,
      "orderMonthComboId": orderMonthComboId,
      "comboOptionMaxById": comboOptionMaxById,
      "surcharges": surcharges.map((e) => e.toLogMap()).toList(),
      "items": items.map((e) => e.toLogMap()).toList(),
    };
  }

  String toLogString() => jsonEncode(toLogMap());

  void log({String prefix = "CartEntity"}) {
    LogUtils.d("$prefix: ${toLogString()}");
  }
}

extension SurchargeEntityLogExt on SurchargeEntity {
  Map<String, dynamic> toLogMap() {
    return {
      "id": id,
      "type": type?.value,
      "from": from,
      "to": to,
      "price": price,
    };
  }
}

extension CartItemEntityLogExt on CartItemEntity {
  Map<String, dynamic> toLogMap() {
    return {
      "id": id,
      "title": title,
      "thumbnail": thumbnail,
      "price": price,
      "discount": discount,
      "numberUse": numberUse,
      "giveMore": giveMore,
      "isSelected": isSelected,
      "selectedOptions": selectedOptions.map((e) => e.toLogMap()).toList(),
    };
  }
}

extension CartItemOptionEntityLogExt on CartItemOptionEntity {
  Map<String, dynamic> toLogMap() {
    return {
      "uuid": uuid,
      "id": id,
      "title": title,
      "price": price,
      "discount": discount,
      "numOfOption": numOfOption,
      "isSelected": isSelected,
      "date": date?.toIso8601String(),
      "time": time,
      "timeSurcharge": timeSurcharge,
      "distanceSurcharge": distanceSurcharge,
      "serviceId": serviceId,
      "technicians": technicians?.map((e) {
        return {
          "id": e.technician.id,
          "name": e.technician.name,
          "distance": e.distance,
          "distanceString": e.distanceString,
        };
      }).toList(),
    };
  }
}

// CartEntity cartFromCombo(ComboEntity combo, PackageComboEntity selected) {
//   return CartEntity(
//     id: combo.id,
//     serviceId: combo.id,
//     title: combo.title,
//     thumbnail: combo.thumbnail,
//     type: CartType.combo,
//     usageTime: combo.usageTime,
//     items: [
//       CartItemEntity(
//         id: selected.id,
//         thumbnail: selected.thumbnail,
//         title: selected.title,
//         selectedOptions: const [],
//         price: selected.price,
//         discount: selected.discount,
//         numberUse: selected.numberUse,
//         giveMore: selected.giveMore,
//         isSelected: true,
//       ),
//     ],
//   );
// }

CartEntity cartFromCombo(
    ComboEntity combo, PackageComboEntity selectedPackage) {
  final service = selectedPackage.service;
  final option = selectedPackage.serviceOption;

  if (service == null || option == null) {
    throw Exception(
        "Lỗi nghiêm trọng: Combo package ${selectedPackage.id} không chứa service hoặc service type data.");
  }

  return CartEntity(
    id: combo.id,
    serviceId: combo.id,
    title: combo.title,
    thumbnail: combo.thumbnail,
    type: CartType.combo,
    usageTime: combo.usageTime,
    surcharges: combo.surcharges,
    items: [
      PackageComboEntity(
        id: selectedPackage.id,
        title: selectedPackage.title,
        thumbnail: service.thumbnail,
        price: selectedPackage.price,
        discount: selectedPackage.discount,
        numberUse: selectedPackage.numberUse,
        giveMore: selectedPackage.giveMore,
        isSelected: true,
        service: service,
        serviceOption: option,
      )
    ],
    orderMonthComboId: combo.id,
  );
}
