import 'package:glasses/data/models/voucher_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';

abstract class VoucherRepository {
  int get totalElements;
  List<VoucherEntity> get entities;
  Future<ApiListResponse<VoucherModel>> getVouchers();
  Future<VoucherModel> getVoucherBy({required String id});
}
