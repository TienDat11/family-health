import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/cart_entity.dart';

class CartTypeConverter implements JsonConverter<CartType, dynamic> {
  const CartTypeConverter();

  @override
  CartType fromJson(dynamic json) {
    if (json is String) {
      final normalized = json.trim().toLowerCase();
      if (normalized == 'gói lẻ' || normalized == 'package') {
        return CartType.package;
      }
      if (normalized == 'combo tháng' || normalized == 'combo') {
        return CartType.combo;
      }
    }
    // Default fallback
    return CartType.package;
  }

  @override
  dynamic toJson(CartType object) => object.value;
}
