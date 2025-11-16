import 'package:glasses/domain/entities/technician_complain_entity.dart';

abstract class TechnicianComplainRepository {
  Future<List<TechnicianComplainEntity>> getTechnicianComplains(
    String? search, {
    DateTime? dateRequest,
    String? responseStatus,
  });
}