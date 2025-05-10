import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';

class RatingDetailEntity {
  final String id;
  final String code;
  final DateTime date;
  final OrderEntity? orderId;
  final int star;
  final String content;
  final ClientEntity? clientId;
  final List<String> technicianIds;
  final String responseStatus;
  final ServiceEntity? packageId;
  final ComboEntity? monthComboId;
  final DateTime createdAt;
  final DateTime updatedAt;

  RatingDetailEntity({
    required this.id,
    required this.code,
    required this.date,
    this.orderId,
    this.packageId,
    this.monthComboId,
    required this.star,
    required this.content,
    required this.clientId,
    required this.technicianIds,
    required this.responseStatus,
    required this.createdAt,
    required this.updatedAt,
  });
}

class ResponseEntity {
  final String id;
  final String ratingId;
  final String content;
  final TechnicianEntity technician;
  final DateTime createdAt;
  final DateTime updatedAt;

  ResponseEntity({
    required this.id,
    required this.ratingId,
    required this.content,
    required this.technician,
    required this.createdAt,
    required this.updatedAt,
  });
} 