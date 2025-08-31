import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';

class OrderEntity {
  final String id;
  final String orderCode;
  final String title;
  final OrderStatus status;
  final UserModel? client;
  final CartType type;
  final DateTime orderDate;
  final bool isCashPayment;
  final bool isPayment;
  final int total;
  final int? deposit;
  final int? technicianAmount;
  final AddressEntity? address;
  final ComboEntity? combo;
  final PackageComboEntity? comboPackage;
  final List<OrderPackageServiceEntity>? services;
  final List<LuckyNumberEntity>? luckyNumbers;
  final VoucherEntity? voucher;
  final String? cancelReason;

  OrderEntity.combo({
    required this.id,
    required this.orderCode,
    required this.title,
    required this.status,
    required this.orderDate,
    required this.isPayment,
    required this.isCashPayment,
    required this.total,
    this.deposit,
    this.technicianAmount,
    this.address,
    this.client,
    this.voucher,
    this.cancelReason,
    this.luckyNumbers,
    required this.combo,
    required this.comboPackage,
  })  : type = CartType.combo,
        services = null;

  OrderEntity.package({
    required this.id,
    required this.orderCode,
    required this.title,
    required this.status,
    required this.orderDate,
    required this.isPayment,
    required this.isCashPayment,
    required this.total,
    this.deposit,
    this.technicianAmount,
    this.address,
    this.client,
    this.voucher,
    this.cancelReason,
    this.luckyNumbers,
    required this.services,
  })  : type = CartType.package,
        combo = null,
        comboPackage = null;
}
