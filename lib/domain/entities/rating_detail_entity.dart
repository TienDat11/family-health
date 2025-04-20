import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';

class RatingDetailEntity {
  final String id;
  final String code;
  final DateTime date;
  final ServiceEntity package;
  final String serviceId;
  final int star;
  final String content;
  final ClientEntity client;
  final String responseStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ResponseEntity> listResponse;

  RatingDetailEntity({
    required this.id,
    required this.code,
    required this.date,
    required this.package,
    required this.serviceId,
    required this.star,
    required this.content,
    required this.client,
    required this.responseStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.listResponse,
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