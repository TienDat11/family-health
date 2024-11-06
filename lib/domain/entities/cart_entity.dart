import 'package:glasses/domain/entities/technician_entity.dart';

enum CartType { combo, package }

class CartEntity {
  final String id;
  final CartType type;
  List<CartItemEntity> items;

  CartEntity({
    required this.id,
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
  CartItemOptionEntity? option;
  int? numOfOption;
  DateTime? bookingTime;
  TechnicianEntity? technician;

  CartItemEntity({
    required this.id,
    this.option,
    this.bookingTime,
    this.technician,
  });
}

class CartItemOptionEntity {
  final String id;
  CartItemOptionEntity({
    required this.id,
  });
}
