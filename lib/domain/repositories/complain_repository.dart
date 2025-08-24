import 'package:glasses/data/requests/create_complain_params.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';

abstract class ComplainRepository {
  Future<void> createComplain({required CreateComplainParams params});
  Future<List<TechnicianComplainEntity>> getOrderComplains(String? search);
  Future<ComplainDetailEntity> getDetailComplain({required String complainId});
}
