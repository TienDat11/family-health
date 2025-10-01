import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';

enum CartType {
  combo("combo"),
  package("package");

  const CartType(this.value);

  final String value;
}

class CartEntity {
  final String id;
  final String title;
  final String? thumbnail;
  final CartType type;
  List<CartItemEntity> items;
  List<SurchargeEntity> surcharges;
  final int usageTime;

  CartEntity({
    required this.id,
    required this.title,
    this.thumbnail,
    required this.type,
    this.items = const [],
    this.surcharges = const [],
    this.usageTime = 0,
  });

  @override
  String toString() {
    return "{id: $id, type: $type, items: $items}";
  }
}

enum SurchargeType {
  time("byTime"),
  distance("byDistance");

  const SurchargeType(this.value);
  final String value;

  static SurchargeType? tryParse(String? s) {
    if (s == SurchargeType.time.value) {
      return SurchargeType.time;
    } else if (s == SurchargeType.distance.value) {
      return SurchargeType.distance;
    } else {
      return null;
    }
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
  });

  @override
  String toString() {
    return "[id: $id]";
  }
}

class CartItemOptionEntity {
  String? uuid;
  final String id;
  final String title;
  final int price;
  final int discount;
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
      isSelected: isSelected,
      discount: discount,
      numOfOption: numOfOption,
      date: date,
      time: time,
      timeSurcharge: timeSurcharge,
      distanceSurcharge: distanceSurcharge,
      technicians: technicians == null
          ? null
          : List<ExpertiseTechnicianDistanceEntity>.from(technicians!),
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
    };
  }
}
