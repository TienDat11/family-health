import 'package:glasses/domain/entities/technician_entity.dart';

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
  // combo
  final int usageTime;

  CartEntity({
    required this.id,
    required this.title,
    this.thumbnail,
    required this.type,
    this.items = const [],
    this.usageTime = 0,
  });

  @override
  String toString() {
    return "{id: $id, type: $type, items: $items}";
  }
}

class CartItemEntity {
  final String id;
  final String? thumbnail;
  final String title;
  // package
  CartItemOptionEntity? option;
  int numOfOption;
  DateTime? bookingTime;
  TechnicianEntity? technician;
  bool isSelected;
  // combo
  int price;
  int discount;
  int numberUse;
  int giveMore;

  bool get isEnabled {
    return (option != null) && (bookingTime != null) && (technician != null);
  }

  CartItemEntity({
    required this.id,
    this.thumbnail,
    required this.title,
    this.option,
    this.bookingTime,
    this.technician,
    this.numOfOption = 0,
    this.isSelected = false,
    this.price = 0,
    this.discount = 0,
    this.numberUse = 0,
    this.giveMore = 0,
  });

  @override
  String toString() {
    return "[id: $id, option: ${option?.id}, bookingTime:$bookingTime, numOfOption: $numOfOption]";
  }
}

class CartItemOptionEntity {
  final String id;
  final String title;
  final int price;
  final int discount;
  CartItemOptionEntity({
    required this.id,
    required this.title,
    required this.price,
    required this.discount,
  });
}
