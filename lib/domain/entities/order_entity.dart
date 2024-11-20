import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';

class OrderEntity {
  final String id;
  final String title;
  final OrderStatus status;
  final CartType type;
  final ComboEntity? combo;
  final PackageComboEntity? comboPackage;
  final List<OrderPackageServiceEntity>? services;

  OrderEntity.combo({
    required this.id,
    required this.title,
    required this.status,
    required this.combo,
    required this.comboPackage,
  })  : type = CartType.combo,
        services = null;

  OrderEntity.package({
    required this.id,
    required this.title,
    required this.status,
    required this.services,
  })  : type = CartType.package,
        combo = null,
        comboPackage = null;
}
