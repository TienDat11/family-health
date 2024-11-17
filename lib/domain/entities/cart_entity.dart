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

  CartEntity({
    required this.id,
    required this.title,
    this.thumbnail,
    required this.type,
    this.items = const [],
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
  CartItemOptionEntity? option;
  int numOfOption;
  DateTime? bookingTime;
  TechnicianEntity? technician;
  bool isSelected;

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
