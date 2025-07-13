import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';

class ComplainDetailEntity {
  final String id;
  final String code;
  final String? role;
  final DateTime? dateRequest;
  final UserEntity? client;
  final OrderEntity? order;
  final TransactionEntity? transaction;
  final String? issue;
  final String? reason;
  final String? description;
  final String? type;
  final String? status;
  final String? responseStatus;
  final List<String>? listImage;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? dateHandle;
  final DateTime? dateRefund;
  final int? percentRefundMoney;
  final String? plan;

  ComplainDetailEntity({
    required this.id,
    required this.code,
    this.role,
    this.dateRequest,
    this.client,
    this.order,
    this.transaction,
    this.issue,
    this.reason,
    this.description,
    this.type,
    this.status,
    this.responseStatus,
    this.listImage,
    this.createdAt,
    this.updatedAt,
    this.dateHandle,
    this.dateRefund,
    this.percentRefundMoney,
    this.plan,
  });
} 